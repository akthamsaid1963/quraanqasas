# Editorial review standard

This checklist applies to every story in the Quran Qasas database. A story remains `draft` until a qualified human reviewer has checked both language versions and the evidence.

## 1. Qur'anic evidence
- Check every surah and ayah range against a reliable mushaf.
- Confirm that each cited passage actually supports the statement beside it.
- Distinguish explicit Qur'anic facts from editorial inference.
- Do not add names, dates, locations, dialogue, motives, or sequence details that the Qur'an does not state unless a reliable source is cited and the detail is clearly attributed.
- Mark each checked passage with `verified_by` and `verified_at` only after a human has checked it.

## 2. Hadith evidence
- Add a hadith only when its collection, book/chapter or identifier, exact Arabic wording, translation, and grading reference can be checked.
- Record the grading authority and the exact grading reference; do not infer a grade from a website label without checking its source.
- Keep disputed or weak reports out of the main narrative. If editorially necessary, classify and explain them in `narrative_reports`.
- Never present paraphrases as verbatim hadith quotations.

## 3. Tafsir and historical reports
- Separate a scholar's exact quotation from an editorial summary.
- For quotations, record the work, edition, volume/page or stable passage reference, translator where relevant, and exact text.
- Attribute differences between exegetes instead of presenting one interpretation as consensus.
- Label historical reports and Isra'iliyyat clearly; exclude fabricated material.

## 4. Arabic and English editorial checks
- Ensure the English accurately reflects the Arabic without adding claims.
- Check names, transliteration, grammar, readability, and respectful honorific usage.
- Ensure lessons are reasonable deductions from the cited material, not claims attributed to revelation.
- Remove unsupported certainty and clearly state when the Qur'an does not specify a detail.

## 5. Workflow and publication
1. Keep the story at `draft` while the content is being prepared.
2. A reviewer checks the Qur'anic references and both translations, then records the review in `review_log`.
3. Resolve every material issue and verify evidence records.
4. Only an authorized editor/admin should change the status to `approved`, then to `published` according to the site's editorial process.
5. Never mark a record reviewed merely because an automated SQL audit reports that fields are populated. The audit checks completeness, not religious correctness.

## Important current limitation
The narrative batch files contain editorial paraphrases of Qur'anic passages. They do not constitute a completed scholarly review, and they do not supply a complete hadith or tafsir bibliography for every story. Automated checks cannot replace comparison with the Qur'an, hadith collections, and the cited tafsir editions.
