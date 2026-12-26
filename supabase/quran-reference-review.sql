-- Quran Qasas: detailed Qur'an-reference review sheet.
-- ONE SELECT ONLY. Read-only: this file changes no data and marks nothing verified.
-- Run the whole file in Supabase SQL Editor.
select
  s.slug,
  s.category,
  s.status,
  ar.title as title_ar,
  en.title as title_en,
  p.surah_number,
  p.ayah_start,
  p.ayah_end,
  case
    when p.id is null then null
    when p.ayah_start = p.ayah_end
      then 'https://quran.com/' || p.surah_number::text || ':' || p.ayah_start::text
    else 'https://quran.com/' || p.surah_number::text || ':' || p.ayah_start::text || '-' || p.ayah_end::text
  end as quran_reference_link,
  p.arabic_text,
  p.translation_en,
  p.source_url as stored_source_url,
  (p.verified_at is not null and p.verified_by is not null) as marked_verified,
  p.verified_at,
  p.verified_by,
  case
    when p.id is null then 'NO_QURAN_REFERENCE'
    when p.verified_at is null or p.verified_by is null then 'REQUIRES_HUMAN_CHECK'
    else 'MARKED_VERIFIED_CHECK_EVIDENCE'
  end as review_state
from public.stories s
left join public.story_translations ar
  on ar.story_id = s.id and ar.language_code = 'ar'
left join public.story_translations en
  on en.story_id = s.id and en.language_code = 'en'
left join public.quran_passages p
  on p.story_id = s.id
order by
  case s.category when 'prophet' then 1 when 'nation' then 2 else 3 end,
  s.slug,
  p.surah_number,
  p.ayah_start,
  p.ayah_end;
