-- English versions of meeting notes (title, summary, decisions), written by
-- translate-todos (table "student_meetings") when a note is saved or edited.
-- en_source = the Chinese text they were made from, so edits get re-translated.
alter table public.student_meetings add column if not exists title_en text;
alter table public.student_meetings add column if not exists summary_en text;
alter table public.student_meetings add column if not exists decision_list_en jsonb;
alter table public.student_meetings add column if not exists en_source text;
-- what the English version is made from; en_source holds the value it was made from
alter table public.student_meetings add column if not exists content_source text
  generated always as (coalesce(title, '') || E'\n' || coalesce(summary, '') || E'\n' || coalesce(decision_list::text, '')) stored;

create or replace function public.request_meeting_translations()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  ids uuid[];
  secret text;
begin
  select array_agg(id) into ids
    from new_rows
   where content_source ~ '[一-鿿]' and en_source is distinct from content_source;
  if ids is null then
    return null;
  end if;
  select (regexp_match(command, '''x-cron-secret''\s*,\s*''([^'']+)'''))[1] into secret
    from cron.job where jobname = 'dreamplanner-daily-automation';
  if secret is null then
    return null;
  end if;
  perform net.http_post(
    url := 'https://fyxnuhqzgkzfuldqurej.supabase.co/functions/v1/translate-todos',
    headers := jsonb_build_object('Content-Type', 'application/json', 'x-cron-secret', secret),
    body := jsonb_build_object('table', 'student_meetings', 'ids', to_jsonb(ids)),
    timeout_milliseconds := 60000
  );
  return null;
exception when others then
  raise warning 'request_meeting_translations: %', sqlerrm;
  return null;
end $$;
revoke all on function public.request_meeting_translations() from public, anon, authenticated;

drop trigger if exists meetings_translate_insert on public.student_meetings;
create trigger meetings_translate_insert after insert on public.student_meetings
  referencing new table as new_rows
  for each statement execute function public.request_meeting_translations();
drop trigger if exists meetings_translate_update on public.student_meetings;
create trigger meetings_translate_update after update on public.student_meetings
  referencing new table as new_rows
  for each statement execute function public.request_meeting_translations();
