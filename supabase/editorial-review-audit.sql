-- Read-only editorial audit for Quran Qasas.
-- Run in Supabase SQL Editor. This does NOT change story status or content.
with translation_audit as (
  select
    story_id,
    count(*) as translation_count,
    bool_or(language_code = 'ar' and length(trim(coalesce(body,''))) >= 100
      and length(trim(coalesce(lessons,''))) > 0) as has_arabic_content,
    bool_or(language_code = 'en' and length(trim(coalesce(body,''))) >= 100
      and length(trim(coalesce(lessons,''))) > 0) as has_english_content
  from public.story_translations
  group by story_id
),
passage_audit as (
  select
    story_id,
    count(*) as passage_count,
    count(*) filter (where verified_at is not null and verified_by is not null) as verified_passage_count
  from public.quran_passages
  group by story_id
),
hadith_audit as (
  select
    story_id,
    count(*) as hadith_count,
    count(*) filter (where verified_at is not null and verified_by is not null
      and grade <> 'unknown') as verified_hadith_count
  from public.hadith_evidence
  group by story_id
),
tafsir_audit as (
  select
    story_id,
    count(*) as tafsir_count,
    count(*) filter (where verified_at is not null and verified_by is not null) as verified_tafsir_count
  from public.tafsir_citations
  group by story_id
),
report_audit as (
  select
    story_id,
    count(*) as report_count,
    count(*) filter (where decision = 'pending') as pending_report_count
  from public.narrative_reports
  group by story_id
)
select
  s.slug,
  s.category,
  s.status,
  coalesce(t.translation_count, 0) as translations,
  coalesce(t.has_arabic_content, false) as arabic_content_present,
  coalesce(t.has_english_content, false) as english_content_present,
  coalesce(p.passage_count, 0) as quran_passages,
  coalesce(p.verified_passage_count, 0) as verified_quran_passages,
  coalesce(h.hadith_count, 0) as hadith_records,
  coalesce(h.verified_hadith_count, 0) as verified_hadith_records,
  coalesce(tf.tafsir_count, 0) as tafsir_records,
  coalesce(tf.verified_tafsir_count, 0) as verified_tafsir_records,
  coalesce(r.report_count, 0) as narrative_reports,
  coalesce(r.pending_report_count, 0) as pending_reports,
  array_remove(array[
    case when not coalesce(t.has_arabic_content, false) then 'Arabic narrative/lessons missing or too short' end,
    case when not coalesce(t.has_english_content, false) then 'English narrative/lessons missing or too short' end,
    case when coalesce(p.passage_count, 0) = 0 then 'No Qur’an passage references' end,
    case when coalesce(p.passage_count, 0) > coalesce(p.verified_passage_count, 0) then 'Qur’an references need human verification' end,
    case when coalesce(h.hadith_count, 0) > coalesce(h.verified_hadith_count, 0) then 'Hadith records need verification' end,
    case when coalesce(tf.tafsir_count, 0) > coalesce(tf.verified_tafsir_count, 0) then 'Tafsir citations need verification' end,
    case when coalesce(r.pending_report_count, 0) > 0 then 'Narrative reports still pending' end,
    case when coalesce(h.hadith_count, 0) = 0 then 'No hadith evidence entered (not automatically a defect)' end,
    case when coalesce(tf.tafsir_count, 0) = 0 then 'No tafsir citation entered yet' end
  ], null) as review_flags
from public.stories s
left join translation_audit t on t.story_id = s.id
left join passage_audit p on p.story_id = s.id
left join hadith_audit h on h.story_id = s.id
left join tafsir_audit tf on tf.story_id = s.id
left join report_audit r on r.story_id = s.id
order by s.category, s.slug;

-- Summary counts by editorial status; informational only.
select category, status, count(*) as stories
from public.stories
group by category, status
order by category, status;
