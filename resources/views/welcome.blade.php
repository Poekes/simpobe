<x-guest-layout>
    <div class="min-h-screen bg-slate-50 text-slate-800 selection:bg-indigo-500 selection:text-white relative overflow-hidden font-sans">
        {{-- Background Soft Pastel Glow blobs --}}
        <div class="absolute top-[-10%] left-[-10%] w-[50%] h-[50%] bg-indigo-100/50 rounded-full blur-[120px] pointer-events-none"></div>
        <div class="absolute bottom-[-10%] right-[-10%] w-[50%] h-[50%] bg-violet-100/50 rounded-full blur-[120px] pointer-events-none"></div>

        <!-- Navigation Bar -->
        <header class="sticky top-0 z-50 backdrop-blur-md bg-white/80 border-b border-slate-200/60 shadow-sm">
            <nav class="flex items-center justify-between px-6 py-4 max-w-7xl mx-auto">
                <div class="flex items-center gap-3">
                    <div class="flex items-center gap-2">
                        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-600 to-violet-600 flex items-center justify-center p-1 shadow-lg shadow-indigo-600/20">
                            <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-full h-full object-contain">
                        </div>
                        <div class="w-10 h-10 flex items-center justify-center">
                            <img src="{{ \App\Models\SiteSetting::get()->university_logo ? asset('img/' . \App\Models\SiteSetting::get()->university_logo) : asset('img/logo.png') }}" alt="Logo Universitas" class="w-full h-full object-contain">
                        </div>
                    </div>
                    <div class="flex flex-col">
                        <span class="text-lg font-bold tracking-tight text-slate-900 leading-none">SIM<span class="text-indigo-600">POBE</span></span>
                        <span class="text-[9px] uppercase tracking-widest text-slate-500 font-semibold mt-0.5">UHB Purwokerto</span>
                    </div>
                </div>
                
                <div class="flex items-center gap-4">
                    <a href="{{ route('public.kurikulum') }}" class="text-sm font-bold text-indigo-600 hover:text-indigo-700 transition px-3 py-2 flex items-center gap-1.5">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path></svg>
                        Kurikulum OBE
                    </a>
                    @auth
                        <a href="{{ url('/dashboard') }}" class="text-sm font-semibold text-slate-600 hover:text-indigo-600 transition">Dashboard</a>
                        <a href="{{ url('/dashboard') }}" class="px-5 py-2 bg-indigo-600 hover:bg-indigo-700 text-white text-xs font-bold rounded-lg shadow-md hover:shadow-indigo-600/20 transition duration-300">Kembali ke Sistem</a>
                    @else
                        <a href="{{ route('login') }}" class="text-sm font-semibold text-slate-600 hover:text-indigo-600 transition px-3 py-2">Masuk</a>
                        <a href="{{ route('register') }}" class="px-5 py-2.5 bg-slate-900 hover:bg-slate-800 text-white text-xs font-bold rounded-lg shadow-md transition duration-300">Daftar Akun</a>
                    @endauth
                </div>
            </nav>
        </header>

        <!-- Hero Section -->
        <main class="max-w-7xl mx-auto px-6 pt-16 pb-24 text-center relative z-10">
            <div class="inline-flex items-center gap-2 px-4 py-1.5 mb-8 text-xs font-semibold text-indigo-700 bg-indigo-50 rounded-full border border-indigo-100/80">
                <span class="w-2 h-2 rounded-full bg-emerald-500 animate-ping"></span>
                <span>Standar OBE & Akreditasi Program Studi Unggul</span>
            </div>
            
            <h1 class="text-4xl md:text-6xl lg:text-7xl font-extrabold text-slate-900 mb-6 tracking-tight leading-tight">
                Integrasi Kurikulum OBE <br>
                <span class="text-transparent bg-clip-text bg-gradient-to-r from-indigo-600 via-indigo-700 to-violet-600">Lebih Cepat & Akurat</span>
            </h1>
            
            <p class="text-base md:text-lg text-slate-500 max-w-2xl mx-auto mb-10 leading-relaxed">
                SIMPOBE mempermudah Program Studi dalam memetakan profil lulusan, menyusun Rencana Pembelajaran Semester (RPS), mengelola bahan kajian, hingga mengevaluasi capaian CPL & CPMK secara otomatis dan terstandarisasi.
            </p>

            <div class="flex flex-col sm:flex-row justify-center items-center gap-4 mb-16">
                <a href="{{ route('public.kurikulum') }}" class="w-full sm:w-auto px-8 py-4 bg-indigo-600 hover:bg-indigo-700 text-white font-bold rounded-xl shadow-lg shadow-indigo-600/30 transition-all duration-300 flex items-center justify-center gap-2 group">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path></svg>
                    Lihat Kurikulum OBE (Publik)
                </a>
                @auth
                    <a href="{{ route('portofolio.index') }}" class="w-full sm:w-auto px-8 py-4 bg-slate-900 hover:bg-slate-800 text-white font-bold rounded-xl shadow-lg transition-all duration-300 flex items-center justify-center gap-2 group">
                        Cetak Portofolio OBE
                    </a>
                @else
                    <a href="{{ route('login') }}" class="w-full sm:w-auto px-8 py-4 bg-white hover:bg-slate-100 text-slate-700 border border-slate-200/80 font-bold rounded-xl transition-all duration-300">
                        Masuk ke Portal SIMPOBE
                    </a>
                @endauth
            </div>


            <!-- Features Section -->
            <section id="fitur" class="pt-24 border-t border-slate-200 mt-12 text-left">
                <div class="max-w-3xl mb-16">
                    <h2 class="text-xs uppercase font-bold tracking-widest text-indigo-600 mb-3">Fitur Utama</h2>
                    <h3 class="text-2xl md:text-4xl font-extrabold text-slate-900 leading-tight">Mendukung Siklus Lengkap Outcome-Based Education (OBE)</h3>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <!-- Feature Card 1 -->
                    <div class="bg-white border border-slate-200/80 p-6 rounded-2xl hover:border-indigo-500/30 hover:shadow-xl hover:shadow-slate-100 transition-all duration-300">
                        <div class="w-10 h-10 rounded-lg bg-indigo-50 flex items-center justify-center mb-5 text-indigo-600 border border-indigo-100">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 20l-5.447-2.724A1 1 0 013 16.382V5.618a1 1 0 011.447-.894L9 7m0 13l6-3m-6 3V7m6 10l4.553 2.276A1 1 0 0021 18.382V7.618a1 1 0 00-.553-.894L15 4m0 13V4m0 0L9 7"></path></svg>
                        </div>
                        <h4 class="text-lg font-bold text-slate-950 mb-2">Pemetaan & Matriks OBE</h4>
                        <p class="text-sm text-slate-500 leading-relaxed">
                            Hubungkan profil lulusan, CPL Program Studi, BK, CPMK, hingga Sub-CPMK dalam satu struktur relasi relasional yang terintegrasi.
                        </p>
                    </div>

                    <!-- Feature Card 2 -->
                    <div class="bg-white border border-slate-200/80 p-6 rounded-2xl hover:border-indigo-500/30 hover:shadow-xl hover:shadow-slate-100 transition-all duration-300">
                        <div class="w-10 h-10 rounded-lg bg-violet-50 flex items-center justify-center mb-5 text-violet-600 border border-violet-100">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                        </div>
                        <h4 class="text-lg font-bold text-slate-950 mb-2">Penyusunan RPS Digital</h4>
                        <p class="text-sm text-slate-500 leading-relaxed">
                            Buat Rencana Pembelajaran Semester (RPS) langsung dari pemetaan CPL. Ekspor data ke format dokumen PDF resmi universitas secara instan.
                        </p>
                    </div>

                    <!-- Feature Card 3 -->
                    <div class="bg-white border border-slate-200/80 p-6 rounded-2xl hover:border-indigo-500/30 hover:shadow-xl hover:shadow-slate-100 transition-all duration-300">
                        <div class="w-10 h-10 rounded-lg bg-emerald-50 flex items-center justify-center mb-5 text-emerald-600 border border-emerald-100">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 3.055A9.003 9.003 0 1020.945 13H11V3.055z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20.488 9H15V3.512A9.025 9.025 0 0120.488 9z"></path></svg>
                        </div>
                        <h4 class="text-lg font-bold text-slate-950 mb-2">Portofolio & Analisis Capaian</h4>
                        <p class="text-sm text-slate-500 leading-relaxed">
                            Analisis efektivitas pengajaran dosen dan ketuntasan belajar mahasiswa terhadap target CPL secara kuantitatif berbasis sistem.
                        </p>
                    </div>
                </div>
            </section>
        </main>

        <!-- Footer -->
        <footer class="py-12 text-center border-t border-slate-200 bg-white relative z-10 shadow-sm mt-12">
            <div class="flex flex-col items-center justify-center gap-3">
                <div class="flex items-center gap-2">
                    <img src="{{ asset('img/simpobe.png') }}" class="w-5 h-5 grayscale opacity-50" alt="SIMPOBE Logo">
                    <span class="text-xs text-slate-400 font-semibold tracking-wider uppercase">SIMPOBE UHB</span>
                </div>
                <p class="text-slate-500 text-xs font-medium">
                    &copy; {{ date('Y') }} • Universitas Harapan Bangsa. Hak Cipta Dilindungi.
                </p>
                <a href="{{ route('visitors.index') }}" class="text-[11px] font-semibold text-slate-400 hover:text-indigo-600 transition">
                    Catatan Pengunjung
                </a>
            </div>
        </footer>
    </div>
</x-guest-layout>