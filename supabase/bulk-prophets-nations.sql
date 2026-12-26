-- Bulk starter catalogue for Prophets and Qur'anic nations.
-- Safe to re-run. All new entries are DRAFT and require scholarly review before publication.
-- Quran passage text is loaded by the site from the configured Quran text service.
-- This file adds catalogue records, bilingual editorial summaries, and passage references.
-- It intentionally does NOT invent hadith quotations or tafsir page citations.

begin;

with seed(slug, category, title_ar, title_en, summary_ar, summary_en) as (
 values
 ('story-of-idris','prophet','إدريس عليه السلام','Idris','ذكره القرآن بالصدق والنبوة ورفعة المكانة.','The Qur’an mentions Idris as truthful, a prophet, and raised to a high station.'),
 ('story-of-nuh','prophet','نوح عليه السلام','Noah','دعا نوح قومه إلى عبادة الله وحده، وصبر على تكذيبهم، فنجّى الله المؤمنين في الفلك.','Noah called his people to worship Allah alone and endured their rejection; Allah saved the believers in the Ark.'),
 ('story-of-hud','prophet','هود عليه السلام','Hud','أرسل الله هوداً إلى عاد، فدعاهم إلى التوحيد وترك الاستكبار، فكذبوه فأخذهم العذاب.','Allah sent Hud to ‘Ad. He called them to monotheism and humility; they rejected him and were punished.'),
 ('story-of-salih','prophet','صالح عليه السلام','Salih','أرسل صالح إلى ثمود، وجعل الله الناقة آية لهم، لكنهم عقروا الناقة وكذبوا.','Salih was sent to Thamud. The she-camel was given as a sign, but they hamstrung it and rejected the warning.'),
 ('story-of-lut','prophet','لوط عليه السلام','Lot','دعا لوط قومه إلى التقوى وترك الفاحشة، ونجّى الله لوطاً وأهله إلا امرأته.','Lot called his people to righteousness and away from grave wrongdoing. Allah saved Lot and his family except his wife.'),
 ('story-of-ismail','prophet','إسماعيل عليه السلام','Ishmael','وصفه القرآن بصدق الوعد والنبوة، وذكر مشاركته إبراهيم في رفع قواعد البيت.','The Qur’an describes Ishmael as true to his promise and a prophet, and mentions his joining Abraham in raising the foundations of the House.'),
 ('story-of-ishaq','prophet','إسحاق عليه السلام','Isaac','بشّر الله إبراهيم بإسحاق، وجعله نبياً من الصالحين.','Allah gave Abraham glad tidings of Isaac and made him a prophet among the righteous.'),
 ('story-of-yaqub','prophet','يعقوب عليه السلام','Jacob','يعرض القرآن صبر يعقوب وثقته بالله في محنته بفقد يوسف.','The Qur’an portrays Jacob’s patience and trust in Allah during the trial of losing Joseph.'),
 ('story-of-ayyub','prophet','أيوب عليه السلام','Job','ابتلى الله أيوب بالضر، فصبر ودعا ربه، فكشف الله ما به وأعاد إليه الخير.','Job was tested with hardship; he remained patient and called upon his Lord, who relieved him.'),
 ('story-of-shuayb','prophet','شعيب عليه السلام','Shu’ayb','دعا شعيب أهل مدين إلى التوحيد والعدل في الكيل والميزان وترك الفساد.','Shu’ayb called the people of Midian to worship Allah, deal fairly in measure and weight, and avoid corruption.'),
 ('story-of-musa','prophet','موسى عليه السلام','Moses','تتناول الآيات نشأة موسى ورسالته إلى فرعون وخروج بني إسرائيل ومواقف من حياته.','The Qur’anic passages cover Moses’ early life, his mission to Pharaoh, the deliverance of the Children of Israel, and other episodes.'),
 ('story-of-harun','prophet','هارون عليه السلام','Aaron','كان هارون نبياً وأخاً لموسى ووزيراً له في تبليغ الرسالة.','Aaron was a prophet and Moses’ brother and supporter in delivering the message.'),
 ('story-of-dawud','prophet','داود عليه السلام','David','آتَى الله داود الملك والحكمة والزبور، وذكر القرآن مواقف من عدله وعبادته.','Allah granted David kingship, wisdom, and the Psalms; the Qur’an recounts aspects of his worship and judgment.'),
 ('story-of-sulayman','prophet','سليمان عليه السلام','Solomon','آتَى الله سليمان ملكاً عظيماً وسخّر له من خلقه، وتذكر الآيات قصة النملة وملكة سبأ.','Allah granted Solomon a great kingdom and subjected creatures to him; the Qur’an recounts the ant and the Queen of Sheba.'),
 ('story-of-ilyas','prophet','إلياس عليه السلام','Elijah','دعا إلياس قومه إلى عبادة الله وترك عبادة بعل.','Elijah called his people to worship Allah and abandon the worship of Baal.'),
 ('story-of-al-yasa','prophet','اليسع عليه السلام','Elisha','ذكر القرآن اليسع في جملة الأنبياء الأخيار من غير تفصيل واسع لقصته.','The Qur’an names Elisha among the chosen and righteous, without giving an extended narrative.'),
 ('story-of-yunus','prophet','يونس عليه السلام','Jonah','تذكر الآيات مغاضبة يونس وخروجه، ونداءه في الظلمات، ونجاة الله له واستجابة قومه.','The passages recount Jonah’s departure, his supplication in the darkness, Allah’s deliverance, and his people’s belief.'),
 ('story-of-zakariya','prophet','زكريا عليه السلام','Zechariah','دعا زكريا ربه أن يهب له ذرية طيبة، فبشّره الله بيحيى.','Zechariah prayed for righteous offspring, and Allah gave him glad tidings of John.'),
 ('story-of-yahya','prophet','يحيى عليه السلام','John the Baptist','آتَى الله يحيى الحكم صبياً، ووصفه بالحنان والزكاة والتقوى.','Allah granted John wisdom as a child and described him as compassionate, pure, and God-fearing.'),
 ('story-of-maryam','other','مريم عليها السلام','Mary','يعرض القرآن اصطفاء مريم وبشارة الملائكة وولادة عيسى وما واجهته من ابتلاء.','The Qur’an recounts Mary’s being chosen, the angels’ glad tidings, Jesus’ birth, and her trial.'),
 ('story-of-isa','prophet','عيسى عليه السلام','Jesus','تتناول الآيات بشارة مريم وولادة عيسى ومعجزاته بإذن الله ورفعه.','The passages cover the glad tidings to Mary, Jesus’ birth, his signs by Allah’s permission, and his being raised.'),
 ('story-of-muhammad','prophet','محمد ﷺ','Muhammad','تتناول الآيات بعثته ورحمته للعالمين ومواقف من دعوته وهجرته وجهاده وصبره.','The Qur’an describes his mission as mercy to the worlds and recounts aspects of his call, migration, struggle, and patience.'),
 ('nation-of-nuh','nation','قوم نوح','The People of Noah','كذب قوم نوح رسولهم، فنجّى الله نوحاً ومن آمن معه وأغرق المكذبين.','Noah’s people rejected their messenger; Allah saved Noah and the believers and drowned the rejecters.'),
 ('nation-of-ad','nation','عاد','The People of ‘Ad','استكبرت عاد وكذبت هوداً، فأهلكهم الله بريح صرصر عاتية.','‘Ad grew arrogant and rejected Hud; Allah destroyed them with a furious, violent wind.'),
 ('nation-of-thamud','nation','ثمود','The People of Thamud','كذبت ثمود صالحاً وعقرت الناقة، فأخذتهم الرجفة والصيحة.','Thamud rejected Salih and hamstrung the she-camel; the blast and quake seized them.'),
 ('nation-of-madyan','nation','أهل مدين','The People of Midian','دعاهم شعيب إلى التوحيد والوفاء بالكيل والميزان، فكذبوا وأخذهم العذاب.','Shu’ayb called them to monotheism and fair measure; they rejected him and were seized by punishment.'),
 ('nation-of-lut','nation','قوم لوط','The People of Lot','كذب قوم لوط نبيهم، فجاءهم العذاب ونجّى الله لوطاً ومن آمن معه.','Lot’s people rejected him; punishment came, while Allah saved Lot and those with him.'),
 ('nation-of-pharaoh','nation','فرعون وملؤه','Pharaoh and His People','استكبر فرعون وملؤه وكذبوا موسى، ونجّى الله بني إسرائيل وأغرق فرعون وجنده.','Pharaoh and his chiefs were arrogant and rejected Moses; Allah delivered the Children of Israel and drowned Pharaoh and his forces.'),
 ('nation-of-children-of-israel','nation','بنو إسرائيل','The Children of Israel','ترد أخبار بني إسرائيل في مواضع كثيرة، وفيها النعم والعهود والابتلاءات ومواقف الطاعة والمعصية.','The Qur’an recounts many episodes involving the Children of Israel: blessings, covenants, trials, and acts of obedience and disobedience.'),
 ('nation-of-saba','nation','سبأ','Sheba','تذكر سورة سبأ نعمة الجنتين ثم الإعراض عن الشكر وما ترتب عليه من سيل العرم.','Surah Saba describes the blessing of the two gardens, the people’s ingratitude, and the flood of the dam.'),
 ('nation-of-people-of-sabbath','nation','أصحاب السبت','The Sabbath-breakers','تذكر الآيات ابتلاء جماعة من بني إسرائيل بالنهي عن الاعتداء في السبت.','The Qur’an recounts a group among the Children of Israel tested by the prohibition against violating the Sabbath.'),
 ('nation-of-people-of-cave','other','أصحاب الكهف','The People of the Cave','فتية آمنوا بربهم فآواهم الله إلى الكهف، وجعل قصتهم آية في الثبات والبعث.','Young believers took refuge in a cave; their story is a sign of steadfastness and resurrection.'),
 ('nation-of-people-of-garden','other','أصحاب الجنة','The Owners of the Garden','تضرب سورة القلم مثلاً بأصحاب جنة عزموا على منع المساكين حقهم فابتلوا بذهابها.','Surah al-Qalam gives the example of garden owners who planned to deny the poor their due and lost their garden.'),
 ('nation-of-people-of-ukhdud','nation','أصحاب الأخدود','The People of the Trench','تذكر سورة البروج أصحاب الأخدود وما تعرض له المؤمنون من الاضطهاد بسبب إيمانهم.','Surah al-Buruj mentions the People of the Trench and the persecution believers endured for their faith.'),
 ('nation-of-elephant','nation','أصحاب الفيل','The People of the Elephant','تذكر سورة الفيل كيف أبطل الله كيد أصحاب الفيل وأرسل عليهم طيراً أبابيل.','Surah al-Fil recounts how Allah thwarted the People of the Elephant and sent birds in flocks against them.')
)
insert into public.stories(slug,category,status,israa_excluded)
select slug,category::public.story_category,'draft',true from seed
on conflict(slug) do nothing;

with seed(slug, title_ar, title_en, summary_ar, summary_en) as (
 values
  ('story-of-idris','إدريس عليه السلام','Idris','ذكره القرآن بالصدق والنبوة ورفعة المكانة.','The Qur’an mentions Idris as truthful, a prophet, and raised to a high station.'),
 ('story-of-nuh','نوح عليه السلام','Noah','دعا نوح قومه إلى عبادة الله وحده، وصبر على تكذيبهم، فنجّى الله المؤمنين في الفلك.','Noah called his people to worship Allah alone and endured their rejection; Allah saved the believers in the Ark.'),
 ('story-of-hud','هود عليه السلام','Hud','أرسل الله هوداً إلى عاد، فدعاهم إلى التوحيد وترك الاستكبار، فكذبوه فأخذهم العذاب.','Allah sent Hud to ‘Ad. He called them to monotheism and humility; they rejected him and were punished.'),
 ('story-of-salih','صالح عليه السلام','Salih','أرسل صالح إلى ثمود، وجعل الله الناقة آية لهم، لكنهم عقروا الناقة وكذبوا.','Salih was sent to Thamud. The she-camel was given as a sign, but they hamstrung it and rejected the warning.'),
 ('story-of-lut','لوط عليه السلام','Lot','دعا لوط قومه إلى التقوى وترك الفاحشة، ونجّى الله لوطاً وأهله إلا امرأته.','Lot called his people to righteousness and away from grave wrongdoing. Allah saved Lot and his family except his wife.'),
 ('story-of-ismail','إسماعيل عليه السلام','Ishmael','وصفه القرآن بصدق الوعد والنبوة، وذكر مشاركته إبراهيم في رفع قواعد البيت.','The Qur’an describes Ishmael as true to his promise and a prophet, and mentions his joining Abraham in raising the foundations of the House.'),
 ('story-of-ishaq','إسحاق عليه السلام','Isaac','بشّر الله إبراهيم بإسحاق، وجعله نبياً من الصالحين.','Allah gave Abraham glad tidings of Isaac and made him a prophet among the righteous.'),
 ('story-of-yaqub','يعقوب عليه السلام','Jacob','يعرض القرآن صبر يعقوب وثقته بالله في محنته بفقد يوسف.','The Qur’an portrays Jacob’s patience and trust in Allah during the trial of losing Joseph.'),
 ('story-of-ayyub','أيوب عليه السلام','Job','ابتلى الله أيوب بالضر، فصبر ودعا ربه، فكشف الله ما به وأعاد إليه الخير.','Job was tested with hardship; he remained patient and called upon his Lord, who relieved him.'),
 ('story-of-shuayb','شعيب عليه السلام','Shu’ayb','دعا شعيب أهل مدين إلى التوحيد والعدل في الكيل والميزان وترك الفساد.','Shu’ayb called the people of Midian to worship Allah, deal fairly in measure and weight, and avoid corruption.'),
 ('story-of-musa','موسى عليه السلام','Moses','تتناول الآيات نشأة موسى ورسالته إلى فرعون وخروج بني إسرائيل ومواقف من حياته.','The Qur’anic passages cover Moses’ early life, his mission to Pharaoh, the deliverance of the Children of Israel, and other episodes.'),
 ('story-of-harun','هارون عليه السلام','Aaron','كان هارون نبياً وأخاً لموسى ووزيراً له في تبليغ الرسالة.','Aaron was a prophet and Moses’ brother and supporter in delivering the message.'),
 ('story-of-dawud','داود عليه السلام','David','آتَى الله داود الملك والحكمة والزبور، وذكر القرآن مواقف من عدله وعبادته.','Allah granted David kingship, wisdom, and the Psalms; the Qur’an recounts aspects of his worship and judgment.'),
 ('story-of-sulayman','سليمان عليه السلام','Solomon','آتَى الله سليمان ملكاً عظيماً وسخّر له من خلقه، وتذكر الآيات قصة النملة وملكة سبأ.','Allah granted Solomon a great kingdom and subjected creatures to him; the Qur’an recounts the ant and the Queen of Sheba.'),
 ('story-of-ilyas','إلياس عليه السلام','Elijah','دعا إلياس قومه إلى عبادة الله وترك عبادة بعل.','Elijah called his people to worship Allah and abandon the worship of Baal.'),
 ('story-of-al-yasa','اليسع عليه السلام','Elisha','ذكر القرآن اليسع في جملة الأنبياء الأخيار من غير تفصيل واسع لقصته.','The Qur’an names Elisha among the chosen and righteous, without giving an extended narrative.'),
 ('story-of-yunus','يونس عليه السلام','Jonah','تذكر الآيات مغاضبة يونس وخروجه، ونداءه في الظلمات، ونجاة الله له واستجابة قومه.','The passages recount Jonah’s departure, his supplication in the darkness, Allah’s deliverance, and his people’s belief.'),
 ('story-of-zakariya','زكريا عليه السلام','Zechariah','دعا زكريا ربه أن يهب له ذرية طيبة، فبشّره الله بيحيى.','Zechariah prayed for righteous offspring, and Allah gave him glad tidings of John.'),
 ('story-of-yahya','يحيى عليه السلام','John the Baptist','آتَى الله يحيى الحكم صبياً، ووصفه بالحنان والزكاة والتقوى.','Allah granted John wisdom as a child and described him as compassionate, pure, and God-fearing.'),
 ('story-of-maryam','مريم عليها السلام','Mary','يعرض القرآن اصطفاء مريم وبشارة الملائكة وولادة عيسى وما واجهته من ابتلاء.','The Qur’an recounts Mary’s being chosen, the angels’ glad tidings, Jesus’ birth, and her trial.'),
 ('story-of-isa','عيسى عليه السلام','Jesus','تتناول الآيات بشارة مريم وولادة عيسى ومعجزاته بإذن الله ورفعه.','The passages cover the glad tidings to Mary, Jesus’ birth, his signs by Allah’s permission, and his being raised.'),
 ('story-of-muhammad','محمد ﷺ','Muhammad','تتناول الآيات بعثته ورحمته للعالمين ومواقف من دعوته وهجرته وجهاده وصبره.','The Qur’an describes his mission as mercy to the worlds and recounts aspects of his call, migration, struggle, and patience.'),
 ('nation-of-nuh','قوم نوح','The People of Noah','كذب قوم نوح رسولهم، فنجّى الله نوحاً ومن آمن معه وأغرق المكذبين.','Noah’s people rejected their messenger; Allah saved Noah and the believers and drowned the rejecters.'),
 ('nation-of-ad','عاد','The People of ‘Ad','استكبرت عاد وكذبت هوداً، فأهلكهم الله بريح صرصر عاتية.','‘Ad grew arrogant and rejected Hud; Allah destroyed them with a furious, violent wind.'),
 ('nation-of-thamud','ثمود','The People of Thamud','كذبت ثمود صالحاً وعقرت الناقة، فأخذتهم الرجفة والصيحة.','Thamud rejected Salih and hamstrung the she-camel; the blast and quake seized them.'),
 ('nation-of-madyan','أهل مدين','The People of Midian','دعاهم شعيب إلى التوحيد والوفاء بالكيل والميزان، فكذبوا وأخذهم العذاب.','Shu’ayb called them to monotheism and fair measure; they rejected him and were seized by punishment.'),
 ('nation-of-lut','قوم لوط','The People of Lot','كذب قوم لوط نبيهم، فجاءهم العذاب ونجّى الله لوطاً ومن آمن معه.','Lot’s people rejected him; punishment came, while Allah saved Lot and those with him.'),
 ('nation-of-pharaoh','فرعون وملؤه','Pharaoh and His People','استكبر فرعون وملؤه وكذبوا موسى، ونجّى الله بني إسرائيل وأغرق فرعون وجنده.','Pharaoh and his chiefs were arrogant and rejected Moses; Allah delivered the Children of Israel and drowned Pharaoh and his forces.'),
 ('nation-of-children-of-israel','بنو إسرائيل','The Children of Israel','ترد أخبار بني إسرائيل في مواضع كثيرة، وفيها النعم والعهود والابتلاءات ومواقف الطاعة والمعصية.','The Qur’an recounts many episodes involving the Children of Israel: blessings, covenants, trials, and acts of obedience and disobedience.'),
 ('nation-of-saba','سبأ','Sheba','تذكر سورة سبأ نعمة الجنتين ثم الإعراض عن الشكر وما ترتب عليه من سيل العرم.','Surah Saba describes the blessing of the two gardens, the people’s ingratitude, and the flood of the dam.'),
 ('nation-of-people-of-sabbath','أصحاب السبت','The Sabbath-breakers','تذكر الآيات ابتلاء جماعة من بني إسرائيل بالنهي عن الاعتداء في السبت.','The Qur’an recounts a group among the Children of Israel tested by the prohibition against violating the Sabbath.'),
 ('nation-of-people-of-cave','أصحاب الكهف','The People of the Cave','فتية آمنوا بربهم فآواهم الله إلى الكهف، وجعل قصتهم آية في الثبات والبعث.','Young believers took refuge in a cave; their story is a sign of steadfastness and resurrection.'),
 ('nation-of-people-of-garden','أصحاب الجنة','The Owners of the Garden','تضرب سورة القلم مثلاً بأصحاب جنة عزموا على منع المساكين حقهم فابتلوا بذهابها.','Surah al-Qalam gives the example of garden owners who planned to deny the poor their due and lost their garden.'),
 ('nation-of-people-of-ukhdud','أصحاب الأخدود','The People of the Trench','تذكر سورة البروج أصحاب الأخدود وما تعرض له المؤمنون من الاضطهاد بسبب إيمانهم.','Surah al-Buruj mentions the People of the Trench and the persecution believers endured for their faith.'),
 ('nation-of-elephant','أصحاب الفيل','The People of the Elephant','تذكر سورة الفيل كيف أبطل الله كيد أصحاب الفيل وأرسل عليهم طيراً أبابيل.','Surah al-Fil recounts how Allah thwarted the People of the Elephant and sent birds in flocks against them.')
)
insert into public.story_translations(story_id,language_code,title,summary,body,lessons)
select s.id, l.lang, case when l.lang='ar' then seed.title_ar else seed.title_en end,
       case when l.lang='ar' then seed.summary_ar else seed.summary_en end,
       case when l.lang='ar' then 'هذه مسودة تحريرية أولية. يُستكمل السرد التفصيلي بعد مراجعة جميع مواضع الآيات وأقوال المفسرين.' else 'This is an initial editorial draft. A detailed narrative will be completed after reviewing all relevant Qur’anic passages and tafsir.' end,
       case when l.lang='ar' then 'تُستخرج الدروس بعد استكمال المراجعة العلمية.' else 'Lessons will be finalized after scholarly review.' end
from seed join public.stories s on s.slug=seed.slug
cross join (values ('ar'),('en')) as l(lang)
on conflict(story_id,language_code) do nothing;

with passages(slug,surah_no,ayah_start,ayah_end) as (
 values
 ('story-of-idris',19,56,57),('story-of-idris',21,85,86),
 ('story-of-nuh',7,59,64),('story-of-nuh',11,25,49),('story-of-nuh',23,23,30),('story-of-nuh',71,1,28),
 ('story-of-hud',7,65,72),('story-of-hud',11,50,60),('story-of-hud',26,123,140),('story-of-hud',46,21,26),
 ('story-of-salih',7,73,79),('story-of-salih',11,61,68),('story-of-salih',26,141,159),('story-of-salih',91,11,15),
 ('story-of-lut',7,80,84),('story-of-lut',11,77,83),('story-of-lut',15,61,77),('story-of-lut',26,160,175),
 ('story-of-ismail',2,125,129),('story-of-ismail',19,54,55),('story-of-ismail',37,100,107),
 ('story-of-ishaq',11,69,74),('story-of-ishaq',15,53,55),('story-of-ishaq',37,112,113),
 ('story-of-yaqub',12,4,18),('story-of-yaqub',12,83,87),('story-of-yaqub',12,94,101),
 ('story-of-ayyub',21,83,84),('story-of-ayyub',38,41,44),
 ('story-of-shuayb',7,85,93),('story-of-shuayb',11,84,95),('story-of-shuayb',26,176,191),
 ('story-of-musa',20,9,98),('story-of-musa',28,3,46),('story-of-musa',7,103,162),('story-of-musa',26,10,68),
 ('story-of-harun',20,29,36),('story-of-harun',20,90,94),('story-of-harun',7,142,150),
 ('story-of-dawud',2,251,251),('story-of-dawud',21,78,80),('story-of-dawud',38,17,26),
 ('story-of-sulayman',21,78,82),('story-of-sulayman',27,15,44),('story-of-sulayman',38,30,40),
 ('story-of-ilyas',6,85,85),('story-of-ilyas',37,123,132),
 ('story-of-al-yasa',6,86,86),('story-of-al-yasa',38,48,48),
 ('story-of-yunus',10,98,98),('story-of-yunus',21,87,88),('story-of-yunus',37,139,148),('story-of-yunus',68,48,50),
 ('story-of-zakariya',3,37,41),('story-of-zakariya',19,2,11),('story-of-zakariya',21,89,90),
 ('story-of-yahya',3,39,41),('story-of-yahya',19,12,15),('story-of-yahya',21,90,90),
 ('story-of-maryam',3,35,47),('story-of-maryam',19,16,36),('story-of-maryam',66,12,12),
 ('story-of-isa',3,45,59),('story-of-isa',4,157,159),('story-of-isa',5,110,120),('story-of-isa',19,16,36),('story-of-isa',61,6,6),
 ('story-of-muhammad',3,144,148),('story-of-muhammad',9,128,129),('story-of-muhammad',33,21,40),('story-of-muhammad',48,1,29),('story-of-muhammad',93,1,11),
 ('nation-of-nuh',7,59,64),('nation-of-nuh',11,25,49),('nation-of-nuh',71,1,28),
 ('nation-of-ad',7,65,72),('nation-of-ad',11,50,60),('nation-of-ad',41,15,16),('nation-of-ad',69,6,8),
 ('nation-of-thamud',7,73,79),('nation-of-thamud',11,61,68),('nation-of-thamud',91,11,15),
 ('nation-of-madyan',7,85,93),('nation-of-madyan',11,84,95),('nation-of-madyan',29,36,37),
 ('nation-of-lut',7,80,84),('nation-of-lut',11,77,83),('nation-of-lut',26,160,175),
 ('nation-of-pharaoh',7,103,137),('nation-of-pharaoh',10,75,92),('nation-of-pharaoh',20,9,79),('nation-of-pharaoh',26,10,68),('nation-of-pharaoh',28,3,46),
 ('nation-of-children-of-israel',2,40,61),('nation-of-children-of-israel',5,20,26),('nation-of-children-of-israel',7,138,171),
 ('nation-of-saba',34,15,21),
 ('nation-of-people-of-sabbath',2,65,66),('nation-of-people-of-sabbath',7,163,166),
 ('nation-of-people-of-cave',18,9,26),
 ('nation-of-people-of-garden',68,17,33),
 ('nation-of-people-of-ukhdud',85,4,10),
 ('nation-of-elephant',105,1,5)
)
insert into public.quran_passages(story_id,surah_number,ayah_start,ayah_end)
select s.id,p.surah_no,p.ayah_start,p.ayah_end
from passages p join public.stories s on s.slug=p.slug
on conflict(story_id,surah_number,ayah_start,ayah_end) do nothing;

commit;

-- Verification after import:
-- select category,status,count(*) from public.stories group by category,status order by category,status;
-- select s.slug,count(distinct t.language_code) as languages,count(q.id) as passages
-- from public.stories s left join public.story_translations t on t.story_id=s.id
-- left join public.quran_passages q on q.story_id=s.id
-- where s.slug like 'story-%' or s.slug like 'nation-%'
-- group by s.slug order by s.slug;
