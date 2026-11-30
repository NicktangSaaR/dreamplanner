/**
 * Meeting notes in the site language. Notes are written once (usually in
 * Chinese); translate-todos fills in title_en / summary_en / decision_list_en
 * and sets en_source to the content they were made from. An edited note shows
 * as written until its new translation arrives.
 */
export type BilingualMeeting = {
  title: string | null;
  summary: string | null;
  decision_list: string[] | null;
  title_en?: string | null;
  summary_en?: string | null;
  decision_list_en?: string[] | null;
  en_source?: string | null;
  content_source?: string | null;
};

export const MEETING_EN_COLUMNS = "title_en, summary_en, decision_list_en, en_source, content_source";

export function meetingText(m: BilingualMeeting, lang: string) {
  const en = lang === "en" && !!m.en_source && m.en_source === m.content_source;
  return {
    title: (en && m.title_en) || m.title,
    summary: (en && m.summary_en) || m.summary,
    decisions: (en && m.decision_list_en?.length === (m.decision_list || []).length ? m.decision_list_en : m.decision_list) || [],
  };
}
