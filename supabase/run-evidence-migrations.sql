-- Quran Qasas: consolidated source-linked evidence migrations.
-- Run this single file in Supabase SQL Editor after schema.sql and story narrative migrations.
-- Safe to re-run. Does NOT mark content approved or published.
-- Tafsir summaries are paraphrases, not verbatim quotations.

-- ================= supabase/verified-story-evidence-batch-01.sql =================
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


-- ================= supabase/verified-story-evidence-batch-02.sql =================
-- Verified hadith evidence: Yunus, Sulayman, and Isa.
-- References checked against the linked Sahih al-Bukhari entries.
-- Safe to re-run; no unsourced wording or paraphrased hadith text is inserted.

begin;

insert into public.sources(kind,title,author,url,notes)
select 'hadith','صحيح البخاري','محمد بن إسماعيل البخاري',v.url,v.notes
from (values
 ('https://sunnah.com/bukhari:3416','كتاب أحاديث الأنبياء، حديث 3416؛ فضل يونس بن متى والنهي عن تفضيل النفس عليه.'),
 ('https://sunnah.com/bukhari:3424','كتاب أحاديث الأنبياء، حديث 3424؛ خبر سليمان عليه السلام وقوله إن شاء الله.'),
 ('https://sunnah.com/bukhari:3448','كتاب أحاديث الأنبياء، حديث 3448؛ نزول عيسى ابن مريم عليه السلام.')
) as v(url,notes)
where not exists (
 select 1 from public.sources x
 where x.kind='hadith' and x.title='صحيح البخاري'
   and x.author='محمد بن إسماعيل البخاري' and x.url=v.url
);

with evidence(slug,number,chapter,url,notes) as (
 values
 ('story-of-yunus','3416','باب قول الله تعالى: وإن يونس لمن المرسلين','https://sunnah.com/bukhari:3416',
  'فيه نهي النبي ﷺ عن أن يقول أحد إنه خير من يونس بن متى؛ لا يتضمن تفاصيل قصة الحوت.'),
 ('story-of-sulayman','3424','باب قول الله تعالى: ووهبنا لداود سليمان','https://sunnah.com/bukhari:3424',
  'خبر سليمان عليه السلام وما وقع في قوله إن شاء الله؛ مع اختلاف الروايات في عدد النساء كما يذكر متن الحديث.'),
 ('story-of-isa','3448','باب نزول عيسى ابن مريم عليه السلام','https://sunnah.com/bukhari:3448',
  'حديث في نزول عيسى ابن مريم عليه السلام آخر الزمان.')
)
insert into public.hadith_evidence(
 story_id,source_id,collection,hadith_number,book_chapter,grade,
 grading_authority,grading_reference,notes
)
select s.id,src.id,'صحيح البخاري',e.number,e.chapter,'sahih',
       'صحيح البخاري',e.url,e.notes
from evidence e
join public.stories s on s.slug=e.slug
join public.sources src on src.kind='hadith'
 and src.title='صحيح البخاري' and src.author='محمد بن إسماعيل البخاري'
 and src.url=e.url
where not exists (
 select 1 from public.hadith_evidence h
 where h.story_id=s.id and h.collection='صحيح البخاري'
   and h.hadith_number=e.number
);

commit;


-- ================= supabase/verified-story-evidence-batch-03.sql =================
-- Verified supplementary hadith evidence: Ayyub, Isma'il, Dawud, Zakariyya, and Maryam.
-- References checked against the linked Sahih al-Bukhari / Sahih Muslim entries.
-- This migration stores source references and editorial notes only, not hadith quotations.
-- Safe to re-run.

begin;

insert into public.sources(kind,title,author,url,notes)
select 'hadith',v.title,v.author,v.url,v.notes
from (values
 ('صحيح البخاري','محمد بن إسماعيل البخاري','https://sunnah.com/bukhari:3391','صحيح البخاري، كتاب أحاديث الأنبياء، حديث 3391؛ خبر أيوب عليه السلام.'),
 ('صحيح البخاري','محمد بن إسماعيل البخاري','https://sunnah.com/bukhari:3364','صحيح البخاري، كتاب أحاديث الأنبياء، حديث 3364؛ خبر هاجر وإسماعيل وإسكانهما بمكة وبناء البيت.'),
 ('صحيح البخاري','محمد بن إسماعيل البخاري','https://sunnah.com/bukhari:3420','صحيح البخاري، كتاب أحاديث الأنبياء، حديث 3420؛ صوم داود وقيامه.'),
 ('صحيح مسلم','مسلم بن الحجاج','https://sunnah.com/muslim:2379','صحيح مسلم، كتاب الفضائل، حديث 2379؛ خبر أن زكريا عليه السلام كان نجاراً.'),
 ('صحيح البخاري','محمد بن إسماعيل البخاري','https://sunnah.com/bukhari:3432','صحيح البخاري، كتاب أحاديث الأنبياء، حديث 3432؛ فضل مريم ابنة عمران.')
) as v(title,author,url,notes)
where not exists (
 select 1 from public.sources x
 where x.kind='hadith' and x.title=v.title
   and x.author=v.author and x.url=v.url
);

with evidence(slug,collection,number,chapter,url,notes) as (
 values
 ('story-of-ayyub','صحيح البخاري','3391','كتاب أحاديث الأنبياء','https://sunnah.com/bukhari:3391',
  'خبر أيوب عليه السلام في ابتلائه وما أكرمه الله به؛ راجع متن الرواية في المصدر.'),
 ('story-of-ismail','صحيح البخاري','3364','كتاب أحاديث الأنبياء','https://sunnah.com/bukhari:3364',
  'يتناول إسكان إبراهيم لهاجر وإسماعيل بمكة، وخبر زمزم وما اتصل ببناء البيت.'),
 ('story-of-dawud','صحيح البخاري','3420','كتاب أحاديث الأنبياء','https://sunnah.com/bukhari:3420',
  'يذكر الحديث صوم داود عليه السلام وقيامه، بوصفهما من أحب الصيام والصلاة إلى الله.'),
 ('story-of-zakariya','صحيح مسلم','2379','كتاب الفضائل','https://sunnah.com/muslim:2379',
  'حديث موجز يذكر أن زكريا عليه السلام كان نجاراً.'),
 ('story-of-maryam','صحيح البخاري','3432','كتاب أحاديث الأنبياء','https://sunnah.com/bukhari:3432',
  'حديث في فضل مريم ابنة عمران؛ لا يورد تفاصيل ولادتها أو قصتها.')
)
insert into public.hadith_evidence(
 story_id,source_id,collection,hadith_number,book_chapter,grade,
 grading_authority,grading_reference,notes
)
select s.id,src.id,e.collection,e.number,e.chapter,'sahih',
       e.collection,e.url,e.notes
from evidence e
join public.stories s on s.slug=e.slug
join public.sources src on src.kind='hadith'
 and src.title=e.collection and src.url=e.url
where not exists (
 select 1 from public.hadith_evidence h
 where h.story_id=s.id and h.collection=e.collection
   and h.hadith_number=e.number
);

commit;


-- ================= supabase/verified-story-evidence-batch-04.sql =================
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


-- ================= supabase/verified-story-evidence-batch-05.sql =================
-- Source-linked Ibn Kathir tafsir summaries for Yunus, Sulayman, Isa, and Dawud.
-- All summaries are paraphrases, not verbatim quotations.
-- Safe to re-run.

begin;

alter table public.tafsir_citations add column if not exists summary_ar text;
alter table public.tafsir_citations add column if not exists summary_en text;

insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','تفسير القرآن العظيم','إسماعيل بن عمر بن كثير','دار طيبة','تحقيق سامي بن محمد سلامة',v.url,v.notes
from (values
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura21-aya87.html','مرجع تفسير ابن كثير عند الآية 87 من سورة الأنبياء؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.'),
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura27-aya18.html','مرجع تفسير ابن كثير عند الآية 18 من سورة النمل؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.'),
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura3-aya45.html','مرجع تفسير ابن كثير عند الآية 45 من سورة آل عمران؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.'),
 ('https://quran.ksu.edu.sa/tafseer/katheer/sura38-aya17.html','مرجع تفسير ابن كثير عند الآية 17 من سورة ص؛ الملخص المرتبط به إعادة صياغة لا اقتباس حرفي.')
) as v(url,notes)
where not exists (
 select 1 from public.sources x
 where x.kind='tafsir' and x.title='تفسير القرآن العظيم'
   and x.author='إسماعيل بن عمر بن كثير' and x.url=v.url
);

with evidence(slug,url,passage,summary_ar,summary_en) as (
 values
 ('story-of-yunus','https://quran.ksu.edu.sa/tafseer/katheer/sura21-aya87.html','سورة الأنبياء 21:87',
  'يفصل ابن كثير خبر يونس عليه السلام ودعوته لقومه، وخروجه، وندائه لله في الظلمات بالتوحيد والتنزيه والاعتراف بالتقصير، ثم يذكر وجوه الروايات الواردة في القصة. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir recounts Jonah’s mission to his people, his departure, and his supplication in the darkness affirming Allah’s oneness, glorifying Him, and acknowledging his shortcoming. He also discusses transmitted reports about the episode. Paraphrase, not a quotation.'),
 ('story-of-sulayman','https://quran.ksu.edu.sa/tafseer/katheer/sura27-aya18.html','سورة النمل 27:18',
  'يفسر ابن كثير مرور سليمان وجنوده بوادي النمل، وتحذير النملة قومها من أن تطأهم الخيل دون قصد، وفهم سليمان كلامها. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir explains that Solomon and his troops passed through the valley of the ants, where an ant warned the others to enter their dwellings lest they be crushed unintentionally; Solomon understood her warning. Paraphrase, not a quotation.'),
 ('story-of-isa','https://quran.ksu.edu.sa/tafseer/katheer/sura3-aya45.html','سورة آل عمران 3:45',
  'يفسر ابن كثير بشارة الملائكة لمريم بعيسى عليه السلام، وكونه مولوداً بكلمة من الله، ورفعة مكانته في الدنيا والآخرة. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir explains the angels’ glad tidings to Mary of Jesus, his coming by Allah’s command, and his honoured standing in this world and the Hereafter. Paraphrase, not a quotation.'),
 ('story-of-dawud','https://quran.ksu.edu.sa/tafseer/katheer/sura38-aya17.html','سورة ص 38:17',
  'يبين ابن كثير أن داود عليه السلام وُصف بالقوة في العلم والعمل والطاعة، ويذكر عبادته من قيام وصيام، ويربط ذلك بالحديث الصحيح في صلاته وصومه. هذا ملخص بالمعنى لا نقل حرفي.',
  'Ibn Kathir explains that David was described as possessing strength in knowledge, action, and worship. He mentions David’s night prayer and fasting and connects the passage with the authentic hadith describing his worship. Paraphrase, not a quotation.')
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
