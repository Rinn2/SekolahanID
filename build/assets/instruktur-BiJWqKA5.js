document.addEventListener("DOMContentLoaded",function(){const t=document.getElementById("refresh-schedules");t&&t.addEventListener("click",function(){location.reload()});const e=document.querySelectorAll(".tab-button"),n=document.querySelectorAll(".tab-content");e.forEach(l=>{l.addEventListener("click",function(){const r=this.dataset.tab;e.forEach(p=>p.classList.remove("active","border-blue-500","text-blue-600")),this.classList.add("active","border-blue-500","text-blue-600"),n.forEach(p=>{p.style.display="none",p.classList.remove("active")});const d=document.getElementById(r+"-tab");d&&(d.style.display="block",d.classList.add("active"))})}),document.querySelectorAll(".view-schedule-btn").forEach(l=>{l.addEventListener("click",function(){const r=this.getAttribute("data-id");H(r)})}),document.querySelectorAll(".edit-schedule-btn").forEach(l=>{l.addEventListener("click",function(){const r=this.getAttribute("data-id");P(r)})}),document.querySelectorAll(".export-students-btn").forEach(l=>{l.addEventListener("click",function(){const r=this.getAttribute("data-id");exportStudents(r)})});const i=document.getElementById("filter-schedule");i&&i.addEventListener("change",function(){const l=this.value;document.querySelectorAll(".enrollment-row").forEach(d=>{l===""||d.getAttribute("data-schedule-id")===l?d.style.display="":d.style.display="none"})}),document.querySelectorAll(".edit-enrollment-btn").forEach(l=>{l.addEventListener("click",function(){const r=this.getAttribute("data-id");j(r)})}),document.querySelectorAll(".view-progress-btn").forEach(l=>{l.addEventListener("click",function(){const r=this.getAttribute("data-id");F(r)})});const m=document.getElementById("grade-form");m&&m.addEventListener("submit",function(l){l.preventDefault();const r=new FormData(this),d=this.querySelector('button[type="submit"]'),p=d.innerHTML;d.innerHTML='<i data-lucide="loader" class="h-4 w-4 inline mr-2 animate-spin"></i>Menyimpan...',d.disabled=!0,fetch(this.action,{method:"POST",body:r,headers:{"X-CSRF-TOKEN":document.querySelector('meta[name="csrf-token"]').getAttribute("content"),Accept:"application/json"}}).then(u=>u.json()).then(u=>{if(u.success){f(u.message,"success"),m.reset();const h=document.getElementById("enrollment-select");h.value&&v(h.value),u.data.status_updated&&(D(r.get("enrollment_id"),u.data.enrollment_status),u.data.final_grade&&q(u.data.final_grade,u.data.enrollment_status))}else f("Error: "+u.message,"error")}).catch(u=>{console.error("Error:",u),f("Terjadi kesalahan saat menyimpan nilai.","error")}).finally(()=>{d.innerHTML=p,d.disabled=!1,typeof lucide<"u"&&lucide.createIcons()})});const b=document.getElementById("enrollment-select");b&&b.addEventListener("change",function(){const l=this.value;l?(v(l),B(l)):w()}),A(),N()});function v(t){const e=document.getElementById("grades-list"),n=document.getElementById("student-name-for-grades"),a=document.getElementById("enrollment-select");if(!t){w();return}const o=a.options[a.selectedIndex].text;n.textContent="untuk "+o,e.innerHTML='<p class="text-sm text-gray-500">Memuat nilai...</p>',fetch(`/instruktur/enrollments/${t}/grades`).then(s=>s.json()).then(s=>{s.success?$(s.data,s.progress,s.enrollment):e.innerHTML=`<p class="text-sm text-red-500">Gagal memuat nilai: ${s.message}</p>`}).catch(s=>{console.error("Error:",s),e.innerHTML='<p class="text-sm text-red-500">Terjadi kesalahan saat mengambil data nilai.</p>'})}function $(t,e,n){const a=document.getElementById("grades-list");if(t.length===0){a.innerHTML='<p class="text-sm text-gray-500">Belum ada nilai yang diinput untuk siswa ini.</p>';return}let o=`
        <div class="mb-4 p-4 bg-gray-50 rounded-lg">
            <div class="grid grid-cols-2 gap-4 text-sm">
                <div>
                    <span class="font-medium text-gray-700">Progress:</span>
                    <span class="text-gray-900">${e.completed_meetings}/${e.total_meetings} pertemuan (${e.progress_percentage}%)</span>
                </div>
                <div>
                    <span class="font-medium text-gray-700">Rata-rata Nilai:</span>
                    <span class="text-gray-900">${e.average_grade}</span>
                </div>`;if(e.final_grade!==null){const s=n.status==="lulus"?"text-green-600":"text-red-600",i=n.status==="lulus"?"LULUS":"TIDAK LULUS";o+=`
                <div>
                    <span class="font-medium text-gray-700">Nilai Akhir:</span>
                    <span class="font-bold ${s}">${e.final_grade}</span>
                </div>
                <div>
                    <span class="font-medium text-gray-700">Status:</span>
                    <span class="font-bold ${s}">${i}</span>
                </div>`}o+=`
            </div>
        </div>
        <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
                <tr>
                    <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Pertemuan</th>
                    <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Nilai</th>
                    <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Grade</th>
                    <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Catatan</th>
                </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">`,t.forEach(s=>{const i=s.grade>=75?"text-green-600":"text-red-600",c=C(s.grade);o+=`
            <tr>
                <td class="px-4 py-2 whitespace-nowrap text-sm text-center">${s.meeting_number}</td>
                <td class="px-4 py-2 whitespace-nowrap text-sm text-center ${i} font-medium">${s.grade}</td>
                <td class="px-4 py-2 whitespace-nowrap text-sm text-center font-medium">${c}</td>
                <td class="px-4 py-2 whitespace-nowrap text-sm text-center">${s.notes||"-"}</td>
            </tr>`}),o+="</tbody></table>",a.innerHTML=o}function C(t){return t>=90?"A":t>=80?"B":t>=75?"C":t>=60?"D":"E"}function B(t){fetch(`/instruktur/enrollments/${t}/progress`).then(e=>e.json()).then(e=>{e.success&&I(e.data)}).catch(e=>{console.error("Error loading progress:",e)})}function I(t){console.log("Progress updated:",t)}function w(){const t=document.getElementById("grades-list"),e=document.getElementById("student-name-for-grades");t.innerHTML='<p class="text-sm text-gray-500">Pilih siswa untuk melihat nilai yang sudah ada.</p>',e.textContent=""}function D(t,e){document.querySelectorAll(".enrollment-row").forEach(a=>{if(a.querySelector(`[data-id="${t}"]`)){const s=a.querySelector("td:nth-child(4) span");s&&(s.textContent=T(e),s.className=`px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${L(e)}`)}})}function T(t){return{pending:"Menunggu",diterima:"Diterima",ditolak:"Ditolak",lulus:"Lulus",tidak_lulus:"Tidak Lulus"}[t]||t}function q(t,e){const n=e==="lulus"?` Selamat! Siswa telah LULUS dengan nilai akhir ${t}!`:` Siswa TIDAK LULUS dengan nilai akhir ${t}.`;f(n,e==="lulus"?"success":"error"),e==="lulus"&&M()}function M(){const t=document.createElement("div");if(t.innerHTML="",t.style.cssText=`
        position: fixed;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        font-size: 2rem;
        z-index: 9999;
        animation: confetti-fall 2s ease-out forwards;
    `,!document.getElementById("confetti-style")){const e=document.createElement("style");e.id="confetti-style",e.textContent=`
            @keyframes confetti-fall {
                0% { opacity: 1; transform: translate(-50%, -50%) scale(1); }
                50% { transform: translate(-50%, -60%) scale(1.2); }
                100% { opacity: 0; transform: translate(-50%, -70%) scale(0.8); }
            }
        `,document.head.appendChild(e)}document.body.appendChild(t),setTimeout(()=>t.remove(),2e3)}function A(){const t=document.getElementById("grades-tab");if(!t)return;const e=t.querySelector(".flex.justify-between.items-center");if(!e)return;const n=document.createElement("button");n.innerHTML='<i data-lucide="calculator" class="h-4 w-4 inline mr-2"></i>Hitung Nilai Akhir',n.className="bg-green-600 text-white px-4 py-2 rounded-md hover:bg-green-700 transition ml-2",n.addEventListener("click",calculateAllFinalGrades),e.appendChild(n),typeof lucide<"u"&&lucide.createIcons()}function N(){const t=document.getElementById("grades-tab");if(!t)return;const e=t.querySelector(".flex.justify-between.items-center");e&&(e.appendChild(evaluationBtn),typeof lucide<"u"&&lucide.createIcons())}function H(t){console.log("Viewing schedule detail for ID:",t);const e=document.querySelector(`[data-id="${t}"].view-schedule-btn`).closest("tr"),n=E(e),a=x("Detail Jadwal",G(n));document.body.appendChild(a),y(a)}function P(t){console.log("Editing schedule with ID:",t);const e=document.querySelector(`[data-id="${t}"].edit-schedule-btn`).closest("tr"),n=E(e),a=x("Edit Jadwal",U(n,t));document.body.appendChild(a),y(a)}function j(t){console.log("Editing enrollment with ID:",t);const e=document.querySelector(`[data-id="${t}"].edit-enrollment-btn`).closest("tr"),n=S(e),a=x("Edit Status Pendaftaran",O(n,t));document.body.appendChild(a),y(a)}function F(t){console.log("Viewing progress for enrollment ID:",t);const e=document.querySelector(`[data-id="${t}"].view-progress-btn`).closest("tr"),n=S(e),a=x("Progress Siswa",J(n));document.body.appendChild(a),y(a)}function E(t){const e=t.querySelectorAll("td");return{title:e[0].querySelector(".text-sm").textContent.trim(),program:e[1].textContent.trim(),period:e[2].textContent.trim(),location:e[3].textContent.trim(),participants:e[4].textContent.trim(),status:e[5].querySelector("span").textContent.trim()}}function S(t){const e=t.querySelectorAll("td");return{studentName:e[0].querySelector(".text-sm.font-medium").textContent.trim(),program:e[1].textContent.trim(),schedule:e[2].textContent.trim(),status:e[3].querySelector("span").textContent.trim(),registerDate:e[4].textContent.trim()}}function x(t,e){const n=document.createElement("div");return n.className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50",n.innerHTML=`
        <div class="bg-white rounded-lg p-6 max-w-md w-full mx-4">
            <div class="flex justify-between items-center mb-4">
                <h3 class="text-lg font-semibold">${t}</h3>
                <button class="close-modal-btn text-gray-500 hover:text-gray-700">
                    <i data-lucide="x" class="h-5 w-5"></i>
                </button>
            </div>
            <div class="modal-content">
                ${e}
            </div>
        </div>
    `,n.querySelector(".close-modal-btn").addEventListener("click",function(){n.remove()}),n.addEventListener("click",function(o){o.target===n&&n.remove()}),n}function y(t){t.style.display="flex";const e=t.querySelector("#edit-schedule-form");e&&e.addEventListener("submit",R);const n=t.querySelector("#edit-enrollment-form");n&&n.addEventListener("submit",_),typeof lucide<"u"&&lucide.createIcons()}function R(t){t.preventDefault();const e=t.target,n=e.dataset.scheduleId,a=new FormData(e);f("Jadwal berhasil diperbarui","success"),k(e.querySelector('button[type="button"]')),console.log("Updating schedule:",n,Object.fromEntries(a))}function _(t){t.preventDefault();const e=t.target,n=e.dataset.enrollmentId,a=new FormData(e),o=a.get("status"),i=document.querySelector(`[data-id="${n}"].edit-enrollment-btn`).closest("tr").querySelector("td:nth-child(4) span");i.textContent=o.charAt(0).toUpperCase()+o.slice(1),i.className=`px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${L(o)}`,f("Status pendaftaran berhasil diperbarui","success"),k(e.querySelector('button[type="button"]')),console.log("Updating enrollment:",n,Object.fromEntries(a))}function L(t){switch(t){case"diterima":return"bg-green-100 text-green-800";case"pending":return"bg-yellow-100 text-yellow-800";case"ditolak":return"bg-red-100 text-red-800";case"lulus":return"bg-blue-100 text-blue-800";default:return"bg-gray-100 text-gray-800"}}function k(t){const e=t.closest(".fixed");e&&e.remove()}function G(t){return`
        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-gray-700">Judul</label>
                <p class="text-sm text-gray-900">${t.title}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Program</label>
                <p class="text-sm text-gray-900">${t.program}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Periode</label>
                <p class="text-sm text-gray-900">${t.period}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Lokasi</label>
                <p class="text-sm text-gray-900">${t.location}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Peserta</label>
                <p class="text-sm text-gray-900">${t.participants}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Status</label>
                <p class="text-sm text-gray-900">${t.status}</p>
            </div>
        </div>
    `}function U(t,e){return`
        <form id="edit-schedule-form" data-schedule-id="${e}">
            <div class="space-y-4">
                <div>
                    <label for="schedule-title" class="block text-sm font-medium text-gray-700">Judul</label>
                    <input type="text" id="schedule-title" name="title" value="${t.title}" class="w-full border border-gray-300 rounded-md px-3 py-2">
                </div>
                <div>
                    <label for="schedule-location" class="block text-sm font-medium text-gray-700">Lokasi</label>
                    <input type="text" id="schedule-location" name="location" value="${t.location}" class="w-full border border-gray-300 rounded-md px-3 py-2">
                </div>
                <div>
                    <label for="schedule-description" class="block text-sm font-medium text-gray-700">Deskripsi</label>
                    <textarea id="schedule-description" name="description" rows="3" class="w-full border border-gray-300 rounded-md px-3 py-2" placeholder="Masukkan deskripsi jadwal..."></textarea>
                </div>
                <div class="flex justify-end space-x-2">
                    <button type="button" onclick="closeModal(this)" class="bg-gray-300 text-gray-700 px-4 py-2 rounded-md hover:bg-gray-400">
                        Batal
                    </button>
                    <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700">
                        Simpan
                    </button>
                </div>
            </div>
        </form>
    `}function O(t,e){return`
        <form id="edit-enrollment-form" data-enrollment-id="${e}">
            <div class="space-y-4">
                <div>
                    <label class="block text-sm font-medium text-gray-700">Siswa</label>
                    <p class="text-sm text-gray-900">${t.studentName}</p>
                </div>
                <div>
                    <label class="block text-sm font-medium text-gray-700">Program</label>
                    <p class="text-sm text-gray-900">${t.program}</p>
                </div>
                <div>
                    <label for="enrollment-status" class="block text-sm font-medium text-gray-700">Status</label>
                    <select id="enrollment-status" name="status" class="w-full border border-gray-300 rounded-md px-3 py-2">
                        <option value="pending" ${t.status==="Pending"?"selected":""}>Pending</option>
                        <option value="diterima" ${t.status==="Diterima"?"selected":""}>Diterima</option>
                        <option value="ditolak" ${t.status==="Ditolak"?"selected":""}>Ditolak</option>
                        <option value="lulus" ${t.status==="Lulus"?"selected":""}>Lulus</option>
                    </select>
                </div>
                <div class="flex justify-end space-x-2">
                    <button type="button" onclick="closeModal(this)" class="bg-gray-300 text-gray-700 px-4 py-2 rounded-md hover:bg-gray-400">
                        Batal
                    </button>
                    <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700">
                        Simpan
                    </button>
                </div>
            </div>
        </form>
    `}function J(t,e){return`
        <div class="space-y-4">
            <div>
                <label class="block text-sm font-medium text-gray-700">Siswa</label>
                <p class="text-sm text-gray-900">${t.studentName}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Program</label>
                <p class="text-sm text-gray-900">${t.program}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Status Saat Ini</label>
                <p class="text-sm text-gray-900">${t.status}</p>
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700">Tanggal Daftar</label>
                <p class="text-sm text-gray-900">${t.registerDate}</p>
            </div>
            <div class="bg-gray-50 p-4 rounded-md">
                <h4 class="font-medium text-gray-900 mb-2">Riwayat Nilai</h4>
                <p class="text-sm text-gray-600">Fitur ini akan menampilkan riwayat nilai siswa yang sudah diinput melalui tab "Input Nilai".</p>
            </div>
        </div>
    `}function f(t,e="info"){const n=document.createElement("div");n.className=`fixed top-4 right-4 z-50 p-4 rounded-md shadow-lg ${e==="success"?"bg-green-100 text-green-800 border border-green-200":e==="error"?"bg-red-100 text-red-800 border border-red-200":"bg-blue-100 text-blue-800 border border-blue-200"}`,n.innerHTML=`
        <div class="flex items-center">
            <span class="mr-2">${t}</span>
            <button onclick="this.parentElement.parentElement.remove()" class="ml-auto text-gray-500 hover:text-gray-700">
                <i data-lucide="x" class="h-4 w-4"></i>
            </button>
        </div>
    `,document.body.appendChild(n),setTimeout(()=>{n&&n.parentNode&&n.remove()},5e3),typeof lucide<"u"&&lucide.createIcons()}document.addEventListener("DOMContentLoaded",function(){const t=document.querySelectorAll(".tab-button"),e=document.querySelectorAll(".tab-content");t.forEach(a=>{a.addEventListener("click",function(){const o=this.dataset.tab;t.forEach(i=>i.classList.remove("active","border-blue-500","text-blue-600")),this.classList.add("active","border-blue-500","text-blue-600"),e.forEach(i=>{i.style.display="none",i.classList.remove("active")});const s=document.getElementById(o+"-tab");s&&(s.style.display="block",s.classList.add("active"))})}),document.getElementById("enrollment-select").addEventListener("change",function(){const a=this.value,o=this.options[this.selectedIndex].text,s=document.getElementById("grades-list"),i=document.getElementById("student-name-for-grades");if(!a){s.innerHTML='<p class="text-sm text-gray-500">Pilih siswa untuk melihat nilai yang sudah ada.</p>',i.textContent="";return}i.textContent="untuk "+o,s.innerHTML='<p class="text-sm text-gray-500">Memuat nilai...</p>',fetch(`/instruktur/enrollments/${a}/grades`).then(c=>c.json()).then(c=>{if(c.success&&c.data.length>0){let g=`
                    <table class="min-w-full divide-y divide-gray-200">
                        <thead class="bg-gray-50">
                            <tr>
                                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Pertemuan</th>
                                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Nilai</th>
                                <th class="px-4 py-2 text-left text-xs font-medium text-gray-500 uppercase">Catatan</th>
                            </tr>
                        </thead>
                        <tbody class="bg-white divide-y divide-gray-200">`;c.data.forEach(m=>{g+=`
                        <tr>
                            <td class="px-4 py-2 whitespace-nowrap text-sm">${m.meeting_number}</td>
                            <td class="px-4 py-2 whitespace-nowrap text-sm">${m.grade}</td>
                            <td class="px-4 py-2 whitespace-nowrap text-sm">${m.notes||"-"}</td>
                        </tr>`}),g+="</tbody></table>",s.innerHTML=g}else c.success?s.innerHTML='<p class="text-sm text-gray-500">Belum ada nilai yang diinput untuk siswa ini.</p>':s.innerHTML=`<p class="text-sm text-red-500">Gagal memuat nilai: ${c.message}</p>`}).catch(c=>{console.error("Error:",c),s.innerHTML='<p class="text-sm text-red-500">Terjadi kesalahan saat mengambil data nilai.</p>'})})});
