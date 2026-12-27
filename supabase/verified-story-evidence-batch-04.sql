-- Source-linked Ibn Kathir tafsir summaries for Hud, Salih, Lut, and Shu'ayb.
-- All summaries are paraphrases, not verbatim quotations.
-- The cited KSU tafsir pages are linked individually for traceability.
-- Safe to re-run.

begin;

alter table public.tafsir_citations add column if not exists summary_ar text;
alter table public.tafsir_citations add column if not exists summary_en text;

insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','تفسير القرآن العظيم','إسماعيل بن عمر بن كثير','دار طيبة','تحقيق سامي بن محمد سلامة',v.url,v.notes
from (values
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura11-aya57.html','مرجع تفسير ابن كثير عند الآية 57 من سورة هود؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.'),
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura11-aya65.html','مرجع تفسير ابن كثير عند الآية 65 من سورة هود؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.'),
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura7-aya80.html','مرجع تفسير ابن كثير عند الآية 80 من سورة الأعراف؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.'),
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura7-aya91.html','مرجع تفسير ابن كثير عند الآية 91 من سورة الأعراف؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.')
) as v(url,notes)
where not exists (
 select 1 from public.sources x
 where x.kind='tafsir' and x.title='تفسير القرآن العظيم'
   and x.author='إسماعيل بن عمر بن كثير' and x.url=v.url
);

with evidence(slug,url,passage,summary_ar,summary_en) as (
 values
 ('story-of-hud','https://quran.ksu.edu.sa/tafseer/katheer/sura11-aya57.html','سورة هود 11:57',
  'يفسر ابن كثير إنذار هود لقومه بأنه قد بلّغهم رسالة الله وأقام عليهم الحجة، وأن إعراضهم لا يضر الله، وأن الله قادر على أن يستخلف قوماً يعبدونه وحده. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir explains Hud’s warning that he had conveyed the message and established the proof; their rejection cannot harm Allah, who can replace them with people who worship Him alone. Paraphrase, not a quotation.'),
 ('story-of-salih','https://quran.ksu.edu.sa/tafseer/katheer/sura11-aya65.html','سورة هود 11:65',
  'يعرض ابن كثير خبر ثمود بعد عقر الناقة والإنذار المحدد لهم، وينقل في سياق الآيات أخبار مرور النبي ﷺ بالحجر ونهيه عن دخول ديار المعذّبين إلا مع الاعتبار والخشية. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir discusses Thamud after the she-camel was hamstrung and the warning period was given. In the passage he also cites reports about the Prophet’s visit to al-Hijr and his instruction to approach the dwellings of a punished people with humility and reflection. Paraphrase, not a quotation.'),
 ('story-of-lut','https://quran.ksu.edu.sa/tafseer/katheer/sura7-aya80.html','سورة الأعراف 7:80',
  'يبين ابن كثير أن لوطاً أُرسل إلى أهل سدوم، فدعاهم إلى الله وأمرهم بالمعروف ونهاهم عن الفاحشة التي كانوا يأتونها. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir explains that Lot was sent to the people of Sodom, calling them to Allah, enjoining what is right, and forbidding the grave wrongdoing they practised. Paraphrase, not a quotation.'),
 ('story-of-shuayb','https://quran.ksu.edu.sa/tafseer/katheer/sura7-aya91.html','سورة الأعراف 7:91',
  'يفسر ابن كثير الآية بأنها تصف أخذ الرجفة لقوم شعيب بعد تكذيبهم وتهديدهم له وللمؤمنين معه، ويصل ذلك بما ورد في مواضع أخرى عن نجاته وأتباعه المؤمنين. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir explains that the earthquake seized Shu’ayb’s people after their rejection and threats against him and the believers; he relates this to the other Qur’anic account of Shu’ayb and the believers being saved. Paraphrase, not a quotation.')
)
insert into public.tafsir_citations(
 story_id,source_id,scholar,work_title,passage_reference,summary_ar,summary_en
)
select s.id,src.id,src.author,src.title,e.passage,e.summary_ar,e.summary_en
from evidence e
join public.stories s on s.slug=e.slug
join public.sources src on src.kind='tafsir'
 and src.title='تفسير القرآن العظيم'
 and src.author='إسماعيل بن عمر بن كثير' and src.url=e.url
where not exists (
 select 1 from public.tafsir_citations t
 where t.story_id=s.id and t.source_id=src.id
   and t.passage_reference=e.passage
);

commit;
