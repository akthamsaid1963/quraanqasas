-- Run once in Supabase SQL Editor as project owner.
-- These grants provide SQL privileges only; row-level security remains enabled
-- and the existing RLS policies continue to decide which rows can be accessed.

grant usage on schema public to anon, authenticated;

-- Source catalogue: public read is additionally constrained by its RLS policy.
grant select on public.sources to anon, authenticated;
grant insert, update, delete on public.sources to authenticated;

-- Published evidence can be read publicly only where the existing
-- "public reads published ..." RLS policies permit it.
grant select on public.hadith_evidence, public.tafsir_citations
to anon, authenticated;

-- Editors/reviewers/admins are still filtered by the existing editorial RLS policies.
grant insert, update, delete on public.hadith_evidence,
  public.tafsir_citations, public.narrative_reports
to authenticated;

grant select on public.narrative_reports to authenticated;
