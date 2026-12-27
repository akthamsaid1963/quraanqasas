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
