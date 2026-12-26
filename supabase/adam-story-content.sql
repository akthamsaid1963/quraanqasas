-- Adam (peace be upon him): editorial content expansion
-- Run once in Supabase SQL Editor. Safe to re-run.
alter table public.tafsir_citations add column if not exists summary_ar text;
alter table public.tafsir_citations add column if not exists summary_en text;

-- Register primary source editions.
insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','جامع البيان عن تأويل آي القرآن','محمد بن جرير الطبري','دار هجر','تحقيق عبد الله التركي','https://quran.ksu.edu.sa/tafseer/tabary/sura2-aya30.html','تفسير بالمأثور؛ تُراجع الأقوال بأسانيدها ولا تُسوّى جميع الروايات في الدرجة.'
where not exists(select 1 from public.sources where title='جامع البيان عن تأويل آي القرآن' and author='محمد بن جرير الطبري');
insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','تفسير القرآن العظيم','إسماعيل بن عمر بن كثير','دار طيبة','تحقيق سامي بن محمد سلامة','https://quran.ksu.edu.sa/tafseer/katheer/sura2-aya30.html','تفسير ابن كثير؛ تمييز المرفوع الصحيح من الآثار والأخبار الإسرائيلية.'
where not exists(select 1 from public.sources where title='تفسير القرآن العظيم' and author='إسماعيل بن عمر بن كثير');
insert into public.sources(kind,title,author,publisher,edition,url,notes)
select 'tafsir','الجامع لأحكام القرآن','محمد بن أحمد الأنصاري القرطبي','دار الكتب المصرية','طبعات متعددة','https://quran.ksu.edu.sa/tafseer/qortobi/sura2-aya30.html','تفسير القرطبي؛ مرجع لغوي وفقهي وتفسيري.'
where not exists(select 1 from public.sources where title='الجامع لأحكام القرآن' and author='محمد بن أحمد الأنصاري القرطبي');
insert into public.sources(kind,title,author,url,notes)
select 'hadith','صحيح البخاري','محمد بن إسماعيل البخاري','https://dorar.net/hadith-category/cat/353fa641b9c6f58735bf39a36483255d','أحاديث قصة آدم؛ أرقام الحديث بحسب الترقيم المتداول.'
where not exists(select 1 from public.sources where title='صحيح البخاري' and author='محمد بن إسماعيل البخاري');
insert into public.sources(kind,title,author,url,notes)
select 'hadith','صحيح مسلم','مسلم بن الحجاج','https://sunna.alifta.gov.sa/BookToc/ViewMatnPage?MainID=19642','كتاب القدر، باب حجاج آدم وموسى؛ وكتاب الجنة وصفة نعيمها.'
where not exists(select 1 from public.sources where title='صحيح مسلم' and author='مسلم بن الحجاج');

-- Detailed bilingual narrative: only facts established by the Qur'an are stated as such.
insert into public.story_translations(story_id,language_code,title,summary,body,lessons)
select s.id,'ar','قصة آدم عليه السلام',
'خلق الله آدم وكرّمه بالعلم، وأمر الملائكة بالسجود له، وأسكنه وزوجه الجنة، وحذّرهما من الشيطان والشجرة. ثم وقعت الزلة، فبادرا إلى الاعتراف وطلب المغفرة، فتاب الله على آدم وهداه، وجعل الأرض دار ابتلاء واتباع للوحي.',
'**1. الاستخلاف في الأرض:** أخبر الله الملائكة أنه جاعل في الأرض خليفة، وذكر سؤالهم عن وقوع الفساد وسفك الدماء، وجاء الجواب الإلهي: ﴿إني أعلم ما لا تعلمون﴾ (البقرة 30). لا يذكر القرآن أن سؤال الملائكة كان اعتراضًا؛ وتفاصيل سبب علمهم بذلك محل بحث تفسيري.

**2. تعليم آدم:** علّم الله آدم الأسماء كلها، ثم عرض المعروضات على الملائكة، فأقروا بأن علمهم محدود بما علّمهم الله (البقرة 31–33). يبرز هذا المشهد فضل العلم وتعليم الله للإنسان.

**3. السجود وامتناع إبليس:** أمر الله الملائكة بالسجود لآدم فسجدوا إلا إبليس؛ أبى واستكبر واحتج بأصل خلقه من النار والطين (البقرة 34؛ الأعراف 11–18؛ الحجر 28–44؛ ص 71–85). ويقرر القرآن في موضع آخر أن إبليس كان من الجن (الكهف 50)، فلا يصح وصفه بأنه مَلَك.

**4. السكن في الجنة والنهي:** أسكن الله آدم وزوجه الجنة، وأباح لهما الأكل منها، ونهاهما عن شجرة معينة دون أن يحدد القرآن نوعها (البقرة 35؛ الأعراف 19؛ طه 117–119). لذلك لا يُجزم باسم الشجرة أو نوع ثمرها.

**5. الوسوسة والزلة:** وسوس الشيطان لهما، وزيّن لهما الأكل من الشجرة، وحلف أنه ناصح لهما. فأكلا منها، فبدت لهما سوآتهما وأخذا يخصفان عليهما من ورق الجنة (الأعراف 20–22؛ طه 120–121). ويصف القرآن فعل آدم بالعصيان والغواية، ولا يجعل ذلك مبررًا لنسبة الخطيئة إلى ذريته.

**6. التوبة والاصطفاء:** اعترف آدم وزوجه فقالا: ﴿ربنا ظلمنا أنفسنا وإن لم تغفر لنا وترحمنا لنكونن من الخاسرين﴾ (الأعراف 23). وذكر القرآن أن آدم تلقى كلمات من ربه فتاب عليه، وأن الله اجتباه وتاب عليه وهداه (البقرة 37؛ طه 122). فلا توجد في الإسلام خطيئة موروثة؛ كل نفس مسؤولة عن عملها.

**7. الهبوط وبداية التكليف في الأرض:** قضى الله بالهبوط إلى الأرض، وجعل فيها مستقرًا ومتاعًا إلى حين، وأخبر أن الهدى سيأتي، وأن من اتبع هدى الله لا يضل ولا يشقى (البقرة 36–39؛ الأعراف 24–25؛ طه 123). وهكذا تختم القصة بفتح باب الهداية والتوبة، لا باليأس.

**حدود ما يثبته النص:** لا يحدد القرآن اسم زوجة آدم، ولا نوع الشجرة، ولا موضع الجنة، ولا مكان الهبوط، ولا مدة إقامة آدم فيها، ولا أسماء أبنائه في هذا السياق. لا تُعرض التفاصيل المشهورة في هذه المسائل على أنها حقائق قرآنية.',
'1. العلم فضل من الله، ويقتضي التواضع لا الكبر.
2. الكبر واحتقار الآخرين من أعظم أسباب السقوط، كما في موقف إبليس.
3. الشيطان عدو معلن، ووسوسته تقوم على التزيين والخداع والحلف الكاذب.
4. لا يجوز الاقتراب من أسباب المعصية بعد النهي عنها.
5. الاعتراف بالخطأ والتوبة والاستغفار طريق الرجوع إلى الله.
6. لا يحمل إنسان ذنب غيره؛ والمسؤولية فردية.
7. النجاة مرتبطة باتباع هدى الله والوحي.'
from public.stories s where s.slug='story-of-adam'
on conflict(story_id,language_code) do update set title=excluded.title,summary=excluded.summary,body=excluded.body,lessons=excluded.lessons;

insert into public.story_translations(story_id,language_code,title,summary,body,lessons)
select s.id,'en','The Story of Adam (peace be upon him)',
'Allah created Adam and honored him with knowledge, commanded the angels to prostrate before him, and settled him and his wife in the Garden. After Satan deceived them and they ate from the forbidden tree, they acknowledged their wrong, sought forgiveness, and Allah accepted Adam’s repentance and guided him.',
'**1. The human being entrusted on earth:** Allah told the angels that He would place a successive authority on earth. Their question about corruption and bloodshed is followed by Allah’s statement: “I know what you do not know” (Qur’an 2:30). The Qur’an does not explicitly state why the angels raised this question; explanations belong to tafsir.

**2. Adam is taught the names:** Allah taught Adam the names and asked the angels to identify what had been presented to them. They acknowledged that they knew only what Allah had taught them (2:31–33). The passage highlights the gift of knowledge and human learning.

**3. The command to prostrate and Iblis’s refusal:** The angels prostrated at Allah’s command, but Iblis refused out of arrogance and argued that fire was superior to clay (2:34; 7:11–18; 15:28–44; 38:71–85). The Qur’an elsewhere explicitly says Iblis was one of the jinn (18:50); he should not be described as an angel.

**4. The Garden and the prohibition:** Adam and his wife were allowed to enjoy the Garden but were told not to approach a particular tree (2:35; 7:19; 20:117–119). The Qur’an does not identify the tree or its fruit, so claims naming it should not be presented as established fact.

**5. Temptation and the lapse:** Satan whispered to them, deceived them, and swore that he was advising them sincerely. They ate from the tree, became aware of their nakedness, and covered themselves with leaves from the Garden (7:20–22; 20:120–121). The Qur’an describes Adam’s disobedience plainly, while also showing the way to repentance.

**6. Repentance and divine guidance:** They prayed: “Our Lord! We have wronged ourselves. If You do not forgive us and have mercy on us, we will surely be among the losers” (7:23). Allah accepted Adam’s repentance and guided him (2:37; 20:122). Islamic teaching does not make Adam’s sin an inherited guilt borne by his descendants.

**7. Descent and guidance on earth:** Allah decreed their descent to earth, where humanity would live for an appointed time. He promised guidance, and whoever follows His guidance will neither go astray nor suffer (2:36–39; 7:24–25; 20:123).

**What the Qur’an does not specify:** In these passages, the Qur’an does not name Adam’s wife, identify the tree, locate the Garden geographically, specify the landing place, state the length of Adam’s stay, or give the names of his children. Later reports on such details must be clearly labeled and assessed rather than stated as Qur’anic facts.',
'1. Knowledge is a gift from Allah and should lead to humility.
2. Arrogance and self-superiority lead to ruin, as shown by Iblis.
3. Satan deceives through beautification, false promises, and false oaths.
4. Believers should keep away from the paths that lead to disobedience.
5. Admitting wrongdoing and seeking forgiveness are the path back to Allah.
6. No soul bears another soul’s sin; accountability is individual.
7. Safety lies in following divine guidance.'
from public.stories s where s.slug='story-of-adam'
on conflict(story_id,language_code) do update set title=excluded.title,summary=excluded.summary,body=excluded.body,lessons=excluded.lessons;

-- Add the principal narrative ranges. Text is loaded verse-by-verse from the public AlQuran Cloud Quran text API by the expandable reader.
insert into public.quran_passages(story_id,surah_number,ayah_start,ayah_end,source_url)
select s.id,v.surah,v.a,v.b,'https://quran.com/'||v.surah||'/'||v.a||'-'||v.b
from public.stories s
cross join (values (2,30,39),(7,11,27),(20,115,123),(15,26,44),(17,61,65),(18,50,50),(38,71,85)) as v(surah,a,b)
where s.slug='story-of-adam'
and not exists(select 1 from public.quran_passages q where q.story_id=s.id and q.surah_number=v.surah and q.ayah_start=v.a and q.ayah_end=v.b);

-- Store source-linked interpretive summaries, explicitly labeled as summaries rather than verbatim quotations.
insert into public.tafsir_citations(story_id,source_id,scholar,work_title,passage_reference,summary_ar,summary_en)
select s.id,src.id,src.author,src.title,'البقرة 30–39؛ الأعراف 11–27؛ طه 115–123',
'خلاصة تفسيرية: يربط الطبري خبر الاستخلاف بسؤال الملائكة عن الفساد وسفك الدماء، وينقل أقوال السلف في منشأ علمهم بذلك، ثم يفسر تعليم الأسماء بأنه إظهار لما خصّ الله به آدم من العلم. تُعرض الروايات المنقولة بأسانيدها، ولا تُعامل الأخبار الإسرائيلية كحقائق ثابتة.',
'Editorial summary: Al-Tabari discusses the vicegerency passage, records early explanations for the angels’ question, and treats the teaching of the names as a demonstration of knowledge Allah granted Adam. Reports are to be assessed individually; Israelite material is not treated as established fact.'
from public.stories s join public.sources src on src.title='جامع البيان عن تأويل آي القرآن' and src.author='محمد بن جرير الطبري'
where s.slug='story-of-adam' and not exists(select 1 from public.tafsir_citations t where t.story_id=s.id and t.source_id=src.id and t.passage_reference='البقرة 30–39؛ الأعراف 11–27؛ طه 115–123');

insert into public.tafsir_citations(story_id,source_id,scholar,work_title,passage_reference,summary_ar,summary_en)
select s.id,src.id,src.author,src.title,'البقرة 30–39؛ الأعراف 11–27؛ طه 115–123',
'خلاصة تفسيرية: يبرز ابن كثير تكريم آدم بالعلم، وامتناع إبليس استكبارًا، ووسوسة الشيطان، ثم توبة آدم. وينبه في مواضع القصة إلى وجود أخبار إسرائيلية وآثار متفاوتة، ويذكر ضعف بعض المرويات؛ لذلك لا تُدرج التفاصيل غير الثابتة في صلب الرواية.',
'Editorial summary: Ibn Kathir emphasizes Adam’s honor through knowledge, Iblis’s arrogant refusal, Satan’s temptation, and Adam’s repentance. He also records reports of varying reliability, including Israelite material, and notes weakness in some narrations; such details are therefore kept out of the established narrative.'
from public.stories s join public.sources src on src.title='تفسير القرآن العظيم' and src.author='إسماعيل بن عمر بن كثير'
where s.slug='story-of-adam' and not exists(select 1 from public.tafsir_citations t where t.story_id=s.id and t.source_id=src.id and t.passage_reference='البقرة 30–39؛ الأعراف 11–27؛ طه 115–123');

insert into public.tafsir_citations(story_id,source_id,scholar,work_title,passage_reference,summary_ar,summary_en)
select s.id,src.id,src.author,src.title,'البقرة 30–39؛ الأعراف 11–27؛ طه 115–123',
'خلاصة تفسيرية: يعالج القرطبي دلالات ألفاظ الاستخلاف والسجود والشجرة والتوبة، ويعرض أقوال أهل العلم والمسائل اللغوية والفقهية المتصلة بالآيات. تُنسب الأقوال إلى أصحابها، ويُفرّق بين دلالة النص وما يورده المفسر من آثار.',
'Editorial summary: Al-Qurtubi examines the wording and implications of vicegerency, prostration, the tree, and repentance, while presenting linguistic, legal, and exegetical discussions. Individual opinions are attributed to their scholars, and Qur’anic statements are distinguished from transmitted reports.'
from public.stories s join public.sources src on src.title='الجامع لأحكام القرآن' and src.author='محمد بن أحمد الأنصاري القرطبي'
where s.slug='story-of-adam' and not exists(select 1 from public.tafsir_citations t where t.story_id=s.id and t.source_id=src.id and t.passage_reference='البقرة 30–39؛ الأعراف 11–27؛ طه 115–123');

-- Add the sound hadith on Adam's creation and greeting, if not already present.
insert into public.hadith_evidence(story_id,source_id,collection,hadith_number,book_chapter,arabic_text,english_translation,grade,grading_authority,grading_reference,notes)
select s.id,src.id,'صحيح البخاري','3326','كتاب أحاديث الأنبياء',
'خَلَقَ اللهُ آدَمَ وَطُولُهُ سِتُّونَ ذِرَاعًا، ثُمَّ قَالَ: اذْهَبْ فَسَلِّمْ عَلَى أُولَئِكَ مِنَ الْمَلَائِكَةِ، فَاسْتَمِعْ مَا يُحَيُّونَكَ، تَحِيَّتُكَ وَتَحِيَّةُ ذُرِّيَّتِكَ، فَقَالَ: السَّلَامُ عَلَيْكُمْ، فَقَالُوا: السَّلَامُ عَلَيْكَ وَرَحْمَةُ اللهِ، فَزَادُوهُ وَرَحْمَةُ اللهِ، فَكُلُّ مَنْ يَدْخُلُ الْجَنَّةَ عَلَى صُورَةِ آدَمَ، فَلَمْ يَزَلِ الْخَلْقُ يَنْقُصُ حَتَّى الْآنَ.',
'Allah created Adam, whose height was sixty cubits. He instructed him to greet a group of angels and listen to their reply; this became the greeting for Adam and his descendants. They replied, “Peace be upon you and the mercy of Allah.” The narration continues that the people of Paradise will be in Adam’s form.',
'sahih','صحيح البخاري','3326؛ وله شاهد في صحيح مسلم 2841','رواه أبو هريرة؛ يورد هنا بلفظ مختصر، وتوجد ألفاظ وروايات في الصحيحين.'
from public.stories s join public.sources src on src.title='صحيح البخاري' and src.author='محمد بن إسماعيل البخاري'
where s.slug='story-of-adam' and not exists(select 1 from public.hadith_evidence h where h.story_id=s.id and h.collection='صحيح البخاري' and h.hadith_number='3326');

insert into public.hadith_evidence(story_id,source_id,collection,hadith_number,book_chapter,arabic_text,english_translation,grade,grading_authority,grading_reference,notes)
select s.id,src.id,'صحيح مسلم','2841','كتاب الجنة وصفة نعيمها',
'خَلَقَ اللهُ عَزَّ وَجَلَّ آدَمَ عَلَى صُورَتِهِ، طُولُهُ سِتُّونَ ذِرَاعًا، فَلَمَّا خَلَقَهُ قَالَ: اذْهَبْ فَسَلِّمْ عَلَى أُولَئِكَ النَّفَرِ مِنَ الْمَلَائِكَةِ جُلُوسٌ، فَاسْتَمِعْ مَا يُجِيبُونَكَ، فَإِنَّهَا تَحِيَّتُكَ وَتَحِيَّةُ ذُرِّيَّتِكَ، قَالَ: فَذَهَبَ فَقَالَ: السَّلَامُ عَلَيْكُمْ، فَقَالُوا: السَّلَامُ عَلَيْكَ وَرَحْمَةُ اللهِ، قَالَ: فَزَادُوهُ وَرَحْمَةُ اللهِ.',
'Allah created Adam, whose height was sixty cubits. He told him to greet the angels and listen to their reply, which would become his greeting and the greeting of his descendants. Adam said, “Peace be upon you,” and they replied, “Peace be upon you and the mercy of Allah.”',
'sahih','صحيح مسلم','2841؛ وله شاهد في صحيح البخاري 3326','رواه أبو هريرة؛ هذا الحديث في صفة خلق آدم والتحية.'
from public.stories s join public.sources src on src.title='صحيح مسلم' and src.author='مسلم بن الحجاج'
where s.slug='story-of-adam' and not exists(select 1 from public.hadith_evidence h where h.story_id=s.id and h.collection='صحيح مسلم' and h.hadith_number='2841');

-- Make the existing Adam–Moses narration explicitly source-linked and keep its known grading.
update public.hadith_evidence h set
 source_id=src.id,
 grade='sahih',
 grading_authority='صحيح مسلم',
 grading_reference='صحيح مسلم 2652؛ صحيح البخاري 3409',
 notes=coalesce(h.notes,'') || case when coalesce(h.notes,'')='' then '' else E'\n' end || 'حديث صحيح في باب حجاج آدم وموسى؛ لا يدل على إباحة المعصية، وإنما يتناول الاحتجاج بالقدر على المصيبة بعد التوبة.'
from public.stories s, public.sources src
where h.story_id=s.id and s.slug='story-of-adam' and h.hadith_number='2652' and src.title='صحيح مسلم' and src.author='مسلم بن الحجاج';

-- End of Adam story content migration.
