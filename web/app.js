const posters = [
  {title:"Rezeki, Qanaah & Tawakal",speaker:"Ustadz Ammi Nur Baits",date:"11-12-2026",category:"Rezeki & Tawakal",teacher:"Ammi Nur Baits",image:"./assets/ustAmi/11-12-2026/cover-rezeki-qanaah-tawakal.png",slides:["./assets/ustAmi/11-12-2026/slide-01-tawakal.png","./assets/ustAmi/11-12-2026/slide-02-qanaah.png","./assets/ustAmi/11-12-2026/slide-03-hakikat-rezeki.png","./assets/ustAmi/11-12-2026/slide-04-dunia-akhirat.png","./assets/ustAmi/11-12-2026/slide-05-manfaat.png","./assets/ustAmi/11-12-2026/slide-akhir-syukur-sabar.png"],accent:"#a36b50"},
  {title:"Yaumul Hisab",speaker:"Ustadz Firanda Andirja",date:"29-10-2026",category:"Akidah & Akhirat",teacher:"Firanda Andirja",image:"./assets/ustFiranda/29-10-2026/cover-yaumul-hisab.png",slides:["./assets/ustFiranda/29-10-2026/slide-01-iman.png","./assets/ustFiranda/29-10-2026/slide-02-catatan-amal.png","./assets/ustFiranda/29-10-2026/slide-03-keadilan.png","./assets/ustFiranda/29-10-2026/slide-04-yang-ditanya.png","./assets/ustFiranda/29-10-2026/slide-05-muhasabah.png","./assets/ustFiranda/29-10-2026/slide-akhir-yaumul-hisab.png"],accent:"#55767d"},
  {title:"Macam-Macam Dosa dan Maksiat",speaker:"Ustadz Firanda Andirja",date:"18-06-2026",category:"Tazkiyatun Nufus",teacher:"Firanda Andirja",image:"./assets/ustFiranda/18-06-2026/cover-kenali-dosa-bertaubat.png",slides:["./assets/ustFiranda/18-06-2026/slide-01-mengenali-maksiat.png","./assets/ustFiranda/18-06-2026/slide-02-besar-dan-kecil.png","./assets/ustFiranda/18-06-2026/slide-03-syarat-taubat.png","./assets/ustFiranda/18-06-2026/slide-04-bidah-dan-sifat-maksiat.png","./assets/ustFiranda/18-06-2026/slide-05-hak-sesama-dan-adab.png","./assets/ustFiranda/18-06-2026/slide-akhir-langkah-taubat.png"],accent:"#88723d"},
  {title:"Saat Hidup Sedang Tidak Baik-Baik Saja",speaker:"Ustadz Firanda Andirja",date:"21-11-2026",category:"Sabar & Musibah",teacher:"Firanda Andirja",image:"./assets/ustFiranda/21-11-2026/cover-saat-hidup-tidak-baik.png",slides:["./assets/ustFiranda/21-11-2026/slide-01-dunia-ujian.png","./assets/ustFiranda/21-11-2026/slide-02-teladan-nabi.png","./assets/ustFiranda/21-11-2026/slide-03-sabar-doa.png","./assets/ustFiranda/21-11-2026/slide-04-takwa.png","./assets/ustFiranda/21-11-2026/slide-05-husnuzan.png","./assets/ustFiranda/21-11-2026/slide-akhir-langkah.png"],accent:"#a65f4b"},
  {title:"Akidah dan Syubhat",speaker:"Ustadz Firanda Andirja",date:"18-09-2026",category:"Akidah & Tauhid",teacher:"Firanda Andirja",image:"./assets/ustFiranda/18-09-2026/cover-menjaga-akidah-menjawab-syubhat.png",slides:["./assets/ustFiranda/18-09-2026/slide-01-akidah-berlandaskan-dalil.png","./assets/ustFiranda/18-09-2026/slide-02-batas-akal-dan-gaib.png","./assets/ustFiranda/18-09-2026/slide-03-muhkam-mutasyabih.png","./assets/ustFiranda/18-09-2026/slide-04-doa-langsung-kepada-allah.png","./assets/ustFiranda/18-09-2026/slide-05-akhlak-dan-tauhid.png","./assets/ustFiranda/18-09-2026/slide-akhir-jaga-akidah.png"],accent:"#687c69"},
  {title:"Keseharian Bernilai Ibadah",speaker:"Ustadz Dr. Firanda Andirja, M.A.",date:"26-12-2026",category:"Niat & Ibadah Harian",teacher:"Firanda Andirja",image:"./assets/ustFiranda/26-12-2026/cover-keseharian-bernilai-ibadah.png",slides:["./assets/ustFiranda/26-12-2026/slide-01-niat-dan-amal.png","./assets/ustFiranda/26-12-2026/slide-02-kerja-amanah.png","./assets/ustFiranda/26-12-2026/slide-03-makan-dan-istirahat.png","./assets/ustFiranda/26-12-2026/slide-04-keluarga-dan-kasih-sayang.png","./assets/ustFiranda/26-12-2026/slide-05-aktivitas-dan-batasan.png","./assets/ustFiranda/26-12-2026/slide-akhir-langkah-niat.png"],accent:"#8f714d"},
  {title:"Indahnya Menjalin Hubungan dengan Allah",speaker:"Ustadz Khalid Basalamah",date:"15-10-2026",category:"Tauhid & Doa",teacher:"Khalid Basalamah",image:"./assets/ustKhalid/15-10-2026/cover-hubungan-dengan-allah.png",slides:["./assets/ustKhalid/15-10-2026/slide-01-mengenal-allah.png","./assets/ustKhalid/15-10-2026/slide-02-tanda-pencipta.png","./assets/ustKhalid/15-10-2026/slide-03-ibrahim-namrud.png","./assets/ustKhalid/15-10-2026/slide-04-bersandar.png","./assets/ustKhalid/15-10-2026/slide-05-syukur.png","./assets/ustKhalid/15-10-2026/slide-akhir-hubungan-dengan-allah.png"],accent:"#827047"},
  {title:"Mengenal Allah Lewat Nikmat dan Doa",speaker:"Ustadz Khalid Basalamah",date:"12-11-2026",category:"Tauhid & Doa",teacher:"Khalid Basalamah",image:"./assets/ustKhalid/12-11-2026/cover-mengenal-allah-lewat-nikmat.png",slides:["./assets/ustKhalid/12-11-2026/slide-01-untuk-beribadah.png","./assets/ustKhalid/12-11-2026/slide-02-doa-dan-sebab.png","./assets/ustKhalid/12-11-2026/slide-03-waktu-jawaban-doa.png","./assets/ustKhalid/12-11-2026/slide-04-nikmat-dalam-tubuh.png","./assets/ustKhalid/12-11-2026/slide-05-memandang-ciptaan.png","./assets/ustKhalid/12-11-2026/slide-akhir-doa-dan-tawakal.png"],accent:"#526f58"},
  {title:"Serial Nabi: Ibrahim",speaker:"Ustadz Khalid Basalamah",date:"Serial Nabi",category:"Kisah Nabi",teacher:"Khalid Basalamah",image:"./assets/ustKhalid/serialNabi/Nabi Muhammad/cover-nabi-ibrahim.png",slides:["./assets/ustKhalid/serialNabi/Nabi Muhammad/slide-01-dakwah-tauhid.png","./assets/ustKhalid/serialNabi/Nabi Muhammad/slide-02-berhala-dan-api.png","./assets/ustKhalid/serialNabi/Nabi Muhammad/slide-03-ibrahim-namrud.png","./assets/ustKhalid/serialNabi/Nabi Muhammad/slide-04-hijrah-zamzam.png","./assets/ustKhalid/serialNabi/Nabi Muhammad/slide-05-kaabah-dan-haji.png","./assets/ustKhalid/serialNabi/Nabi Muhammad/slide-akhir-nabi-ibrahim.png"],accent:"#a16a50"},
  {title:"Episode 63 · Diam, Sabar & Luka Batin",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"Unspoken · Ep. 63",category:"Unspoken",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/unspoken/eps-63/cover-unspoken-ep63.png",slides:["./assets/ustNuzul/unspoken/eps-63/slide-01-diam-dan-memendam.png","./assets/ustNuzul/unspoken/eps-63/slide-02-mengadu-kepada-allah.png","./assets/ustNuzul/unspoken/eps-63/slide-03-mencari-orang-amanah.png","./assets/ustNuzul/unspoken/eps-63/slide-04-menimbang-speak-up.png","./assets/ustNuzul/unspoken/eps-63/slide-05-kasus-dan-konteks.png","./assets/ustNuzul/unspoken/eps-63/slide-akhir-unspoken-ep63.png"],accent:"#577c7b"},
  {title:"Episode 70 · Iri terhadap Keberhasilan Sahabat",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"Unspoken · Ep. 70",category:"Unspoken",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/unspoken/eps-70/cover-unspoken-ep70.png",slides:["./assets/ustNuzul/unspoken/eps-70/slide-01-perasaan-dan-respons.png","./assets/ustNuzul/unspoken/eps-70/slide-02-ghibthah-dan-hasad.png","./assets/ustNuzul/unspoken/eps-70/slide-03-membandingkan-diri.png","./assets/ustNuzul/unspoken/eps-70/slide-04-fokus-kepada-allah.png","./assets/ustNuzul/unspoken/eps-70/slide-05-jaga-persahabatan.png","./assets/ustNuzul/unspoken/eps-70/slide-akhir-unspoken-ep70.png"],accent:"#927550"},
  {title:"Berbuat Baik agar Dicintai Allah",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"10-02-2025",category:"Kajian Wanita · Al-Wabilush Shayyib",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/10-02-2025/cover-kebaikan-yang-mendekatkan.png",slides:["./assets/ustNuzul/youtubeofficial/10-02-2025/slide-01-niat-karena-allah.png","./assets/ustNuzul/youtubeofficial/10-02-2025/slide-02-keteguhan-al-abrar.png","./assets/ustNuzul/youtubeofficial/10-02-2025/slide-03-berlomba-dalam-kebaikan.png","./assets/ustNuzul/youtubeofficial/10-02-2025/slide-04-membalas-kebaikan.png","./assets/ustNuzul/youtubeofficial/10-02-2025/slide-05-rumah-tangga-dan-islah.png","./assets/ustNuzul/youtubeofficial/10-02-2025/slide-akhir-kebaikan-demi-allah.png"],accent:"#90634e"},
  {title:"Seburuk-Buruk Wanita",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"31-08-2020",category:"Kajian Wanita",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/31-08-2020/cover-kajian-wanita-seburuk-buruk-wanita.png",slides:["./assets/ustNuzul/youtubeofficial/31-08-2020/slide-01-muhasabah.png","./assets/ustNuzul/youtubeofficial/31-08-2020/slide-02-takwa.png","./assets/ustNuzul/youtubeofficial/31-08-2020/slide-03-tabarruj.png","./assets/ustNuzul/youtubeofficial/31-08-2020/slide-04-rendah-hati.png","./assets/ustNuzul/youtubeofficial/31-08-2020/slide-05-taubat.png","./assets/ustNuzul/youtubeofficial/31-08-2020/slide-akhir-kajian-wanita.png"],accent:"#73575a"},
  {title:"Memaknai Ujian dan Musibah",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"12-12-2026",category:"Sabar & Musibah",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/cover-kajian-ujian.png",slides:["./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/slide-01-makna.png","./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/slide-02-istirja.png","./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/slide-03-bahagia.png","./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/slide-04-teladan.png","./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/slide-05-ruju-ilallah.png","./assets/ustNuzul/youtubeofficial/12-12-2026 (Done)/slide-akhir-kajian-ujian.png"],accent:"#8b784c"},
  {title:"Zikir dan Keindahan Batin",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"14-12-2026",category:"Kajian Wanita · Al-Wabilush Shayyib",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/cover-zikir-kajian-wanita.png",slides:["./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/slide-01-zikir-ibadah.png","./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/slide-02-nadrah.png","./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/slide-03-ketenangan.png","./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/slide-04-teladan.png","./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/slide-05-batin-lahir.png","./assets/ustNuzul/youtubeofficial/14-12-2026 (Done)/slide-akhir-zikir.png"],accent:"#507369"},
  {title:"Cinta kepada Allah & Zikir Pagi",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"15-12-2026",category:"Riyadhus Shaalihiin",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/15-12-2026/cover-cinta-kepada-allah.png",slides:["./assets/ustNuzul/youtubeofficial/15-12-2026/slide-01-dzikir-pagi.png","./assets/ustNuzul/youtubeofficial/15-12-2026/slide-02-tauhid-dan-surga.png","./assets/ustNuzul/youtubeofficial/15-12-2026/slide-03-cinta-orang-beriman.png","./assets/ustNuzul/youtubeofficial/15-12-2026/slide-04-empat-bentuk-cinta.png","./assets/ustNuzul/youtubeofficial/15-12-2026/slide-05-cinta-keluarga.png","./assets/ustNuzul/youtubeofficial/15-12-2026/slide-akhir-cinta-kepada-allah.png"],accent:"#8b704d"},
  {title:"Sabar, Musibah & Selawat",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"19-12-2026",category:"Kajian Kitab",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/19-12-2026/cover-kajian-sabar-musibah.png",slides:["./assets/ustNuzul/youtubeofficial/19-12-2026/slide-01-kabar-gembira.png","./assets/ustNuzul/youtubeofficial/19-12-2026/slide-02-istirja-dan-muhasabah.png","./assets/ustNuzul/youtubeofficial/19-12-2026/slide-03-selawat-dan-rahmat.png","./assets/ustNuzul/youtubeofficial/19-12-2026/slide-04-melatih-sabar.png","./assets/ustNuzul/youtubeofficial/19-12-2026/slide-05-iman-ilmu-dan-tanya-jawab.png","./assets/ustNuzul/youtubeofficial/19-12-2026/slide-akhir-kajian-sabar-musibah.png"],accent:"#69794b"},
  {title:"Zikir Menumbuhkan Mahabbah",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"21-12-2026",category:"Kajian Kitab",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/21-12-2026/cover-kajian-mahabbah-zikir.png",slides:["./assets/ustNuzul/youtubeofficial/21-12-2026/slide-01-zikir-dan-cinta.png","./assets/ustNuzul/youtubeofficial/21-12-2026/slide-02-mengenal-allah.png","./assets/ustNuzul/youtubeofficial/21-12-2026/slide-03-roh-ibadah.png","./assets/ustNuzul/youtubeofficial/21-12-2026/slide-04-kembali-berzikir.png","./assets/ustNuzul/youtubeofficial/21-12-2026/slide-05-menghadapi-futur.png","./assets/ustNuzul/youtubeofficial/21-12-2026/slide-akhir-kajian-mahabbah-zikir.png"],accent:"#795d86"},
  {title:"Hakikat Sabar",speaker:"Ustadz Muhammad Nuzul Dzikri",date:"25-10-2026",category:"Kajian Kitab · Uddatus Sabirin",teacher:"Muhammad Nuzul Dzikri",image:"./assets/ustNuzul/youtubeofficial/25-10-2026/cover-kajian-hakikat-sabar.png",slides:["./assets/ustNuzul/youtubeofficial/25-10-2026/slide-01-dua-kekuatan-jiwa.png","./assets/ustNuzul/youtubeofficial/25-10-2026/slide-02-hakikat-sabar.png","./assets/ustNuzul/youtubeofficial/25-10-2026/slide-03-kapasitas-sabar.png","./assets/ustNuzul/youtubeofficial/25-10-2026/slide-04-jangan-mudah-menghakimi.png","./assets/ustNuzul/youtubeofficial/25-10-2026/slide-05-pintu-amal.png","./assets/ustNuzul/youtubeofficial/25-10-2026/slide-akhir-kajian-hakikat-sabar.png"],accent:"#4e7774"},
  {title:"Berbaik Sangka kepada Allah",speaker:"Ustadz Syafiq Riza Basalamah",date:"26-11-2026",category:"Takdir & Husnuzan",teacher:"Syafiq Riza Basalamah",image:"./assets/ustSyafiq/26-11-2026/cover-takdir-membuat-menangis.png",slides:["./assets/ustSyafiq/26-11-2026/slide-01-dunia-ujian.png","./assets/ustSyafiq/26-11-2026/slide-02-musa-khadir.png","./assets/ustSyafiq/26-11-2026/slide-03-nabi-yusuf.png","./assets/ustSyafiq/26-11-2026/slide-04-syukur-duka.png","./assets/ustSyafiq/26-11-2026/slide-05-hadapi-cemas.png","./assets/ustSyafiq/26-11-2026/slide-akhir-ikhtiar.png"],accent:"#927449"}
];
const $=s=>document.querySelector(s);
const grid=$('#poster-grid'),filters=$('#filters'),search=$('#search'),dialog=$('#poster-dialog'),deck=$('#deck');
const reduceMotion=matchMedia('(prefers-reduced-motion: reduce)').matches;
let activeTeacher='Semua',current=null,slides=[],slide=0;

/* ---------- tumpukan kartu ---------- */
const stack=posters.map(p=>{
  const el=document.createElement('div');
  el.className='deck-card';el.poster=p;
  el.innerHTML=`<img alt="Cover ${p.title}" draggable="false">`;
  deck.prepend(el);
  return el;
});
let busy=false,drag=null;

function arrange(){
  stack.forEach((el,i)=>{
    el.style.setProperty('--i',Math.min(i,5));
    el.style.zIndex=stack.length-i;
    el.classList.toggle('hidden',i>5);
    const img=el.firstChild;
    if(i<8&&!img.src)img.src=el.poster.image;
  });
  const p=stack[0].poster;
  $('#deck-caption b').textContent=p.title;
  $('#deck-caption span').textContent=p.speaker;
}

function throwTop(dir=1){
  if(busy)return;busy=true;
  const el=stack[0];
  el.style.transform=`translate(${dir*115}%,-4%) rotate(${dir*14}deg)`;
  setTimeout(()=>{el.style.transform='';stack.push(stack.shift());arrange();busy=false},reduceMotion?0:260);
}

deck.addEventListener('pointerdown',e=>{
  if(busy)return;
  drag={x:e.clientX,dx:0};deck.setPointerCapture(e.pointerId);deck.classList.add('dragging');
});
deck.addEventListener('pointermove',e=>{
  if(drag){
    drag.dx=e.clientX-drag.x;
    stack[0].style.transform=`translateX(${drag.dx}px) rotate(${drag.dx/18}deg)`;
  }else if(!reduceMotion&&e.pointerType==='mouse'){
    const r=deck.getBoundingClientRect();
    deck.style.setProperty('--ry',`${((e.clientX-r.left)/r.width-.5)*14}deg`);
    deck.style.setProperty('--rx',`${(.5-(e.clientY-r.top)/r.height)*10}deg`);
  }
});
function endDrag(e){
  if(!drag)return;
  const {dx}=drag;drag=null;deck.classList.remove('dragging');
  if(e.type==='pointercancel'){stack[0].style.transform='';return}
  if(Math.abs(dx)>70)throwTop(Math.sign(dx));
  else{stack[0].style.transform='';if(Math.abs(dx)<6)openPoster(stack[0].poster)}
}
deck.addEventListener('pointerup',endDrag);
deck.addEventListener('pointercancel',endDrag);
deck.addEventListener('pointerleave',()=>{deck.style.setProperty('--rx','0deg');deck.style.setProperty('--ry','0deg')});
$('#deck-next').addEventListener('click',()=>throwTop(1));
$('#deck-open').addEventListener('click',()=>openPoster(stack[0].poster));

/* ---------- koleksi ---------- */
['Semua',...new Set(posters.map(p=>p.teacher))].forEach(name=>{
  const b=document.createElement('button');
  const n=name==='Semua'?posters.length:posters.filter(p=>p.teacher===name).length;
  b.type='button';b.innerHTML=`${name} <small>${n}</small>`;
  b.setAttribute('aria-pressed',name==='Semua');
  b.addEventListener('click',()=>{activeTeacher=name;[...filters.children].forEach(x=>x.setAttribute('aria-pressed',x===b));render()});
  filters.appendChild(b);
});

// muat dua slide pertama sebelum kartunya disorot, supaya kipasnya tidak kosong
const peekLoader=new IntersectionObserver(entries=>entries.forEach(({isIntersecting,target})=>{
  if(!isIntersecting)return;
  target.querySelectorAll('.peek img').forEach((img,i)=>{const src=target.poster.slides?.[i];if(src)img.src=src});
  peekLoader.unobserve(target);
}),{rootMargin:'200px'});

function makeCard(p){
  const card=document.createElement('button');
  card.type='button';card.className='card';card.style.setProperty('--accent',p.accent);
  card.innerHTML=`<span class="pile"><span class="peek left"><img alt=""></span><span class="peek right"><img alt=""></span><span class="face"><img src="${p.image}" alt="" loading="lazy"></span></span><span class="title">${p.title}</span><span class="speaker">${p.speaker}</span><span class="meta">${p.date} · ${p.category}</span>`;
  card.poster=p;peekLoader.observe(card);
  const pile=card.querySelector('.pile');
  if(!reduceMotion){
    card.addEventListener('pointermove',e=>{
      if(e.pointerType!=='mouse')return;
      const r=card.getBoundingClientRect();
      pile.style.setProperty('--ry',`${((e.clientX-r.left)/r.width-.5)*12}deg`);
      pile.style.setProperty('--rx',`${(.5-(e.clientY-r.top)/r.height)*9}deg`);
    });
    card.addEventListener('pointerleave',()=>{pile.style.setProperty('--rx','0deg');pile.style.setProperty('--ry','0deg')});
  }
  card.addEventListener('click',()=>openPoster(p));
  return card;
}

function render(){
  const q=search.value.trim().toLocaleLowerCase('id');
  const list=posters.filter(p=>(activeTeacher==='Semua'||p.teacher===activeTeacher)&&`${p.title} ${p.speaker} ${p.category} ${p.date}`.toLocaleLowerCase('id').includes(q));
  grid.replaceChildren(...list.map(makeCard));
  $('#result-count').textContent=`${list.length} dari ${posters.length} poster`;
  $('#empty-state').hidden=list.length!==0;
  $('#hero-count').textContent=posters.length;
}

/* ---------- pembaca slide ---------- */
function openPoster(p){
  current=p;slides=[p.image,...(p.slides||[])];
  $('#dialog-title').textContent=p.title;$('#dialog-speaker').textContent=p.speaker;
  $('#dialog-date').textContent=p.date;$('#dialog-category').textContent=p.category;
  $('#thumbs').replaceChildren(...slides.map((src,i)=>{
    const b=document.createElement('button');b.type='button';b.setAttribute('aria-label',i?`Slide ${i}`:'Cover');
    b.innerHTML=`<img src="${src}" alt="">`;
    b.addEventListener('click',()=>showSlide(i));
    return b;
  }));
  if(!dialog.open)dialog.showModal();
  showSlide(0);
}
function showSlide(i){
  if(i<0||i>=slides.length)return;
  slide=i;
  const img=$('#dialog-image');
  img.src=slides[i];img.alt=`${current.title}, ${i?`slide ${i}`:'cover'}`;
  $('#open-image').href=slides[i];
  const label=i===0?'cover':i===slides.length-1?'penutup':`slide-${String(i).padStart(2,'0')}`;
  const slug=current.title.normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'');
  const download=$('#download-image');
  download.href=slides[i];download.download=`${slug}-${label}.png`;
  $('#dialog-position').textContent=`${i?`Slide ${i}`:'Cover'} (${i+1} dari ${slides.length})`;
  $('#dialog-prev').disabled=i===0;$('#dialog-next').disabled=i===slides.length-1;
  [...$('#thumbs').children].forEach((b,k)=>b.setAttribute('aria-current',k===i));
  $('#thumbs').children[i].scrollIntoView({block:'nearest',inline:'nearest'});
}
$('#dialog-close').addEventListener('click',()=>dialog.close());
$('#dialog-prev').addEventListener('click',()=>showSlide(slide-1));
$('#dialog-next').addEventListener('click',()=>showSlide(slide+1));
dialog.addEventListener('click',e=>{if(e.target===dialog)dialog.close()});
let swipe=null;
$('#reader-stage').addEventListener('pointerdown',e=>{if(e.target.tagName==='IMG')swipe=e.clientX});
$('#reader-stage').addEventListener('pointerup',e=>{if(swipe!==null&&Math.abs(e.clientX-swipe)>50)showSlide(slide+(e.clientX<swipe?1:-1));swipe=null});
document.addEventListener('keydown',e=>{
  if((e.metaKey||e.ctrlKey)&&e.key.toLowerCase()==='k'){e.preventDefault();if(!dialog.open)search.focus()}
  if(dialog.open&&e.key==='ArrowRight')showSlide(slide+1);
  if(dialog.open&&e.key==='ArrowLeft')showSlide(slide-1);
});
search.addEventListener('input',render);
render();arrange();

/* ---------- animasi pembuka ---------- */
// semua cover terbang dari jauh, berjajar, mengumpul, lalu mendarat di tumpukan
async function playIntro(){
  const intro=$('#intro'),root=document.documentElement,count=$('#intro-count');
  if(reduceMotion||scrollY>80){intro.remove();return}
  root.classList.add('playing');
  let done=false,timer;
  const finish=()=>{
    if(done)return;done=true;clearInterval(timer);
    root.classList.remove('playing');root.classList.add('ready');intro.remove();
  };
  intro.addEventListener('click',finish);

  const W=deck.offsetWidth,H=deck.offsetHeight,n=posters.length;
  const cards=posters.map((p,i)=>{
    const img=new Image();img.src=p.image;img.alt='';
    Object.assign(img.style,{width:`${W}px`,height:`${H}px`,margin:`${-H/2}px 0 0 ${-W/2}px`,zIndex:n-i});
    intro.appendChild(img);return img;
  });
  // tunggu gambar siap, paling lama 1,2 detik
  await Promise.race([Promise.allSettled(cards.map(c=>c.decode())),new Promise(r=>setTimeout(r,1200))]);
  if(done)return;

  const T=3400,cols=innerWidth>700?7:4,rows=Math.ceil(n/cols);
  const s=Math.min(innerWidth*.92/(cols*W*1.1),innerHeight*.8/(rows*H*1.1),1);
  const box=deck.getBoundingClientRect();
  const dx=box.left+box.width/2-innerWidth/2,dy=box.top+box.height/2-innerHeight/2;
  const at=(x,y,z,ry,rz,sc)=>`translate3d(${x}px,${y}px,${z}px) rotateY(${ry}deg) rotate(${rz}deg) scale(${sc})`;
  const smooth='cubic-bezier(.22,1,.36,1)',swing='cubic-bezier(.7,0,.2,1)';

  cards.forEach((el,i)=>{
    const row=Math.floor(i/cols),inRow=Math.min(cols,n-row*cols);
    const x=(i%cols-(inRow-1)/2)*W*s*1.1,y=(row-(rows-1)/2)*H*s*1.1,side=Math.sign(x)||1;
    const k=Math.min(i,5),end=i>5?0:1,start=(n-1-i)*38;
    const from=at(x*2.4,y*2.4,-2600,side*75,side*12,s),wall=at(x,y,0,0,0,s);
    el.animate([
      {offset:0,opacity:0,transform:from},
      {offset:start/T,opacity:0,transform:from,easing:smooth},
      {offset:(start+800)/T,opacity:1,transform:wall},
      {offset:1750/T,opacity:1,transform:wall,easing:swing},
      {offset:2450/T,opacity:end,transform:at(k*9,k*7,(5-k)*6,0,k*1.6,1),easing:'linear'},
      {offset:2650/T,opacity:end,transform:at(k*9,k*7,0,0,k*1.6,1),easing:swing},
      {offset:1,opacity:end,transform:at(dx+k*9,dy+k*7,0,0,k*1.6,1)}
    ],{duration:T,fill:'both'});
  });

  const began=performance.now();
  timer=setInterval(()=>{
    const t=performance.now()-began;
    count.textContent=`${Math.min(n,Math.floor(t/38)+1)} dari ${n} poster`;
    if(t>2650){root.classList.add('ready');clearInterval(timer)}
  },30);
  const fade={duration:600,delay:2650,fill:'forwards'};
  $('#intro .intro-bg').animate({opacity:[1,0]},fade);
  count.animate({opacity:[1,0]},{duration:300,delay:2100,fill:'forwards'});
  setTimeout(finish,T+30);
}
playIntro();

