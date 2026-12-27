-- Quran Qasas: consolidated, idempotent supplemental Qur'anic passage links.
-- Combines the previously prepared prophet/nation and Muhammad reference additions.
-- It adds references only. It does NOT mark them verified, alter story text, or change publication status.
-- Run this file once in Supabase SQL Editor; safe to re-run.

begin;

insert into public.quran_passages (story_id, surah_number, ayah_start, ayah_end)
select s.id, v.surah_number, v.ayah_start, v.ayah_end
from public.stories s
join (values
  ('story-of-nuh', 23, 23, 30),
  ('nation-of-nuh', 23, 23, 30),
  ('story-of-hud', 41, 15, 16),
  ('story-of-salih', 27, 45, 53),
  ('nation-of-thamud', 27, 45, 53),
  ('story-of-lut', 29, 28, 35),
  ('nation-of-lut', 29, 28, 35),
  ('story-of-musa', 10, 75, 92),
  ('story-of-hud', 26, 128, 129),
  ('nation-of-ad', 26, 128, 129),
  ('story-of-isa', 4, 171, 171),
  ('story-of-ishaq', 29, 27, 27),
  ('nation-of-pharaoh', 7, 103, 126),
  ('story-of-muhammad', 96, 1, 5),
  ('story-of-muhammad', 21, 107, 107),
  ('story-of-muhammad', 8, 5, 19),
  ('story-of-muhammad', 3, 121, 180)
) as v(slug, surah_number, ayah_start, ayah_end)
  on s.slug = v.slug
on conflict (story_id, surah_number, ayah_start, ayah_end) do nothing;

commit;

-- Read-only result: shows which of the proposed references now exist.
select s.slug, p.surah_number, p.ayah_start, p.ayah_end,
       p.verified_at, p.verified_by
from public.stories s
join public.quran_passages p on p.story_id = s.id
where (s.slug, p.surah_number, p.ayah_start, p.ayah_end) in (
  ('story-of-nuh',23,23,30),
  ('nation-of-nuh',23,23,30),
  ('story-of-hud',41,15,16),
  ('story-of-salih',27,45,53),
  ('nation-of-thamud',27,45,53),
  ('story-of-lut',29,28,35),
  ('nation-of-lut',29,28,35),
  ('story-of-musa',10,75,92),
  ('story-of-hud',26,128,129),
  ('nation-of-ad',26,128,129),
  ('story-of-isa',4,171,171),
  ('story-of-ishaq',29,27,27),
  ('nation-of-pharaoh',7,103,126),
  ('story-of-muhammad',96,1,5),
  ('story-of-muhammad',21,107,107),
  ('story-of-muhammad',8,5,19),
  ('story-of-muhammad',3,121,180)
)
order by s.slug, p.surah_number, p.ayah_start;
