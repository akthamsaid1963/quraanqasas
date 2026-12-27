# Editorial correction log — December 2026

This log records specific corrections made to the existing bilingual narrative batches. It is not a scholarly certification and does not change any story's editorial status, verification fields, or publication status.

## Corrections made

- **Hud and the people of ‘Ad:** tightened the description of their structures and added Qur’an 26:128–129, the passage directly describing structures on elevated places.
- **Moses:** removed the unsupported claim that Pharaoh feared for his throne; the narrative now states the Qur’anic fact of oppression.
- **Jonah:** corrected the English rendering of Qur’an 37:141. The text says he was among those who lost the casting of lots, not simply that he was “among those who were cast.”
- **Maryam:** removed the over-specific “sanctuary” wording from the account of her mother's vow and kept the wording closer to Qur’an 3:35.
- **Ishmael and the sacrifice:** clarified that Qur’an 37:102–107 does not name the son in the passage. The narrative no longer silently treats the identification as an explicit Qur’anic statement.
- **Isaac:** added Qur’an 29:27 for the statement about prophethood and scripture among Abraham's descendants.
- **John (Yahya):** tightened the naming statement to reflect Qur’an 19:7 rather than using a vague description.
- **The people of ‘Ad:** removed an unsupported reference to “impressive works” and added Qur’an 26:128–129 where elevated structures are discussed.
- **Pharaoh:** added Qur’an 7:103–126 to support the account of the magicians believing after the truth became clear.
- **Sheba:** removed the unsupported identification of the flood as a “dam flood”; the narrative now uses the Qur’anic expression “flood of al-‘Arim.”
- **Jesus:** added Qur’an 4:171 to the passage references for the description of Jesus as a Word from Allah.
- **Muhammad ﷺ:** removed the unqualified statement that Surah al-Fath itself names the Treaty of Hudaybiyyah. The revised wording refers to the manifest victory and the pledge under the tree, and makes clear that the passage does not name the historical event. The Badr-related reference to Qur’an 8:5–19 is also included.

## Implementation notes

- The narrative SQL batches remain re-runnable and leave editorial status unchanged.
- The consolidated supabase/quran-reference-fixes-all.sql now includes the supplemental passage links listed above. It is idempotent.
- No story is marked verified, approved, or published by these edits.
- The Adam story was not changed.

## Remaining scholarly review

These are editorial corrections to wording and references, not a substitute for a qualified reviewer comparing every claim against a reliable mushaf, primary hadith collections, and identified tafsir editions. In particular, hadith grading and tafsir quotations must remain unverified unless their exact editions, identifiers, and grading authorities are checked. Do not treat populated evidence fields or automated checks as scholarly approval.
