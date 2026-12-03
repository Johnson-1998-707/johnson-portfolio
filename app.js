'use strict';
const root=document.documentElement;
const themeButton=document.querySelector('#theme');
function setTheme(theme){root.dataset.theme=theme;const light=theme==='light';themeButton.setAttribute('aria-label',light?'切換為夜間模式':'切換為日間模式');document.querySelector('#theme-label').textContent=light?'夜間模式':'日間模式';document.querySelector('meta[name="theme-color"]').content=light?'#F5F7FA':'#0F172A';}
try{const saved=localStorage.getItem('portfolio-theme');if(saved==='light'||saved==='dark')setTheme(saved);}catch{}
themeButton.addEventListener('click',()=>{const next=root.dataset.theme==='dark'?'light':'dark';setTheme(next);try{localStorage.setItem('portfolio-theme',next);}catch{}});
const origin=document.querySelector('#origin');
let grades;
function showGrades(){if(!grades)return;const natural=origin.value==='natural',values=grades[origin.value],table=document.querySelector('#grade-table');table.caption.textContent=`${natural?'天然':'培育'}鑽石群組平均每克拉價格（來源價格單位）`;table.tHead.replaceChildren();const header=document.createElement('tr');['Color',...grades.clarities].forEach(text=>{const th=document.createElement('th');th.scope='col';th.textContent=text;header.append(th);});table.tHead.append(header);table.tBodies[0].replaceChildren();grades.colors.forEach((color,i)=>{const tr=document.createElement('tr');const th=document.createElement('th');th.scope='row';th.textContent=color;tr.append(th);values[i].forEach(value=>{const td=document.createElement('td');td.textContent=value==null?'—':Math.round(value).toLocaleString('en-US');if(value==null){td.classList.add('missing');td.title='來源未提供此組合的觀測值';}tr.append(td);});table.tBodies[0].append(tr);});}
origin.addEventListener('change',showGrades);
fetch('assets/diamond-summary.json').then(response=>{if(!response.ok)throw Error('Data unavailable');return response.json();}).then(data=>{grades=data;showGrades();}).catch(()=>{const caption=document.querySelector('#grade-table caption');caption.textContent='資料載入未完成，請閱讀下方完整分析 PDF。';origin.disabled=true;});
