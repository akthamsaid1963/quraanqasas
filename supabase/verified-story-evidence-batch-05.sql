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
