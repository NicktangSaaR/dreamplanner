// Fill in the Chinese and English versions of to-do titles.
// Called by the todos trigger (new or renamed to-dos) and for backfills.
//
// Also English names for interview question banks (table "mock_interview_questions"):
// a Chinese title/description gets title_en/description_en.
//
// And English meeting notes (table "student_meetings"): a Chinese title,
// summary or decision list gets title_en/summary_en/decision_list_en.
//
// POST { table?: "todos" | "meeting_action_items" | "mock_interview_questions" | "student_meetings", ids?: string[], backfill?: boolean }
//   header x-cron-secret: CRON_SECRET
//   ids: translate these rows; backfill: the next batch still missing a translation.
//   table defaults to todos (meeting_action_items holds the counselor's own tasks).
//   -> { translated, remaining? }
//
// A title already in one language is kept as that language's version; only
// the other one is translated. Names of schools, exams, competitions and
// programs, numbers, dates and leading emoji are kept as they are.
import { createClient } from "npm:@supabase/supabase-js@2.49.1";

const json = (body: unknown, status = 200) => new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } });
const CJK = /[㐀-鿿]/;

const SYSTEM = `你是留学规划平台的翻译助手。把每条待办事项翻译成简体中文和英文两个版本。
规则：
- 意思准确、简洁，像待办清单的写法（英文用祈使句开头，如 "Finish…", "Submit…"）。
- 大学、考试、竞赛、项目、课程、机构等专有名词保留常用英文原名（如 Common App、SAT、AP Calculus BC、UBC），中文版里也保留英文原名。
- 保留数字、日期、分数和开头的表情符号（如 📌）。
- 不要添加原文没有的信息。
只返回 JSON：{"items":[{"id":"…","zh":"…","en":"…"}]}，每个输入的 id 都要有。`;

async function translate(items: { id: string; title: string }[], key: string) {
  const res = await fetch("https://api.deepseek.com/v1/chat/completions", {
    method: "POST",
    headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
    body: JSON.stringify({
      model: "deepseek-chat",
      temperature: 0.1,
      response_format: { type: "json_object" },
      messages: [
        { role: "system", content: SYSTEM },
        { role: "user", content: JSON.stringify({ items: items.map((i) => ({ id: i.id, text: i.title })) }) },
      ],
    }),
  });
  if (!res.ok) throw new Error(`AI ${res.status}: ${(await res.text()).slice(0, 200)}`);
  const out = await res.json();
  const parsed = JSON.parse(out.choices?.[0]?.message?.content || "{}");
  const map = new Map<string, { zh: string; en: string }>();
  for (const r of Array.isArray(parsed.items) ? parsed.items : []) {
    if (r && typeof r.id === "string") map.set(r.id, { zh: String(r.zh ?? "").trim(), en: String(r.en ?? "").trim() });
  }
  return map;
}

const BANK_SYSTEM = `You translate the names and short descriptions of interview question banks on a university-admissions platform from Chinese into natural English for students.
Rules: concise title case for names (e.g. "Teamwork Scenarios", "Oxbridge · Law"); keep "·" separators; 多大 = UofT, 牛剑 = Oxbridge; keep school, program and exam names in their usual English form; keep placeholders like {school} and {program} unchanged; don't add information.
Return only JSON: {"items":[{"id":"…","title":"…","description":"…"}]} with every input id; description is "" when the input has none.`;

/** English names for interview banks whose title/description has Chinese. */
// deno-lint-ignore no-explicit-any
async function translateBanks(db: any, ids: string[], key: string) {
  let q = db.from("mock_interview_questions").select("id, title, description, en_source");
  q = ids.length ? q.in("id", ids) : q.limit(200);
  const { data, error } = await q;
  if (error) throw error;
  const sourceOf = (r: { title: string; description: string | null }) => `${r.title}\n${r.description ?? ""}`;
  const todo = ((data ?? []) as { id: string; title: string; description: string | null; en_source: string | null }[])
    .filter((r) => (CJK.test(r.title) || CJK.test(r.description ?? "")) && r.en_source !== sourceOf(r));
  let translated = 0;
  for (let i = 0; i < todo.length; i += 20) {
    const batch = todo.slice(i, i + 20);
    const res = await fetch("https://api.deepseek.com/v1/chat/completions", {
      method: "POST",
      headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
      body: JSON.stringify({
        model: "deepseek-chat", temperature: 0.1, response_format: { type: "json_object" },
        messages: [
          { role: "system", content: BANK_SYSTEM },
          { role: "user", content: JSON.stringify({ items: batch.map((r) => ({ id: r.id, title: r.title, description: r.description ?? "" })) }) },
        ],
      }),
    });
    if (!res.ok) {
      console.error("translate banks", res.status, (await res.text()).slice(0, 200));
      continue;
    }
    const out = await res.json();
    const parsed = JSON.parse(out.choices?.[0]?.message?.content || "{}");
    for (const r of Array.isArray(parsed.items) ? parsed.items : []) {
      const row = batch.find((b) => b.id === r?.id);
      if (!row) continue;
      const title = CJK.test(row.title) ? String(r.title ?? "").trim() : row.title;
      const description = row.description && CJK.test(row.description) ? String(r.description ?? "").trim() : row.description;
      if (!title) continue;
      // only if nobody edited it meanwhile
      const { error: upErr } = await db.from("mock_interview_questions")
        .update({ title_en: title, description_en: description || null, en_source: sourceOf(row) })
        .eq("id", row.id).eq("title", row.title);
      if (upErr) console.error("translate banks update", upErr);
      else translated++;
    }
  }
  return translated;
}

const MEETING_SYSTEM = `You translate meeting notes from a university-admissions counseling platform from Chinese into natural, clear English for the student and their parents.
Rules: keep the meaning exact and the tone plain; keep school, program, exam, competition and course names in their usual English form (Common App, SAT, AP Calculus BC, UBC, 多大 = UofT); keep numbers, dates, scores and line breaks; keep any English text as it is; don't add or drop information.
Return only JSON: {"title":"…","summary":"…","decisions":["…"]} — decisions has one entry per input decision, in order; use "" for an empty input.`;

type MeetingRow = { id: string; title: string | null; summary: string | null; decision_list: unknown; content_source: string; en_source: string | null };

/** English meeting notes for notes written in Chinese. */
// deno-lint-ignore no-explicit-any
async function translateMeetings(db: any, ids: string[], key: string) {
  let q = db.from("student_meetings").select("id, title, summary, decision_list, content_source, en_source");
  q = ids.length ? q.in("id", ids) : q.order("meeting_date", { ascending: false }).limit(100);
  const { data, error } = await q;
  if (error) throw error;
  const todo = ((data ?? []) as MeetingRow[]).filter((r) => CJK.test(r.content_source) && r.en_source !== r.content_source);
  let translated = 0;
  for (const row of todo) {
    const decisions = Array.isArray(row.decision_list) ? row.decision_list.map((d) => String(d ?? "")) : [];
    const res = await fetch("https://api.deepseek.com/v1/chat/completions", {
      method: "POST",
      headers: { Authorization: `Bearer ${key}`, "Content-Type": "application/json" },
      body: JSON.stringify({
        model: "deepseek-chat", temperature: 0.1, response_format: { type: "json_object" },
        messages: [
          { role: "system", content: MEETING_SYSTEM },
          { role: "user", content: JSON.stringify({ title: row.title ?? "", summary: row.summary ?? "", decisions }) },
        ],
      }),
    });
    if (!res.ok) {
      console.error("translate meetings", res.status, (await res.text()).slice(0, 200));
      continue;
    }
    const out = await res.json();
    let parsed: { title?: unknown; summary?: unknown; decisions?: unknown } = {};
    try {
      parsed = JSON.parse(out.choices?.[0]?.message?.content || "{}");
    } catch {
      continue;
    }
    const en = Array.isArray(parsed.decisions) ? parsed.decisions.map((d) => String(d ?? "").trim()) : [];
    if (en.length !== decisions.length) continue;
    // only if nobody edited it meanwhile
    const { error: upErr } = await db.from("student_meetings").update({
      title_en: row.title ? String(parsed.title ?? "").trim() || null : null,
      summary_en: row.summary ? String(parsed.summary ?? "").trim() || null : null,
      decision_list_en: decisions.length ? en : null,
      en_source: row.content_source,
    }).eq("id", row.id).eq("content_source", row.content_source);
    if (upErr) console.error("translate meetings update", upErr);
    else translated++;
  }
  return translated;
}

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const secret = Deno.env.get("CRON_SECRET");
  if (!secret || req.headers.get("x-cron-secret") !== secret) return json({ error: "unauthorized" }, 401);
  const key = Deno.env.get("DEEPSEEK_API_KEY");
  if (!key) return json({ error: "AI not configured" }, 500);

  const body = await req.json().catch(() => ({}));
  if (body.table === "student_meetings") {
    const meetingIds: string[] = Array.isArray(body.ids) ? body.ids.filter((x: unknown) => typeof x === "string").slice(0, 100) : [];
    const meetingDb = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, { auth: { persistSession: false } });
    try {
      return json({ translated: await translateMeetings(meetingDb, meetingIds, key) });
    } catch (e) {
      return json({ error: String(e) }, 500);
    }
  }
  if (body.table === "mock_interview_questions") {
    const bankIds: string[] = Array.isArray(body.ids) ? body.ids.filter((x: unknown) => typeof x === "string").slice(0, 200) : [];
    const bankDb = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, { auth: { persistSession: false } });
    try {
      return json({ translated: await translateBanks(bankDb, bankIds, key) });
    } catch (e) {
      return json({ error: String(e) }, 500);
    }
  }
  const table = body.table === "meeting_action_items" ? "meeting_action_items" : "todos";
  const ids: string[] = Array.isArray(body.ids) ? body.ids.filter((x: unknown) => typeof x === "string").slice(0, 200) : [];
  const db = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, { auth: { persistSession: false } });

  // rows whose translation is missing or out of date
  let q = db.from(table).select("id, title, title_source").not("title", "is", null);
  q = ids.length ? q.in("id", ids) : q.or("title_source.is.null,title_zh.is.null,title_en.is.null").order("created_at", { ascending: false }).limit(120);
  const { data, error } = await q;
  if (error) return json({ error: error.message }, 500);
  const todo = (data ?? []).filter((r) => r.title?.trim() && r.title_source !== r.title) as { id: string; title: string }[];

  let translated = 0;
  for (let i = 0; i < todo.length; i += 30) {
    const batch = todo.slice(i, i + 30);
    let map: Map<string, { zh: string; en: string }>;
    try {
      map = await translate(batch, key);
    } catch (e) {
      console.error("translate-todos", e);
      continue;
    }
    for (const r of batch) {
      const t = map.get(r.id);
      if (!t) continue;
      // a title with Chinese in it ("完成 Common App 主文书") is the Chinese version; otherwise the English one
      const isZh = CJK.test(r.title);
      const zh = isZh ? r.title : t.zh;
      const en = isZh ? t.en : r.title;
      if (!zh || !en) continue;
      // only if nobody renamed it meanwhile
      const { error: upErr } = await db.from(table).update({ title_zh: zh, title_en: en, title_source: r.title }).eq("id", r.id).eq("title", r.title);
      if (upErr) console.error("translate-todos update", upErr);
      else translated++;
    }
  }

  if (body.backfill) {
    const { count } = await db.from(table).select("id", { count: "exact", head: true }).or("title_source.is.null,title_zh.is.null,title_en.is.null");
    return json({ translated, remaining: count ?? null });
  }
  return json({ translated });
});
