<x-guest-layout>
    <div class="min-h-screen flex bg-white font-sans selection:bg-indigo-500 selection:text-white">
        <!-- Left Panel: Brand & Info (Visible on md and up - Light Gradient) -->
        <div class="hidden md:flex md:w-1/2 bg-gradient-to-tr from-indigo-50/80 via-violet-50/50 to-white p-12 flex-col justify-between relative overflow-hidden border-r border-slate-200/80">
            <!-- Decorative Light Glow Circles -->
            <div class="absolute -top-20 -left-20 w-80 h-80 bg-indigo-200/30 rounded-full blur-3xl pointer-events-none"></div>
            <div class="absolute -bottom-20 -right-20 w-80 h-80 bg-violet-200/30 rounded-full blur-3xl pointer-events-none"></div>
            
            <!-- Logo & Brand Header -->
            <div class="flex items-center gap-3 relative z-10">
                <div class="flex items-center gap-2">
                    <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-600 to-violet-600 flex items-center justify-center p-1 shadow-lg shadow-indigo-600/20">
                        <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-full h-full object-contain">
                    </div>
                    <div class="w-10 h-10 flex items-center justify-center">
                        <img src="{{ \App\Models\SiteSetting::get()->university_logo ? asset('img/' . \App\Models\SiteSetting::get()->university_logo) : asset('img/logo.png') }}" alt="Logo Universitas" class="w-full h-full object-contain">
                    </div>
                </div>
                <div class="flex flex-col">
                    <span class="text-sm font-extrabold text-slate-900 tracking-tight leading-none">SIM<span class="text-indigo-600">POBE</span></span>
                    <span class="text-[8px] uppercase tracking-widest text-slate-500 font-bold mt-0.5">Universitas Harapan Bangsa</span>
                </div>
            </div>

            <!-- Main Marketing / Info Content -->
            <div class="my-auto relative z-10 max-w-lg">
                <h2 class="text-3xl lg:text-4xl font-extrabold text-slate-900 leading-tight mb-4">
                    Registrasi Akun Dosen <br>
                    <span class="text-indigo-600">SIMPOBE Platform</span>
                </h2>
                <p class="text-slate-500 text-sm leading-relaxed mb-8">
                    Silakan daftarkan akun dosen Anda untuk mulai mengelola Rencana Pembelajaran Semester (RPS), portofolio, dan kurikulum OBE.
                </p>

                <div class="bg-white/80 backdrop-blur-sm border border-slate-200 p-5 rounded-xl space-y-4 shadow-sm">
                    <div class="flex gap-3">
                        <div class="w-5 h-5 rounded bg-indigo-50 text-indigo-600 border border-indigo-100 flex items-center justify-center text-xs font-bold shrink-0">1</div>
                        <p class="text-xs text-slate-600 font-semibold leading-relaxed">Masukkan kode akses institusi untuk memverifikasi pendaftaran.</p>
                    </div>
                    <div class="flex gap-3">
                        <div class="w-5 h-5 rounded bg-indigo-50 text-indigo-600 border border-indigo-100 flex items-center justify-center text-xs font-bold shrink-0">2</div>
                        <p class="text-xs text-slate-600 font-semibold leading-relaxed">Isi data akun dasar beserta atribut akademik & jabatan fungsional Anda.</p>
                    </div>
                </div>
            </div>

            <!-- Footer Text -->
            <div class="text-[10px] text-slate-400 relative z-10 font-medium">
                &copy; {{ date('Y') }} UHB Purwokerto • Hak Cipta Dilindungi.
            </div>
        </div>

        <!-- Right Panel: Authorization Gate & Registration Form -->
        <div class="w-full md:w-1/2 flex flex-col justify-center px-6 py-12 lg:px-16 bg-white relative overflow-y-auto max-h-screen">
            <div class="absolute top-8 right-8">
                <a href="/" class="text-xs font-semibold text-slate-500 hover:text-slate-900 transition flex items-center gap-1.5">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path></svg>
                    Kembali
                </a>
            </div>

            <div class="mx-auto w-full max-w-md my-auto">
                <div x-data="{ 
                    secretCode: '', 
                    isAuthorized: false, 
                    checkCode() {
                        if (this.secretCode === 'puyerobe') {
                            this.isAuthorized = true;
                        } else {
                            alert('Kode akses salah!');
                        }
                    }
                }">
                    {{-- STEP 1: GATEKEEPER --}}
                    <template x-if="!isAuthorized">
                        <div class="py-8 text-left">
                            <div class="mb-6">
                                <div class="md:hidden flex items-center gap-2 mb-6">
                                    <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-8 h-8 object-contain">
                                    <img src="{{ \App\Models\SiteSetting::get()->university_logo ? asset('img/' . \App\Models\SiteSetting::get()->university_logo) : asset('img/logo.png') }}" alt="Logo Universitas" class="w-8 h-8 object-contain">
                                    <span class="text-lg font-bold text-slate-900">SIM<span class="text-indigo-600">POBE</span></span>
                                </div>
                                <h3 class="text-2xl font-bold text-slate-900 tracking-tight">Otentikasi Pendaftaran</h3>
                                <p class="text-xs text-slate-500 mt-1">Masukkan kode akses institusi untuk membuka formulir pendaftaran.</p>
                            </div>

                            <div class="space-y-4">
                                <div>
                                    <x-label for="access_code" value="Kode Akses" class="text-slate-700 font-semibold text-xs" />
                                    <x-input id="access_code" class="block mt-1.5 w-full bg-slate-50 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-sm shadow-sm" type="password" x-model="secretCode" @keydown.enter="checkCode()" placeholder="••••••••" />
                                </div>

                                <button @click="checkCode()" class="w-full py-3 px-4 bg-indigo-600 hover:bg-indigo-750 text-white font-bold rounded-lg text-xs uppercase tracking-widest transition duration-300 shadow-lg shadow-indigo-600/10">
                                    Verifikasi & Buka Form
                                </button>
                            </div>
                        </div>
                    </template>

                    {{-- STEP 2: FULL REGISTER FORM --}}
                    <template x-if="isAuthorized">
                        <div class="py-6">
                            <div class="text-left mb-6">
                                <h3 class="text-2xl font-bold text-slate-900 tracking-tight">Formulir Pendaftaran</h3>
                                <p class="text-xs text-slate-500 mt-1">Lengkapi data akun dan detail akademik Anda di bawah.</p>
                            </div>

                            <x-validation-errors class="mb-6 bg-red-50 border border-red-150 text-red-600 p-3 rounded-lg text-xs" />

                            <form method="POST" action="{{ route('register') }}" class="space-y-5">
                                @csrf
                                <input type="hidden" name="registration_code" value="puyerobe">

                                <!-- Account Credentials -->
                                <div class="space-y-4">
                                    <div class="text-[10px] text-indigo-600 font-bold uppercase tracking-wider border-b border-slate-200 pb-1.5">Informasi Akun Utama</div>
                                    
                                    <div class="grid grid-cols-2 gap-4">
                                        <div class="col-span-2 sm:col-span-1">
                                            <x-label for="name" value="Nama Lengkap" class="text-slate-700 font-semibold text-xs" />
                                            <x-input id="name" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" type="text" name="name" :value="old('name')" required autofocus />
                                        </div>
                                        <div class="col-span-2 sm:col-span-1">
                                            <x-label for="email" value="Email Institusi" class="text-slate-700 font-semibold text-xs" />
                                            <x-input id="email" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" type="email" name="email" :value="old('email')" required />
                                        </div>
                                    </div>

                                    <div class="grid grid-cols-2 gap-4">
                                        <div class="col-span-2 sm:col-span-1">
                                            <x-label for="password" value="Password" class="text-slate-700 font-semibold text-xs" />
                                            <x-input id="password" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" type="password" name="password" required />
                                        </div>
                                        <div class="col-span-2 sm:col-span-1">
                                            <x-label for="password_confirmation" value="Konfirmasi Password" class="text-slate-700 font-semibold text-xs" />
                                            <x-input id="password_confirmation" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" type="password" name="password_confirmation" required />
                                        </div>
                                    </div>
                                </div>

                                <!-- Academic Attributes -->
                                <div class="space-y-4 pt-3">
                                    <div class="text-[10px] text-indigo-600 font-bold uppercase tracking-wider border-b border-slate-200 pb-1.5">Atribut Akademik & Jabatan</div>

                                    <div class="grid grid-cols-2 gap-4">
                                        <div>
                                            <x-label value="NIK" class="text-slate-700 font-semibold text-xs" />
                                            <x-input type="text" name="nik" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" required />
                                        </div>
                                        <div>
                                            <x-label value="NIDN" class="text-slate-700 font-semibold text-xs" />
                                            <x-input type="text" name="nidn" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" required />
                                        </div>
                                    </div>

                                    <div class="grid grid-cols-2 gap-4">
                                        <div>
                                            <x-label value="Gelar Depan" class="text-slate-700 font-semibold text-xs" />
                                            <x-input type="text" name="gelar_depan" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" />
                                        </div>
                                        <div>
                                            <x-label value="Gelar Belakang" class="text-slate-700 font-semibold text-xs" />
                                            <x-input type="text" name="gelar_belakang" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" />
                                        </div>
                                    </div>

                                    <div class="grid grid-cols-2 gap-4">
                                        <div>
                                            <x-label value="Fakultas" class="text-slate-700 font-semibold text-xs" />
                                            <select name="fakultas" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-700 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" required>
                                                <option value="">-- Pilih --</option>
                                                @foreach(App\Models\Fakultas::all() as $f)
                                                    <option value="{{ $f->nama_fakultas }}">{{ $f->nama_fakultas }}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                        <div>
                                            <x-label value="Program Studi" class="text-slate-700 font-semibold text-xs" />
                                            <select name="prodi" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-700 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" required>
                                                <option value="">-- Pilih --</option>
                                                @foreach(App\Models\Prodi::all() as $p)
                                                    <option value="{{ $p->nama_prodi }}">{{ $p->nama_prodi }}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>

                                    <div>
                                        <x-label value="Jabatan Fungsional" class="text-slate-700 font-semibold text-xs" />
                                        <select name="jabatan_fungsional" class="block mt-1.5 w-full bg-slate-55/60 border-slate-200 text-slate-700 focus:bg-white focus:border-indigo-500 focus:ring-indigo-550 rounded-lg text-xs shadow-sm" required>
                                            <option value="">-- Pilih Jabatan Fungsional --</option>
                                            <option value="Asisten Ahli">Asisten Ahli</option>
                                            <option value="Lektor">Lektor</option>
                                            <option value="Lektor Kepala">Lektor Kepala</option>
                                            <option value="Guru Besar">Guru Besar</option>
                                            <option value="Tenaga Pengajar">Tenaga Pengajar (Belum Jafa)</option>
                                        </select>
                                    </div>
                                </div>

                                <button type="submit" class="w-full mt-6 py-3 px-4 bg-indigo-600 hover:bg-indigo-750 text-white font-bold rounded-lg text-xs uppercase tracking-widest shadow-lg shadow-indigo-600/10 hover:shadow-xl transition duration-300">
                                    Daftar Akun Dosen
                                </button>
                            </form>

                            <p class="text-center text-xs text-slate-500 mt-6">
                                Sudah memiliki akun? 
                                <a href="{{ route('login') }}" class="text-indigo-600 hover:text-indigo-700 font-semibold transition">Masuk ke Portal</a>
                            </p>
                        </div>
                    </template>
                </div>
            </div>
        </div>
    </div>
</x-guest-layout>