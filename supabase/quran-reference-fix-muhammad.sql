-- Quran Qasas: add missing Qur'anic passage links for the Muhammad narrative.
-- Safe to re-run. Adds references only; does not mark them verified or change story status.
begin;

insert into public.quran_passages (story_id, surah_number, ayah_start, ayah_end)
select s.id, v.surah_number, v.ayah_start, v.ayah_end
from public.stories s
cross join (values
  (96, 1, 5),    -- Beginning of revelation: Read in the name of your Lord.
  (21, 107, 107),-- The Prophet sent as a mercy to the worlds.
  (8, 5, 19),    -- Qur'anic context relating to Badr.
  (3, 121, 180)  -- Qur'anic context relating to Uhud.
) as v(surah_number, ayah_start, ayah_end)
where s.slug = 'story-of-muhammad'
on conflict (story_id, surah_number, ayah_start, ayah_end) do nothing;

commit;

-- Verification query (read-only):
select s.slug, p.surah_number, p.ayah_start, p.ayah_end,
       p.verified_at, p.verified_by
from public.stories s
join public.quran_passages p on p.story_id = s.id
where s.slug = 'story-of-muhammad'
order by p.surah_number, p.ayah_start;
