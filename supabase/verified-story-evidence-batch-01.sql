-- Verified supplementary evidence for the published story catalogue.
-- Run after schema.sql and the Adam content migration. Safe to re-run.
-- Important editorial rule: tafsir summaries below are paraphrases, NOT verbatim quotations.
-- Only add hadith records when the collection and hadith reference can be checked directly.

begin;

alter table public.tafsir_citations add column if not exists summary_ar text;
alter table public.tafsir_citations add column if not exists summary_en text;

-- Register the source editions/pages used by this batch.
insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','تفسير القرآن العظيم','إسماعيل بن عمر بن كثير','دار طيبة','تحقيق سامي بن محمد سلامة',
       'https://quran.ksu.edu.sa/tafseer/katheer/sura71-aya0.html',
       'مرجع إلكتروني لتفسير سورة نوح؛ الملخصات في هذا الملف إعادة صياغة وليست اقتباساً حرفياً.'
where not exists (
  select 1 from public.sources
  where kind='tafsir' and title='تفسير القرآن العظيم'
    and author='إسماعيل بن عمر بن كثير'
    and url='https://quran.ksu.edu.sa/tafseer/katheer/sura71-aya0.html'
);

insert into public.sources(kind,title,author,url,notes)
select 'hadith','صحيح البخاري','محمد بن إسماعيل البخاري',
       'https://sunnah.com/bukhari:3400',
       'صحيح البخاري، كتاب أحاديث الأنبياء، حديث 3400؛ قصة موسى والخضر.'
where not exists (
  select 1 from public.sources
  where kind='hadith' and title='صحيح البخاري'
    and author='محمد بن إسماعيل البخاري'
    and url='https://sunnah.com/bukhari:3400'
);

insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','تفسير القرآن العظيم','إسماعيل بن عمر بن كثير','دار طيبة','تحقيق سامي بن محمد سلامة',
       'https://quran.ksu.edu.sa/tafseer/katheer/sura18-aya60.html',
       'مرجع إلكتروني لتفسير آيات لقاء موسى بالخضر؛ الملخصات إعادة صياغة وليست اقتباساً حرفياً.'
where not exists (
  select 1 from public.sources
  where kind='tafsir' and title='تفسير القرآن العظيم'
    and author='إسماعيل بن عمر بن كثير'
    and url='https://quran.ksu.edu.sa/tafseer/katheer/sura18-aya60.html'
);

-- Noah: a source-linked, clearly labelled paraphrase of Ibn Kathir's opening
-- explanation of Surah Nuh. It is not presented as a direct quotation.
insert into public.tafsir_citations(
  story_id,source_id,scholar,work_title,passage_reference,summary_ar,summary_en
)
select s.id,src.id,src.author,src.title,'سورة نوح 71:1 وما بعدها',
       'يفتتح ابن كثير تفسير السورة ببيان إرسال نوح إلى قومه وإنذاره لهم قبل نزول العذاب، ودعوته إياهم إلى التوبة والإنابة. هذا ملخص بالمعنى لا نقل حرفي.',
       'Ibn Kathir introduces the surah by explaining that Noah was sent to warn his people before punishment came, calling them to repent and turn back to Allah. This is a paraphrase, not a verbatim quotation.'
from public.stories s
join public.sources src on src.kind='tafsir'
 and src.title='تفسير القرآن العظيم'
 and src.author='إسماعيل بن عمر بن كثير'
 and src.url='https://quran.ksu.edu.sa/tafseer/katheer/sura71-aya0.html'
where s.slug='story-of-nuh'
and not exists (
  select 1 from public.tafsir_citations t
  where t.story_id=s.id and t.source_id=src.id
    and t.passage_reference='سورة نوح 71:1 وما بعدها'
);

-- Moses: the Bukhari report of Moses' journey to meet al-Khidr.
-- Number and chapter are taken from the linked primary collection entry.
insert into public.hadith_evidence(
  story_id,source_id,collection,hadith_number,book_chapter,grade,
  grading_authority,grading_reference,notes
)
select s.id,src.id,'صحيح البخاري','3400',
       'كتاب أحاديث الأنبياء — قصة الخضر مع موسى','sahih',
       'صحيح البخاري','https://sunnah.com/bukhari:3400',
       'يتناول الحديث لقاء موسى بالخضر ورحلة البحث عنه؛ راجع نص الرواية في رابط المصدر.'
from public.stories s
join public.sources src on src.kind='hadith'
 and src.title='صحيح البخاري'
 and src.author='محمد بن إسماعيل البخاري'
 and src.url='https://sunnah.com/bukhari:3400'
where s.slug='story-of-musa'
and not exists (
  select 1 from public.hadith_evidence h
  where h.story_id=s.id and h.collection='صحيح البخاري'
    and h.hadith_number='3400'
);

-- Moses: source-linked paraphrase of Ibn Kathir's commentary at the opening
-- of the Qur'anic account of Moses and al-Khidr. Not a verbatim quotation.
insert into public.tafsir_citations(
  story_id,source_id,scholar,work_title,passage_reference,summary_ar,summary_en
)
select s.id,src.id,src.author,src.title,'سورة الكهف 18:60 وما بعدها',
       'يعرض تفسير ابن كثير ابتداء رحلة موسى لطلب العلم ولقاء العبد الصالح، ويربطها بالروايات الواردة في قصة الخضر. هذا ملخص بالمعنى لا نقل حرفي.',
       'Ibn Kathir discusses Moses setting out in search of knowledge and his meeting with the righteous servant, alongside the transmitted reports about al-Khidr. This is a paraphrase, not a verbatim quotation.'
from public.stories s
join public.sources src on src.kind='tafsir'
 and src.title='تفسير القرآن العظيم'
 and src.author='إسماعيل بن عمر بن كثير'
 and src.url='https://quran.ksu.edu.sa/tafseer/katheer/sura18-aya60.html'
where s.slug='story-of-musa'
and not exists (
  select 1 from public.tafsir_citations t
  where t.story_id=s.id and t.source_id=src.id
    and t.passage_reference='سورة الكهف 18:60 وما بعدها'
);

commit;
