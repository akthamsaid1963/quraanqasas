# Initial editorial findings — Qur'an references

Date: 2026-12-26  
Repository: akthamsaid1963/quraanqasas

## Scope and limitation

This is a preliminary consistency review of the stored passage list against explicit Qur'anic references in the current bilingual narrative drafts. It is not a tafsir review, hadith authentication, or scholarly approval. No story status or verification flag has been changed.

## Clear gap identified: story-of-muhammad

The narrative in `supabase/narrative-batch-04.sql` explicitly cites:
- Al-'Alaq 96:1–5 (beginning of revelation)
- Al-Anbiya 21:107 (mercy to the worlds)
- Al-Ahzab 33:21 and 33:40
- Al-Tawbah 9:128
- Al-Fath 48:1–29
- Al 'Imran 3:121–180 (Uhud context)

It also describes lessons from Badr, but its stored passage list in `supabase/bulk-prophets-nations.sql` does not include the relevant passage in Al-Anfal 8:5–19. The stored list contains Al 'Imran 3:144–148, which is only a portion of the broader 3:121–180 range cited in the narrative.

The stored list also omits 96:1–5 and 21:107 even though the narrative cites them.

### Prepared correction

The companion file `supabase/quran-reference-fix-muhammad.sql` adds these four missing/incomplete references:
- 96:1–5
- 21:107
- 8:5–19
- 3:121–180

It is idempotent and does not mark anything verified or change publication status. Run it in Supabase SQL Editor only after reviewing the proposed references.

## Important content-quality cautions

1. A passage link is not proof that every sentence in a narrative is established by that passage. Each claim still needs verse-level comparison.
2. Broad ranges such as 3:121–180 are useful for context but should be narrowed to the verses actually used where practical.
3. The Qur'anic narrative of Prophet Muhammad ﷺ is intentionally described in the draft as an introduction, not a complete chronological sira. Historical chronology and details require reliable sira/hadith sourcing and separate review.
4. Existing narrative batches label their prose as Qur'anic paraphrase. They should not be presented as direct quotations.
5. The existing Adam migration contains hadith records that require checking against the original collections and grading references; the audit count alone does not establish authenticity.

## Next review queue

- Compare every story's narrative citations with its `quran_passages` rows, identifying omissions and over-broad ranges.
- Check every passage's surah and ayah boundaries and ensure displayed Arabic/English text matches the stated range.
- Separate Qur'anic facts from tafsir-derived or historical details in each story.
- Review hadith wording, collection identifiers, and grading authority independently.
- Keep all stories in `draft` until qualified human review is complete.

## Status

Preliminary pass only. No stories were published. No `verified_by` or `verified_at` values were written by this review.
