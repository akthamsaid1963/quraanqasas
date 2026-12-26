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
  document.querySelectorAll('.tab').forEach(b=>b.onclick=()=>{
    document.querySelectorAll('.tab').forEach(x=>x.classList.remove('active'));b.classList.add('active');
    ['stories','sources','backup'].forEach(k=>$(k+'Panel').hidden=k!==b.dataset.tab);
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