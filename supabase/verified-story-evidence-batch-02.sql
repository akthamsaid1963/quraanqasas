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
