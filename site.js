const seedStories=[
{id:"adam",category:"prophets",title_ar:"آدم عليه السلام",title_en:"Adam",summary_ar:"خلق الله آدم وعلّمه وأسكنه الجنة، ثم كانت قصة الهبوط والتوبة بداية ابتلاء الإنسان في الأرض.",summary_en:"Allah created Adam, taught him and placed him in the Garden. His descent and repentance mark the beginning of human life on earth.",quran_refs:"البقرة 30–39؛ الأعراف 11–27؛ طه 115–123"},
{id:"nuh",category:"prophets",title_ar:"نوح عليه السلام",title_en:"Noah",summary_ar:"دعا نوح قومه زمناً طويلاً إلى توحيد الله، فواجه التكذيب ونجّى الله المؤمنين.",summary_en:"Noah called his people to worship Allah alone for a long time; Allah saved the believers.",quran_refs:"هود 25–49؛ نوح 1–28؛ المؤمنون 23–30"},
{id:"ibrahim",category:"prophets",title_ar:"إبراهيم عليه السلام",title_en:"Abraham",summary_ar:"حوار إبراهيم مع قومه، وموقفه من الأصنام، وابتلاءاته، وبناء الكعبة مع إسماعيل.",summary_en:"Abraham's dialogue with his people, rejection of idols, trials, and raising the Ka'bah with Ishmael.",quran_refs:"الأنعام 74–83؛ الأنبياء 51–73؛ البقرة 124–129"},
{id:"yusuf",category:"prophets",title_ar:"يوسف عليه السلام",title_en:"Joseph",summary_ar:"قصة متكاملة في سورة يوسف: الرؤيا والمحنة والثبات ثم التمكين واجتماع الأسرة.",summary_en:"A complete story in Surah Yusuf: the dream, trials, steadfastness, authority, and family reunion.",quran_refs:"يوسف 1–101"},
{id:"musa",category:"prophets",title_ar:"موسى عليه السلام",title_en:"Moses",summary_ar:"ولادته ورسالته إلى فرعون وخروج بني إسرائيل ومواقف من حياته مع قومه.",summary_en:"His infancy, mission to Pharaoh, the Exodus, and episodes with his people.",quran_refs:"طه 9–98؛ القصص 3–46؛ الأعراف 103–162"},
{id:"isa",category:"prophets",title_ar:"عيسى عليه السلام",title_en:"Jesus",summary_ar:"بشارة مريم وولادة عيسى المعجزة وآياته بإذن الله ورفعه.",summary_en:"The glad tidings to Mary, Jesus' miraculous birth, signs by Allah's permission, and his being raised.",quran_refs:"آل عمران 42–59؛ مريم 16–36؛ المائدة 110–120"},
{id:"ad",category:"nations",title_ar:"قوم عاد ونبيهم هود",title_en:"'Ad and Prophet Hud",summary_ar:"دعاهم هود إلى التوحيد وترك الطغيان، فكذبوا فأخذتهم الريح الشديدة.",summary_en:"Hud called 'Ad to monotheism; they rejected him and were seized by a violent wind.",quran_refs:"الأعراف 65–72؛ هود 50–60؛ الحاقة 6–8"},
{id:"thamud",category:"nations",title_ar:"ثمود ونبيهم صالح",title_en:"Thamud and Prophet Salih",summary_ar:"دعا صالح قوم ثمود وجعل الله لهم الناقة آية، فنالوا عاقبة التكذيب.",summary_en:"Salih called Thamud; the she-camel was a sign, but they rejected the warning.",quran_refs:"الأعراف 73–79؛ هود 61–68؛ الشمس 11–15"},
{id:"cave",category:"other",title_ar:"أصحاب الكهف",title_en:"People of the Cave",summary_ar:"فتية آمنوا بربهم فآواهم الله إلى الكهف، وضرب بقصتهم مثلاً في الثبات.",summary_en:"Young believers took refuge in a cave; their story is a sign of steadfast faith.",quran_refs:"الكهف 9–26"},
{id:"maryam",category:"other",title_ar:"مريم عليها السلام",title_en:"Mary",summary_ar:"نشأة مريم واصطفاؤها وبشارة الملائكة لها وما واجهته عند ولادة عيسى.",summary_en:"Mary's upbringing, being chosen, the angels' glad tidings, and her trial at Jesus' birth.",quran_refs:"آل عمران 35–47؛ مريم 16–36؛ التحريم 12"}
];
const cards=document.getElementById('cards'),search=document.getElementById('search'),category=document.getElementById('category'),detail=document.getElementById('storyDetail'),connectionStatus=document.getElementById('connectionStatus');
let language='ar',liveStories=null,db=null;
const esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
function artFor(s){const k=((s.slug||'')+' '+(s.id||'')).toLowerCase();if(k.includes('adam'))return 'garden';if(k.includes('nuh')||k.includes('noah'))return 'ark';if(k.includes('musa')||k.includes('moses'))return 'sea';if(k.includes('yusuf')||k.includes('joseph'))return 'well';if(k.includes('isa')||k.includes('jesus')||k.includes('mary'))return 'olive';if(k.includes('cave')||k.includes('kahf'))return 'cave';if(k.includes('thamud')||k.includes('hud')||k.includes('ad'))return 'mountain';return s.category==='nations'?'mountain':s.category==='other'?'cave':'desert'}
function labelCategory(c){return c==='prophets'?(language==='ar'?'الأنبياء':'Prophets'):c==='nations'?(language==='ar'?'الأمم':'Nations'):(language==='ar'?'قصص أخرى':'Other stories')}
function draw(){
 const q=search.value.trim().toLowerCase(),cat=category.value;
 const data=(liveStories&&liveStories.length?liveStories:seedStories).filter(s=>(cat==='all'||s.category===cat)&&(!q||[s.title_ar,s.title_en,s.summary_ar,s.summary_en,s.quran_refs].join(' ').toLowerCase().includes(q)));
 cards.innerHTML=data.map(s=>'<article class="card"'+(' data-story-id="'+esc(s.id)+'" tabindex="0" role="button" aria-label="'+esc(language==='ar'?s.title_ar:s.title_en)+'"')+'><div class="card-art"><img loading="lazy" src="assets/stories/'+artFor(s)+'.svg" alt="'+esc(language==='ar'?'رسم رمزي للقصة':'Symbolic story illustration')+'"></div><div class="card-copy"><small>'+esc(labelCategory(s.category).toUpperCase())+'</small><h3>'+esc(language==='ar'?s.title_ar:s.title_en)+'</h3><p>'+esc(language==='ar'?s.summary_ar:s.summary_en)+'</p><div class="refs">'+esc(s.quran_refs||'')+'</div><span class="open-hint">'+(language==='ar'?'اكتشف القصة ←':'Explore story →')+'</span></div></article>').join('')||'<p>لا توجد نتائج مطابقة.</p>';
}
function section(title,items,render,empty){
 return '<section class="detail-section"><h3>'+title+'</h3>'+(items?.length?items.map(render).join(''):'<p class="empty-detail">'+empty+'</p>')+'</section>';
}
function renderNarrative(value,className){
 if(!value)return '';
 const lines=String(value).split(/\r?\n/),out=[];let paragraph=[],list=[],listType='';
 const inline=s=>esc(s).replace(/\*\*(.*?)\*\*/g,'<strong>$1</strong>');
 const flushP=()=>{if(paragraph.length){out.push('<p>'+inline(paragraph.join(' '))+'</p>');paragraph=[]}};
 const flushL=()=>{if(list.length){const tag=listType||'ul';out.push('<'+tag+'>'+list.map(x=>'<li>'+inline(x)+'</li>').join('')+'</'+tag+'>');list=[];listType=''}};
 for(const raw of lines){const line=raw.trim();if(!line){flushP();flushL();continue}
  if(/^##\s+/.test(line)){flushP();flushL();out.push('<h3>'+inline(line.replace(/^##\s+/,''))+'</h3>')}
  else if(/^[-*]\s+/.test(line)){flushP();if(listType!=='ul'){flushL();listType='ul'}list.push(line.replace(/^[-*]\s+/,''))}
  else if(/^\d+[.)]\s+/.test(line)){flushP();if(listType!=='ol'){flushL();listType='ol'}list.push(line.replace(/^\d+[.)]\s+/,''))}
  else{flushL();paragraph.push(line)}
 }
 flushP();flushL();return '<div class="'+className+'">'+out.join('')+'</div>';
}
const quranSurahCache=new Map();
async function loadQuranSurah(surahNumber){
 if(quranSurahCache.has(surahNumber))return quranSurahCache.get(surahNumber);
 const promise=fetch('https://api.alquran.cloud/v1/surah/'+surahNumber+'/editions/quran-uthmani,en.pickthall')
  .then(r=>{if(!r.ok)throw new Error('Quran text service unavailable');return r.json()})
  .then(j=>{if(j.code!==200||!Array.isArray(j.data))throw new Error('Invalid Quran text response');return j.data});
 quranSurahCache.set(surahNumber,promise);
 try{return await promise}catch(e){quranSurahCache.delete(surahNumber);throw e}
}
async function hydrateQuranPassages(passages){
 await Promise.all((passages||[]).map(async p=>{
  if(p.arabic_text&&p.translation_en)return;
  try{
   const editions=await loadQuranSurah(p.surah_number);
   const ar=editions.find(x=>x.edition?.identifier==='quran-uthmani');
   const en=editions.find(x=>x.edition?.identifier==='en.pickthall');
   const inRange=x=>x.numberInSurah>=p.ayah_start&&x.numberInSurah<=p.ayah_end;
   if(!p.arabic_text&&ar)p.arabic_text=ar.ayahs.filter(inRange).map(x=>x.text+' ﴿'+x.numberInSurah+'﴾').join(' ');
   if(!p.translation_en&&en)p.translation_en=en.ayahs.filter(inRange).map(x=>x.text+' ('+x.numberInSurah+')').join(' ');
   p.quran_text_loaded=!!p.arabic_text;
  }catch(e){console.warn('Could not load Quran passage',p.surah_number,e)}
 }));
}
async function openStory(id){
 if(!detail)return;
 if(!db||id.length<20){
  const s=seedStories.find(x=>x.id===id);
  if(!s)return;
  detail.hidden=false;
  detail.innerHTML='<button type="button" class="detail-close" id="closeStory">'+(language==='ar'?'إغلاق ×':'Close ×')+'</button><div class="story-cover"><img src="assets/stories/'+artFor(s)+'.svg" alt="'+(language==='ar'?'رسم رمزي للقصة':'Symbolic story illustration')+'"></div><small class="detail-kicker">'+esc(labelCategory(s.category))+'</small><h2>'+esc(language==='ar'?s.title_ar:s.title_en)+'</h2><p class="detail-summary">'+esc(language==='ar'?s.summary_ar:s.summary_en)+'</p><section class="detail-section"><h3>'+(language==='ar'?'مواضع القصة في القرآن':'Quran references')+'</h3><p>'+esc(s.quran_refs)+'</p></section><section class="detail-section"><h3>'+(language==='ar'?'الأحاديث المرتبطة بالقصة':'Related hadith')+'</h3><p class="empty-detail">'+(language==='ar'?'لم تُحمّل سجلات الحديث؛ يلزم اتصال قاعدة البيانات ونشر القصة.':'Hadith records are not loaded; the database connection and published story are required.')+'</p></section><section class="detail-section"><h3>'+(language==='ar'?'نقول التفسير المرتبطة بالقصة':'Related tafsir citations')+'</h3><p class="empty-detail">'+(language==='ar'?'لم تُحمّل سجلات التفسير؛ يلزم اتصال قاعدة البيانات ونشر القصة.':'Tafsir records are not loaded; the database connection and published story are required.')+'</p></section>';
  detail.scrollIntoView({behavior:'smooth',block:'start'});
  document.getElementById('closeStory').addEventListener('click',()=>{detail.hidden=true;detail.innerHTML='';document.getElementById('stories').scrollIntoView({behavior:'smooth'})});
  return;
 }
 detail.hidden=false;detail.innerHTML='<p class="detail-loading">'+(language==='ar'?'جارٍ تحميل تفاصيل القصة...':'Loading story details...')+'</p>';
 detail.scrollIntoView({behavior:'smooth',block:'start'});
 let [tr,qr,hr,tf,mr]=await Promise.all([
  db.from('story_translations').select('language_code,title,summary,body,lessons').eq('story_id',id),
  db.from('quran_passages').select('surah_number,ayah_start,ayah_end,arabic_text,translation_en').eq('story_id',id).order('surah_number').order('ayah_start'),
  db.from('hadith_evidence').select('collection,hadith_number,book_chapter,arabic_text,english_translation,grade,grading_authority,grading_reference,notes,sources(title,author,url)').eq('story_id',id).order('collection'),
  db.from('tafsir_citations').select('scholar,work_title,volume,page,passage_reference,quotation_ar,quotation_en,summary_ar,summary_en,sources(title,author,url)').eq('story_id',id).order('work_title'),
  db.from('media_assets').select('url,alt_ar,alt_en,credit').eq('story_id',id).eq('approved',true).eq('media_type','image')
 ]);
 if(tf.error&&/summary_(ar|en)|column .* does not exist/i.test(tf.error.message||'')){
  console.warn('Tafsir summary columns are not installed yet; retrying with the base citation fields.',tf.error);
  tf=await db.from('tafsir_citations').select('scholar,work_title,volume,page,passage_reference,quotation_ar,quotation_en,sources(title,author,url)').eq('story_id',id).order('work_title');
 }
 const failure=[tr,qr,hr,tf,mr].find(x=>x.error);
 if(failure){detail.innerHTML='<p class="detail-error">'+(language==='ar'?'تعذر تحميل التفاصيل: ':'Could not load story details: ')+esc(failure.error.message)+'</p>';return}
 const translations=tr.data||[],t=translations.find(x=>x.language_code===language)||translations.find(x=>x.language_code==='ar')||translations[0]||{};
 const passages=qr.data||[],hadiths=hr.data||[],tafsirs=tf.data||[],media=(mr.data||[]).filter(x=>x.url);
 await hydrateQuranPassages(passages);
 const grade={sahih:language==='ar'?'صحيح':'Sahih',hasan:language==='ar'?'حسن':'Hasan',daif:language==='ar'?'ضعيف':'Daif',mawdu:language==='ar'?'موضوع':'Fabricated',unknown:language==='ar'?'غير محدد':'Unspecified'};
 const artStory=(liveStories||[]).find(x=>x.id===id)||{id,slug:'',category:'prophets'};
 const cover=media[0];
 const coverHtml='<div class="story-cover"><img src="'+esc(cover?cover.url:('assets/stories/'+artFor(artStory)+'.svg'))+'" alt="'+esc((language==='ar'?(cover&&cover.alt_ar):(cover&&cover.alt_en))||(language==='ar'?'رسم رمزي للقصة':'Symbolic story illustration'))+'">'+(cover&&cover.credit?'<small>'+esc(cover.credit)+'</small>':'')+'</div>';
 const related=(liveStories&&liveStories.length?liveStories:seedStories).filter(x=>x.id!==id&&x.category===artStory.category).slice(0,3);
 const relatedHtml='<section class="detail-section"><h3>'+(language==='ar'?'تابع الاستكشاف':'Keep exploring')+'</h3><div class="related-grid">'+related.map(x=>'<button class="related-card" data-related-id="'+esc(x.id)+'"><img src="assets/stories/'+artFor(x)+'.svg" alt=""><span>'+esc(language==='ar'?x.title_ar:x.title_en)+'</span></button>').join('')+'</div></section>';
 detail.innerHTML='<button type="button" class="detail-close" id="closeStory">'+(language==='ar'?'إغلاق ×':'Close ×')+'</button>'+coverHtml+'<small class="detail-kicker">'+esc(labelCategory(artStory.category))+'</small><h2>'+esc(t.title||'')+'</h2>'+(t.summary?'<p class="detail-summary">'+esc(t.summary)+'</p>':'')+(t.body?renderNarrative(t.body,'detail-body'):'')+(t.lessons?'<section class="detail-section"><h3>'+(language==='ar'?'الدروس والعبر':'Lessons')+'</h3>'+renderNarrative(t.lessons,'detail-lessons')+'</section>':'')+
 section(language==='ar'?'مواضع الآيات القرآنية':'Quran passages',passages,p=>'<details class="evidence-card passage-accordion"><summary><b>'+esc((language==='ar'?'السورة ':'Surah ')+p.surah_number+' · '+(language==='ar'?'الآيات ':'Verses ')+p.ayah_start+'–'+p.ayah_end)+'</b><span class="passage-toggle">'+(language==='ar'?'عرض نص الآيات والترجمة':'Show verses and translation')+'</span></summary>'+(language==='ar'?'<div class="passage-content"><div class="passage-ar" dir="rtl" lang="ar"><h4>النص القرآني</h4>'+(p.arabic_text?'<p>'+esc(p.arabic_text)+'</p>':'<p class="passage-missing">تعذر تحميل النص الآن. يرجى إعادة المحاولة لاحقًا.</p>')+'</div></div>':'<div class="passage-content"><div class="passage-en" dir="ltr" lang="en"><h4>English translation</h4>'+(p.translation_en?'<p>'+esc(p.translation_en)+'</p>':'<p class="passage-missing">The English translation could not be loaded. Please try again later.</p>')+'</div></div>')+'</details>',language==='ar'?'لا توجد مواضع آيات مسجلة.':'No Quran passages recorded.')+
 section(language==='ar'?'الأحاديث المرتبطة بالقصة':'Related hadith',hadiths,h=>'<article class="evidence-card"><b>'+esc(h.collection)+' · '+esc(h.hadith_number||'')+'</b><small>'+esc(grade[h.grade]||h.grade)+' · '+esc(h.grading_authority||'')+'</small>'+(h.book_chapter?'<p>'+esc(h.book_chapter)+'</p>':'')+(language==='ar'&&h.arabic_text?'<p dir="rtl" lang="ar">'+esc(h.arabic_text)+'</p>':'')+(language==='en'&&h.english_translation?'<p dir="ltr" lang="en">'+esc(h.english_translation)+'</p>':'')+(h.notes?'<p class="evidence-note">'+esc(h.notes)+'</p>':'')+(h.sources&&h.sources.url?'<a class="source-link" href="'+esc(h.sources.url)+'" target="_blank" rel="noopener">'+esc(language==='ar'?'راجع نص الحديث في المصدر':'Read the hadith in its source')+'</a>':'')+(h.grading_reference?'<small>'+esc(language==='ar'?'مرجع التخريج: ':'Grading reference: ')+esc(h.grading_reference)+'</small>':'')+'</article>',language==='ar'?'لا توجد أحاديث موثقة لهذه القصة بعد.':'No hadith records are linked to this story yet.')+
 section(language==='ar'?'نقول التفسير المرتبطة بالقصة':'Related tafsir citations',tafsirs,x=>'<article class="evidence-card"><b>'+esc(x.work_title)+' — '+esc(x.scholar)+'</b><small>'+esc([x.volume&&((language==='ar'?'المجلد ':'Vol. ')+x.volume),x.page&&((language==='ar'?'الصفحة ':'p. ')+x.page),x.passage_reference].filter(Boolean).join(' · '))+'</small>'+(language==='ar'&&x.summary_ar?'<p class="tafsir-summary">'+esc(x.summary_ar)+'</p>':'')+(language==='en'&&x.summary_en?'<p class="tafsir-summary" dir="ltr">'+esc(x.summary_en)+'</p>':'')+(language==='ar'&&x.quotation_ar?'<p>'+esc(x.quotation_ar)+'</p>':'')+(language==='en'&&x.quotation_en?'<p>'+esc(x.quotation_en)+'</p>':'')+(x.sources&&x.sources.url?'<a class="source-link" href="'+esc(x.sources.url)+'" target="_blank" rel="noopener">'+esc(language==='ar'?'افتح مصدر التفسير':'Open tafsir source')+'</a>':'')+'</article>',language==='ar'?'لا توجد نقول تفسيرية مسجلة.':'No tafsir citations recorded.')+relatedHtml;
 detail.querySelectorAll('[data-related-id]').forEach(b=>b.addEventListener('click',()=>openStory(b.dataset.relatedId)));
 document.getElementById('closeStory').addEventListener('click',()=>{detail.hidden=true;detail.innerHTML='';document.getElementById('stories').scrollIntoView({behavior:'smooth'})});
}
cards.addEventListener('click',e=>{const card=e.target.closest('[data-story-id]');if(card)openStory(card.dataset.storyId)});
cards.addEventListener('keydown',e=>{if((e.key==='Enter'||e.key===' ')&&e.target.matches('[data-story-id]')){e.preventDefault();openStory(e.target.dataset.storyId)}});
function showConnectionStatus(message,isError=true){if(!connectionStatus)return;connectionStatus.hidden=!message;connectionStatus.textContent=message||'';connectionStatus.dataset.state=isError?'error':'info'}
async function loadPublished(){
 try{
  const cfg=window.SUPABASE_CONFIG;if(!cfg||!window.supabase){showConnectionStatus(language==='ar'?'تعذر الاتصال بقاعدة البيانات؛ المعروض الآن فهرس تمهيدي، وقد لا تتوفر تفاصيل الأحاديث والتفسير.':'Database connection is unavailable; showing the starter catalogue. Hadith and tafsir details may be unavailable.');return;}
  db=window.supabase.createClient(cfg.url,cfg.anonKey);
  const {data,error}=await db.from('stories').select('id,slug,category,story_translations(language_code,title,summary),quran_passages(surah_number,ayah_start,ayah_end)').eq('status','published');
  if(error)throw error;
  if(!data||data.length===0){liveStories=null;showConnectionStatus(language==='ar'?'لم تُرجع قاعدة البيانات قصصاً منشورة. يُعرض الفهرس التمهيدي؛ تحقق من حالة النشر وسياسات القراءة.':'The database returned no published stories. Showing the starter catalogue; check publication status and read policies.');draw();return;}
  liveStories=(data||[]).map(s=>{const ar=(s.story_translations||[]).find(t=>t.language_code==='ar')||{},en=(s.story_translations||[]).find(t=>t.language_code==='en')||{};return{id:s.id,slug:s.slug,category:s.category==='prophet'?'prophets':s.category==='nation'?'nations':'other',title_ar:ar.title||s.slug,title_en:en.title||s.slug,summary_ar:ar.summary||'',summary_en:en.summary||'',quran_refs:(s.quran_passages||[]).map(p=>p.surah_number+':'+p.ayah_start+'-'+p.ayah_end).join('؛ ')}});
  showConnectionStatus('',false);draw();
 }catch(e){console.warn('Supabase public stories unavailable; showing starter catalogue.',e);liveStories=null;showConnectionStatus((language==='ar'?'تعذر تحميل القصص من قاعدة البيانات: ':'Could not load stories from the database: ')+(e.message||String(e)));draw()}
}
search.addEventListener('input',draw);category.addEventListener('change',draw);
document.querySelectorAll('[data-journey]').forEach(a=>a.addEventListener('click',()=>{category.value=a.dataset.journey;draw()}));
document.getElementById('lang').addEventListener('click',()=>{language=language==='ar'?'en':'ar';document.documentElement.lang=language;document.documentElement.dir=language==='ar'?'rtl':'ltr';document.getElementById('lang').textContent=language==='ar'?'EN':'عربي';document.querySelectorAll('[data-ar][data-en]').forEach(e=>e.textContent=e.dataset[language]);search.placeholder=search.dataset[language+'Placeholder'];[...category.options].forEach(o=>{if(o.dataset[language])o.textContent=o.dataset[language]});draw();if(!detail.hidden)detail.innerHTML='<p class="empty-detail">'+(language==='ar'?'أعد اختيار القصة لعرض التفاصيل باللغة الجديدة.':'Select the story again to view it in the new language.')+'</p>'});
draw();loadPublished();
