(() => {
  const cfg = window.SUPABASE_CONFIG;
  if (!cfg || !window.supabase) { alert('تعذر تحميل إعدادات Supabase.'); return; }
  const db = window.supabase.createClient(cfg.url, cfg.anonKey);
  const $ = id => document.getElementById(id);
  let rows = [];
  const labels = {draft:'مسودة',review:'قيد المراجعة',approved:'معتمد علمياً',published:'منشور'};
  const esc = v => String(v ?? '').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
  const say = (id,msg) => { $(id).textContent = msg || ''; };
  function parseRefs(value) {
    const parts = value.split(/[;،]/).map(x=>x.trim()).filter(Boolean);
    const parsed = [];
    for (const part of parts) {
      const m = part.match(/^(\d{1,3})\s*:\s*(\d+)\s*-\s*(\d+)$/);
      if (!m) return null;
      const surah_number=Number(m[1]), ayah_start=Number(m[2]), ayah_end=Number(m[3]);
      if (surah_number<1 || surah_number>114 || ayah_start<1 || ayah_end<ayah_start) return null;
      parsed.push({surah_number,ayah_start,ayah_end});
    }
    return parsed;
  }
  function showSession(session) {
    $('loginPanel').hidden = !!session;
    $('editorPanel').hidden = !session;
    $('logoutBtn').hidden = !session;
    $('authState').textContent = session ? (session.user.email || 'محرر مسجل') : 'غير مسجل الدخول';
    if (session) loadStories();
  }
  async function loadStories() {
    const {data,error} = await db.from('stories').select('id,slug,category,status,story_translations(language_code,title,summary)').order('created_at',{ascending:false});
    if (error) { say('loginMsg','تعذر تحميل القصص: '+error.message); return; }
    rows = data || [];
    if ($('evidenceStory')) refreshEvidenceStories();
    $('storyList').innerHTML = rows.map(s => {
      const ar = (s.story_translations||[]).find(t=>t.language_code==='ar') || {};
      const en = (s.story_translations||[]).find(t=>t.language_code==='en') || {};
      return '<div class="story-row"><div><b>'+esc(ar.title || s.slug)+'</b><small>'+esc(en.title || '')+' · '+esc(s.slug)+'</small></div><div><span class="status '+esc(s.status)+'">'+labels[s.status]+'</span> <button data-edit="'+s.id+'">تحرير</button></div></div>';
    }).join('') || '<p>لا توجد قصص في قاعدة البيانات بعد.</p>';
    document.querySelectorAll('[data-edit]').forEach(b=>b.onclick=()=>edit(b.dataset.edit));
  }
  async function edit(id) {
    let s = rows.find(x=>x.id===id);
    const ar = (s?.story_translations||[]).find(t=>t.language_code==='ar') || {};
    const en = (s?.story_translations||[]).find(t=>t.language_code==='en') || {};
    $('storyForm').hidden=false; $('formTitle').textContent=id?'تحرير قصة':'قصة جديدة';
    $('storyId').value=s?.id||''; $('slug').value=s?.slug||'';
    $('titleAr').value=ar.title||''; $('titleEn').value=en.title||'';
    $('cat').value=s?.category||'prophet'; $('status').value=s?.status||'draft';
    $('summaryAr').value=ar.summary||''; $('summaryEn').value=en.summary||'';
    $('refs').value=''; $('reviewNotes').value='';
    if (s) {
      const {data:p} = await db.from('quran_passages').select('surah_number,ayah_start,ayah_end').eq('story_id',s.id);
      if (p?.length) $('refs').value=p.map(x=>x.surah_number+':'+x.ayah_start+'-'+x.ayah_end).join('، ');
    }
    $('storyForm').scrollIntoView({behavior:'smooth'});
  }
  $('loginForm').addEventListener('submit',async e=>{
    e.preventDefault(); say('loginMsg','جارٍ تسجيل الدخول...');
    const {data,error}=await db.auth.signInWithPassword({email:$('loginEmail').value.trim(),password:$('loginPassword').value});
    if(error){say('loginMsg','فشل تسجيل الدخول: '+error.message);return;}
    showSession(data.session);
  });
  $('logoutBtn').onclick=async()=>{await db.auth.signOut();showSession(null)};
  $('newStory').onclick=()=>edit('');
  $('cancel').onclick=()=>$('storyForm').hidden=true;
  $('storyForm').onsubmit=async e=>{
    e.preventDefault();
    const id=$('storyId').value;
    const slug=$('slug').value.trim().toLowerCase();
    const payload={slug,category:$('cat').value,status:$('status').value,israa_excluded:true,updated_at:new Date().toISOString()};
    const refsText=$('refs').value.trim();
    const refs=refsText ? parseRefs(refsText) : [];
    if(refsText && !refs){alert('صيغة المراجع غير صحيحة. استخدم مثلاً: 12:1-101; 18:9-26');return;}
    if(payload.status==='published'&&!refs.length){alert('لا يمكن النشر قبل إدخال مراجع الآيات بصيغة رقم السورة:من-إلى.');return;}
    let result;
    if(id) result=await db.from('stories').update(payload).eq('id',id).select('id').single();
    else result=await db.from('stories').insert(payload).select('id').single();
    if(result.error){alert('تعذر حفظ القصة: '+result.error.message);return;}
    const storyId=result.data.id;
    const translations=[
      {story_id:storyId,language_code:'ar',title:$('titleAr').value.trim(),summary:$('summaryAr').value.trim()},
      {story_id:storyId,language_code:'en',title:$('titleEn').value.trim(),summary:$('summaryEn').value.trim()}
    ];
    const tr=await db.from('story_translations').upsert(translations,{onConflict:'story_id,language_code'});
    if(tr.error){alert('حُفظت القصة لكن تعذر حفظ الترجمة: '+tr.error.message);return;}
    if (refs.length) {
      const del=await db.from('quran_passages').delete().eq('story_id',storyId);
      if(del.error){alert('حُفظ النص لكن تعذر تحديث مراجع الآيات: '+del.error.message);return;}
      const passageRows=refs.map(r=>({...r,story_id:storyId}));
      const ins=await db.from('quran_passages').insert(passageRows);
      if(ins.error){alert('حُفظت القصة والترجمة لكن تعذر حفظ المراجع: '+ins.error.message);return;}
    }
    $('storyForm').hidden=true; await loadStories(); alert('تم حفظ القصة في Supabase.');
  };

  let sourceCatalog = [];
  let evidenceStoryId = '';
  const sourceKindLabels = {quran:'القرآن',hadith:'حديث',tafsir:'تفسير',history:'تاريخ',other:'أخرى'};
  const gradeLabels = {sahih:'صحيح',hasan:'حسن',daif:'ضعيف',mawdu:'موضوع',unknown:'غير محدد'};
  const classLabels = {quran:'قرآن',authentic_hadith:'حديث صحيح',scholarly_report:'نقل علمي',israiliyyat:'إسرائيليات',weak:'ضعيف',fabricated:'موضوع',unknown:'غير معلوم'};
  const decisionLabels = {include:'يُدرج',exclude:'يُستبعد',mention_with_warning:'يُذكر مع تنبيه',pending:'بانتظار المراجعة'};
  function refreshEvidenceStories() {
    const sel=$('evidenceStory'), prior=sel.value;
    sel.innerHTML='<option value="">اختر قصة</option>'+rows.map(s=>{
      const ar=(s.story_translations||[]).find(t=>t.language_code==='ar')||{};
      return '<option value="'+esc(s.id)+'">'+esc(ar.title||s.slug)+'</option>';
    }).join('');
    if(rows.some(s=>s.id===prior)) sel.value=prior;
    if(!sel.value && rows.length===1) sel.value=rows[0].id;
    if(sel.value) openEvidenceStory(sel.value);
    else {$('evidenceWorkspace').hidden=true;}
  }
  async function loadSourceCatalog() {
    const {data,error}=await db.from('sources').select('id,kind,title,author,publisher,edition,publication_year,identifier,url,notes').order('title');
    if(error){say('sourceMsg','تعذر تحميل فهرس المصادر: '+error.message);return;}
    sourceCatalog=data||[];
    ['hadithSource','tafsirSource','reportSource'].forEach(id=>{
      const sel=$(id), prior=sel.value, optional=id!=='tafsirSource';
      sel.innerHTML=(optional?'<option value="">بدون مصدر محدد</option>':'<option value="">اختر كتاب التفسير</option>')+
        sourceCatalog.map(x=>'<option value="'+esc(x.id)+'">'+esc(x.title)+' — '+esc(sourceKindLabels[x.kind]||x.kind)+'</option>').join('');
      if(sourceCatalog.some(x=>x.id===prior))sel.value=prior;
    });
    $('sourceList').innerHTML=sourceCatalog.map(x=>'<div class="evidence-item"><b>'+esc(x.title)+'</b><span>'+esc(sourceKindLabels[x.kind]||x.kind)+' · '+esc(x.author||'المؤلف غير محدد')+'</span></div>').join('')||'<p>لا توجد مصادر في الفهرس بعد.</p>';
  }
  async function openEvidenceStory(id) {
    evidenceStoryId=id||''; $('evidenceWorkspace').hidden=!id;
    if(!id)return;
    await loadSourceCatalog();
    const [h,t,r]=await Promise.all([
      db.from('hadith_evidence').select('id,collection,hadith_number,book_chapter,grade,arabic_text,grading_authority,notes').eq('story_id',id).order('collection'),
      db.from('tafsir_citations').select('id,scholar,work_title,volume,page,passage_reference,quotation_ar').eq('story_id',id).order('work_title'),
      db.from('narrative_reports').select('id,report_text,classification,decision,rationale').eq('story_id',id).order('report_text')
    ]);
    const renderError=(res)=>res.error?'<p class="error">تعذر تحميل السجلات: '+esc(res.error.message)+'</p>':'';
    $('hadithList').innerHTML=renderError(h)||(h.data||[]).map(x=>'<div class="evidence-item"><b>'+esc(x.collection)+' '+esc(x.hadith_number||'')+'</b><span>'+esc(gradeLabels[x.grade]||x.grade)+' · '+esc(x.grading_authority||'لم يحدد الحاكم')+'</span><p>'+esc(x.arabic_text||'')+'</p></div>').join('')||'<p>لا توجد أحاديث موثقة لهذه القصة.</p>';
    $('tafsirList').innerHTML=renderError(t)||(t.data||[]).map(x=>'<div class="evidence-item"><b>'+esc(x.work_title)+' — '+esc(x.scholar)+'</b><span>'+esc(x.volume?'المجلد '+x.volume:'')+' '+esc(x.page?'· الصفحة '+x.page:'')+' '+esc(x.passage_reference||'')+'</span><p>'+esc(x.quotation_ar||'')+'</p></div>').join('')||'<p>لا توجد نقول تفسيرية موثقة لهذه القصة.</p>';
    $('reportList').innerHTML=renderError(r)||(r.data||[]).map(x=>'<div class="evidence-item"><b>'+esc(x.report_text)+'</b><span>'+esc(classLabels[x.classification]||x.classification)+' · '+esc(decisionLabels[x.decision]||x.decision)+'</span><p>'+esc(x.rationale||'')+'</p></div>').join('')||'<p>لا توجد روايات مصنفة لهذه القصة.</p>';
  }
  $('evidenceStory').addEventListener('change',e=>openEvidenceStory(e.target.value));
  $('sourceForm').addEventListener('submit',async e=>{
    e.preventDefault();
    const payload={kind:$('sourceKind').value,title:$('sourceTitle').value.trim(),author:$('sourceAuthor').value.trim()||null,publisher:$('sourcePublisher').value.trim()||null,edition:$('sourceEdition').value.trim()||null,publication_year:$('sourceYear').value.trim()||null,identifier:$('sourceIdentifier').value.trim()||null,url:$('sourceUrl').value.trim()||null,notes:$('sourceNotes').value.trim()||null};
    const {error}=await db.from('sources').insert(payload);
    if(error){say('sourceMsg','تعذر إضافة المصدر: '+error.message);return;}
    e.target.reset();say('sourceMsg','تمت إضافة المصدر إلى الفهرس.');await loadSourceCatalog();
  });
  $('hadithForm').addEventListener('submit',async e=>{
    e.preventDefault();if(!evidenceStoryId){say('hadithMsg','اختر قصة أولاً.');return;}
    const payload={story_id:evidenceStoryId,source_id:$('hadithSource').value||null,collection:$('hadithCollection').value.trim(),hadith_number:$('hadithNumber').value.trim()||null,book_chapter:$('hadithChapter').value.trim()||null,grade:$('hadithGrade').value,grading_authority:$('hadithAuthority').value.trim()||null,arabic_text:$('hadithArabic').value.trim()||null,english_translation:$('hadithEnglish').value.trim()||null,grading_reference:$('hadithGradingRef').value.trim()||null,notes:$('hadithNotes').value.trim()||null};
    const {error}=await db.from('hadith_evidence').insert(payload);
    if(error){say('hadithMsg','تعذر حفظ الحديث: '+error.message);return;}
    e.target.reset();say('hadithMsg','تم حفظ توثيق الحديث.');await openEvidenceStory(evidenceStoryId);
  });
  $('tafsirForm').addEventListener('submit',async e=>{
    e.preventDefault();if(!evidenceStoryId){say('tafsirMsg','اختر قصة أولاً.');return;}
    const payload={story_id:evidenceStoryId,source_id:$('tafsirSource').value,scholar:$('tafsirScholar').value.trim(),work_title:$('tafsirWork').value.trim(),volume:$('tafsirVolume').value.trim()||null,page:$('tafsirPage').value.trim()||null,passage_reference:$('tafsirPassage').value.trim()||null,quotation_ar:$('tafsirArabic').value.trim()||null,quotation_en:$('tafsirEnglish').value.trim()||null,translator:$('tafsirTranslator').value.trim()||null};
    const {error}=await db.from('tafsir_citations').insert(payload);
    if(error){say('tafsirMsg','تعذر حفظ توثيق التفسير: '+error.message);return;}
    e.target.reset();say('tafsirMsg','تم حفظ توثيق التفسير.');await openEvidenceStory(evidenceStoryId);
  });
  $('reportForm').addEventListener('submit',async e=>{
    e.preventDefault();if(!evidenceStoryId){say('reportMsg','اختر قصة أولاً.');return;}
    const payload={story_id:evidenceStoryId,report_text:$('reportText').value.trim(),classification:$('reportClass').value,decision:$('reportDecision').value,source_id:$('reportSource').value||null,rationale:$('reportRationale').value.trim()||null};
    const {error}=await db.from('narrative_reports').insert(payload);
    if(error){say('reportMsg','تعذر حفظ تصنيف الرواية: '+error.message);return;}
    e.target.reset();say('reportMsg','تم حفظ تصنيف الرواية.');await openEvidenceStory(evidenceStoryId);
  });

  document.querySelectorAll('.tab').forEach(b=>b.onclick=()=>{
    document.querySelectorAll('.tab').forEach(x=>x.classList.remove('active'));b.classList.add('active');
    ['stories','sources','backup'].forEach(k=>$(k+'Panel').hidden=k!==b.dataset.tab);
    if(b.dataset.tab==='sources') refreshEvidenceStories();
  });
  $('export').onclick=async()=>{
    const {data,error}=await db.from('stories').select('*,story_translations(*),quran_passages(*)');
    if(error){say('backupMsg','تعذر التصدير: '+error.message);return;}
    const blob=new Blob([JSON.stringify({exported_at:new Date().toISOString(),stories:data},null,2)],{type:'application/json'});
    const a=document.createElement('a');a.href=URL.createObjectURL(blob);a.download='quraanqasas-backup.json';a.click();URL.revokeObjectURL(a.href);
  };
  db.auth.getSession().then(({data})=>showSession(data.session));
  db.auth.onAuthStateChange((_event,session)=>showSession(session));
})();