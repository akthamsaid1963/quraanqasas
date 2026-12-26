-- Quran Qasas: fill clear Qur'anic-reference gaps found by comparing narrative citations
-- in narrative-batch-01..04 with the passage catalogue.
-- Safe to re-run. Adds references only; does not verify them or change editorial status.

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
  ('story-of-musa', 10, 75, 92)
) as v(slug, surah_number, ayah_start, ayah_end)
  on s.slug = v.slug
on conflict (story_id, surah_number, ayah_start, ayah_end) do nothing;

commit;

-- Read-only verification:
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
  ('story-of-musa',10,75,92)
)
order by s.slug, p.surah_number;
