<x-app-layout>
    <x-slot name="header">
        <div class="flex justify-between items-center flex-wrap gap-4">
            <div>
                <h2 class="font-extrabold text-2xl text-slate-800 leading-tight">Dashboard</h2>
                <p class="text-xs text-slate-500 mt-1">Sistem Integrasi Manajemen Penjaminan Outcome-Based Education</p>
            </div>
            <div class="bg-indigo-50 border border-indigo-100 text-indigo-700 font-semibold px-4 py-2 rounded-xl text-xs flex items-center gap-2 shadow-sm">
                <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
                Tahun Akademik Aktif
            </div>
        </div>
    </x-slot>

    <div class="py-10 bg-slate-50 min-h-[calc(100vh-4rem)] font-sans">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-8">
            
            <!-- Welcome Header Card -->
            <div class="bg-white p-8 rounded-2xl shadow-sm border border-slate-200/80 relative overflow-hidden">
                {{-- Decorative circles --}}
                <div class="absolute right-0 top-0 w-64 h-64 bg-indigo-50/50 rounded-full blur-3xl pointer-events-none -mr-20 -mt-20"></div>
                <div class="absolute right-10 bottom-0 w-48 h-48 bg-violet-50/40 rounded-full blur-3xl pointer-events-none -mr-10 -mb-10"></div>

                <div class="relative z-10 flex flex-col md:flex-row justify-between items-start md:items-center gap-6">
                    <div>
                        <span class="text-[10px] uppercase tracking-widest text-indigo-600 font-extrabold">Portal SIMPOBE</span>
                        <h1 class="text-3xl font-extrabold text-slate-900 mt-1">Selamat Datang, {{ Auth::user()->name }}</h1>
                        <p class="text-slate-500 text-sm mt-2 max-w-xl leading-relaxed">
                            Anda masuk sebagai Akademisi. Silakan kelola bahan pembelajaran, evaluasi ketercapaian, dan peta kurikulum program studi Anda melalui portal OBE ini.
                        </p>
                    </div>
                    <div class="flex gap-3 shrink-0">
                        <a href="{{ route('portofolio.index') }}" wire:navigate.hover class="px-5 py-3 bg-indigo-600 hover:bg-indigo-700 text-white font-bold rounded-xl text-xs uppercase tracking-wider shadow-md shadow-indigo-600/10 transition duration-300">
                            Cetak Portofolio
                        </a>
                        <a href="{{ route('mata-kuliah.index') }}" wire:navigate.hover class="px-5 py-3 bg-slate-100 hover:bg-slate-200 text-slate-700 font-bold rounded-xl text-xs uppercase tracking-wider transition duration-300">
                            Kelola MK
                        </a>
                    </div>
                </div>
            </div>

            <!-- Stats Grid -->
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
                <!-- Stat Card 1 -->
                <div class="bg-gradient-to-br from-indigo-600 to-indigo-700 p-6 rounded-2xl text-white shadow-xl shadow-indigo-600/10 hover:translate-y-[-2px] transition duration-300 flex flex-col justify-between min-h-[140px]">
                    <div>
                        <p class="text-[10px] font-bold uppercase tracking-wider text-indigo-100">Kurikulum Aktif</p>
                        <h3 class="text-3xl font-black mt-2">{{ $total_mk }} <span class="text-lg font-medium opacity-90">Mata Kuliah</span></h3>
                    </div>
                    <div class="flex justify-between items-center pt-4 border-t border-indigo-500/40">
                        <span class="text-xs font-semibold opacity-90">{{ $total_sks }} SKS Terdaftar</span>
                        <a href="{{ route('mata-kuliah.index') }}" wire:navigate.hover class="text-xs font-bold text-white hover:underline flex items-center gap-1">
                            Kelola MK
                            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path></svg>
                        </a>
                    </div>
                </div>

                <!-- Stat Card 2 -->
                <div class="bg-white p-6 rounded-2xl border border-slate-200/80 shadow-sm hover:shadow-md hover:translate-y-[-2px] transition duration-300 flex flex-col justify-between min-h-[140px]">
                    <div>
                        <p class="text-slate-400 text-[10px] font-bold uppercase tracking-wider">Profil Lulusan (PL)</p>
                        <h3 class="text-3xl font-black mt-2 text-slate-800">{{ count($profil_lulusan) }} <span class="text-lg font-medium text-slate-500">Profil</span></h3>
                    </div>
                    <div class="flex justify-between items-center pt-4 border-t border-slate-100">
                        <span class="text-xs text-slate-400 font-semibold">Tahun Kurikulum Terbaru</span>
                        <a href="{{ route('pl.index') }}" wire:navigate.hover class="text-xs font-bold text-indigo-600 hover:text-indigo-700 flex items-center gap-1">
                            Lihat Detail
                            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path></svg>
                        </a>
                    </div>
                </div>

                <!-- Stat Card 3 -->
                <div class="bg-white p-6 rounded-2xl border border-slate-200/80 shadow-sm hover:shadow-md hover:translate-y-[-2px] transition duration-300 flex flex-col justify-between min-h-[140px]">
                    <div>
                        <p class="text-slate-400 text-[10px] font-bold uppercase tracking-wider">Capaian Pembelajaran (CPL)</p>
                        <h3 class="text-3xl font-black mt-2 text-slate-800">{{ count($cpl_prodi) }} <span class="text-lg font-medium text-slate-500">Capaian</span></h3>
                    </div>
                    <div class="flex justify-between items-center pt-4 border-t border-slate-100">
                        <span class="text-xs text-slate-400 font-semibold">Pemetaan Prodi Selesai</span>
                        <a href="{{ route('cpl.index') }}" wire:navigate.hover class="text-xs font-bold text-indigo-600 hover:text-indigo-700 flex items-center gap-1">
                            Kelola CPL
                            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path></svg>
                        </a>
                    </div>
                </div>
            </div>

            <!-- Quick Access Links Section -->
            <div class="bg-white p-8 rounded-2xl shadow-sm border border-slate-200/80">
                <h4 class="text-xs font-bold text-slate-400 uppercase tracking-widest mb-6">Akses Cepat Menu Utama</h4>
                
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
                    <!-- Quick Link 1 -->
                    <a href="{{ route('bk.index') }}" wire:navigate.hover class="p-4 bg-slate-50 hover:bg-slate-100/85 border border-slate-200/60 rounded-xl transition flex items-center gap-4 group">
                        <div class="w-10 h-10 rounded-lg bg-indigo-50 text-indigo-600 flex items-center justify-center shrink-0 border border-indigo-100 group-hover:scale-105 transition-transform">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path></svg>
                        </div>
                        <div>
                            <span class="text-xs font-bold text-slate-900 block leading-none">Bahan Kajian</span>
                            <span class="text-[10px] text-slate-400 mt-1 block">Struktur Bahan Kajian</span>
                        </div>
                    </a>

                    <!-- Quick Link 2 -->
                    <a href="{{ route('cpl-mk.index') }}" wire:navigate.hover class="p-4 bg-slate-50 hover:bg-slate-100/85 border border-slate-200/60 rounded-xl transition flex items-center gap-4 group">
                        <div class="w-10 h-10 rounded-lg bg-violet-50 text-violet-600 flex items-center justify-center shrink-0 border border-violet-100 group-hover:scale-105 transition-transform">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 20l-5.447-2.724A2 2 0 013 15.488V5.111a2 2 0 011.106-1.789l5.447-2.724a2 2 0 011.894 0l5.447 2.724A2 2 0 0118 5.112v10.377a2 2 0 01-1.106 1.789L11.447 20a2 2 0 01-1.894 0z"></path></svg>
                        </div>
                        <div>
                            <span class="text-xs font-bold text-slate-900 block leading-none">Pemetaan CPL-MK</span>
                            <span class="text-[10px] text-slate-400 mt-1 block">Peta & Matrix Hubungan</span>
                        </div>
                    </a>

                    <!-- Quick Link 3 -->
                    <a href="{{ route('penilaian.import') }}" wire:navigate.hover class="p-4 bg-slate-50 hover:bg-slate-100/85 border border-slate-200/60 rounded-xl transition flex items-center gap-4 group">
                        <div class="w-10 h-10 rounded-lg bg-emerald-50 text-emerald-600 flex items-center justify-center shrink-0 border border-emerald-100 group-hover:scale-105 transition-transform">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                        </div>
                        <div>
                            <span class="text-xs font-bold text-slate-900 block leading-none">Import Nilai</span>
                            <span class="text-[10px] text-slate-400 mt-1 block">Unggah Hasil Belajar</span>
                        </div>
                    </a>

                    <!-- Quick Link 4 -->
                    <a href="{{ route('portofolio.index') }}" wire:navigate.hover class="p-4 bg-slate-50 hover:bg-slate-100/85 border border-slate-200/60 rounded-xl transition flex items-center gap-4 group">
                        <div class="w-10 h-10 rounded-lg bg-amber-50 text-amber-600 flex items-center justify-center shrink-0 border border-amber-100 group-hover:scale-105 transition-transform">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path></svg>
                        </div>
                        <div>
                            <span class="text-xs font-bold text-slate-900 block leading-none">Cetak Portofolio</span>
                            <span class="text-[10px] text-slate-400 mt-1 block">Output Hasil Capaian</span>
                        </div>
                    </a>
                </div>
            </div>

            <!-- Statistik Distribution SKS Teori & Praktik Section -->
            @if(isset($stat_sks))
            <div class="bg-white p-8 rounded-2xl shadow-sm border border-slate-200/80 space-y-6 relative overflow-hidden">
                <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 border-b border-slate-100 pb-6">
                    <div>
                        <div class="flex items-center gap-2">
                            <span class="px-2.5 py-1 bg-indigo-100 text-indigo-800 text-[10px] font-extrabold uppercase rounded-md tracking-wider">Statistik Kurikulum</span>
                            <span class="text-xs font-bold text-slate-500">• {{ $prodi_name ?? 'S1 Informatika' }}</span>
                        </div>
                        <h3 class="text-xl font-extrabold text-slate-900 mt-1">Distribusi SKS Teori &amp; Praktik</h3>
                        <p class="text-xs text-slate-500 mt-0.5">
                            Perhitungan mencakup seluruh {{ $stat_sks['count_wajib'] }} Mata Kuliah Wajib + {{ $stat_sks['count_pilihan_diambil'] }} Mata Kuliah Pilihan (dari {{ $stat_sks['count_pilihan_total'] }} pilihan tersedia).
                        </p>
                    </div>
                    <div class="flex items-center gap-3">
                        <div class="text-right">
                            <span class="text-[10px] text-slate-400 font-bold uppercase block">Total Beban SKS</span>
                            <span class="text-2xl font-black text-indigo-600">{{ $stat_sks['grand_total'] }} <span class="text-xs font-bold text-slate-600">SKS</span></span>
                        </div>
                    </div>
                </div>

                <!-- Cards Stats Teori vs Praktik -->
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <!-- Card 1: SKS Teori -->
                    <div class="p-5 rounded-xl bg-gradient-to-br from-indigo-50/70 to-blue-50/50 border border-indigo-100/80 flex flex-col justify-between">
                        <div class="flex justify-between items-start">
                            <div>
                                <p class="text-xs font-bold text-indigo-700 uppercase tracking-wider">SKS Teori</p>
                                <h4 class="text-3xl font-black text-indigo-950 mt-1">{{ $stat_sks['teori_total'] }} <span class="text-sm font-semibold text-indigo-600">SKS</span></h4>
                            </div>
                            <div class="w-10 h-10 rounded-xl bg-indigo-600 text-white flex items-center justify-center shadow-md shadow-indigo-600/20">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"></path></svg>
                            </div>
                        </div>
                        <div class="mt-4 pt-3 border-t border-indigo-100 flex justify-between text-[11px] text-slate-600">
                            <span>Wajib: <strong>{{ $stat_sks['teori_wajib'] }} SKS</strong></span>
                            <span>Pilihan (4 MK): <strong>{{ $stat_sks['teori_pilihan'] }} SKS</strong></span>
                        </div>
                    </div>

                    <!-- Card 2: SKS Praktik -->
                    <div class="p-5 rounded-xl bg-gradient-to-br from-emerald-50/70 to-teal-50/50 border border-emerald-100/80 flex flex-col justify-between">
                        <div class="flex justify-between items-start">
                            <div>
                                <p class="text-xs font-bold text-emerald-700 uppercase tracking-wider">SKS Praktik</p>
                                <h4 class="text-3xl font-black text-emerald-950 mt-1">{{ $stat_sks['praktik_total'] }} <span class="text-sm font-semibold text-emerald-600">SKS</span></h4>
                            </div>
                            <div class="w-10 h-10 rounded-xl bg-emerald-600 text-white flex items-center justify-center shadow-md shadow-emerald-600/20">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 20l4-16m4 4l4 4-4 4M6 16l-4-4 4-4"></path></svg>
                            </div>
                        </div>
                        <div class="mt-4 pt-3 border-t border-emerald-100 flex justify-between text-[11px] text-slate-600">
                            <span>Wajib: <strong>{{ $stat_sks['praktik_wajib'] }} SKS</strong></span>
                            <span>Pilihan (4 MK): <strong>{{ $stat_sks['praktik_pilihan'] }} SKS</strong></span>
                        </div>
                    </div>

                    <!-- Card 3: Proporsi Teori vs Praktik -->
                    @php
                        $grand = max($stat_sks['grand_total'], 1);
                        $pctTeori = round(($stat_sks['teori_total'] / $grand) * 100, 1);
                        $pctPraktik = round(($stat_sks['praktik_total'] / $grand) * 100, 1);
                    @endphp
                    <div class="p-5 rounded-xl bg-slate-50 border border-slate-200/80 flex flex-col justify-between">
                        <div>
                            <div class="flex justify-between items-center mb-2">
                                <p class="text-xs font-bold text-slate-700 uppercase tracking-wider">Komposisi Pembelajaran</p>
                                <span class="text-[10px] font-extrabold text-slate-500 bg-slate-200/70 px-2 py-0.5 rounded">{{ $pctTeori }}% : {{ $pctPraktik }}%</span>
                            </div>
                            <!-- Multi Segment Progress Bar -->
                            <div class="w-full bg-slate-200 rounded-full h-3 overflow-hidden flex my-3">
                                <div class="bg-indigo-600 h-full transition-all duration-500" style="width: {{ $pctTeori }}%" title="Teori: {{ $pctTeori }}%"></div>
                                <div class="bg-emerald-500 h-full transition-all duration-500" style="width: {{ $pctPraktik }}%" title="Praktik: {{ $pctPraktik }}%"></div>
                            </div>
                        </div>
                        <div class="space-y-1.5 pt-2 border-t border-slate-200/60 text-xs">
                            <div class="flex items-center justify-between">
                                <span class="flex items-center gap-1.5 text-slate-600 text-[11px]">
                                    <span class="w-2.5 h-2.5 rounded-full bg-indigo-600"></span> Teori ({{ $stat_sks['teori_total'] }} SKS)
                                </span>
                                <span class="font-bold text-slate-800 text-[11px]">{{ $pctTeori }}%</span>
                            </div>
                            <div class="flex items-center justify-between">
                                <span class="flex items-center gap-1.5 text-slate-600 text-[11px]">
                                    <span class="w-2.5 h-2.5 rounded-full bg-emerald-500"></span> Praktik ({{ $stat_sks['praktik_total'] }} SKS)
                                </span>
                                <span class="font-bold text-slate-800 text-[11px]">{{ $pctPraktik }}%</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 4 Mata Kuliah Pilihan yang Diambil -->
                @if(count($stat_sks['pilihan_mks']) > 0)
                <div class="pt-4 border-t border-slate-100">
                    <div class="flex items-center justify-between mb-3">
                        <h4 class="text-xs font-bold text-slate-700 uppercase tracking-wider flex items-center gap-2">
                            <span>Mata Kuliah Pilihan Dihitung (Sample {{ count($stat_sks['pilihan_mks']) }} MK)</span>
                            <span class="px-2 py-0.5 bg-amber-100 text-amber-800 rounded text-[10px] font-extrabold">{{ $stat_sks['total_pilihan'] }} SKS</span>
                        </h4>
                        <span class="text-[10px] text-slate-400">Teori: {{ $stat_sks['teori_pilihan'] }} SKS | Praktik: {{ $stat_sks['praktik_pilihan'] }} SKS</span>
                    </div>
                    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3">
                        @foreach($stat_sks['pilihan_mks'] as $mkPil)
                            <div class="p-3.5 bg-amber-50/40 border border-amber-200/70 rounded-xl hover:bg-amber-50/80 transition">
                                <div class="flex items-center justify-between gap-2 mb-1">
                                    <span class="font-mono text-[11px] font-bold text-amber-800 bg-amber-100 px-1.5 py-0.5 rounded">{{ $mkPil->kode_mk }}</span>
                                    <span class="text-[10px] font-extrabold text-amber-900 bg-white border border-amber-200 px-2 py-0.5 rounded-full">{{ $mkPil->sks }} SKS</span>
                                </div>
                                <h5 class="text-xs font-bold text-slate-800 line-clamp-1" title="{{ $mkPil->nama_mk }}">{{ $mkPil->nama_mk }}</h5>
                                <div class="flex items-center justify-between text-[10px] text-slate-500 mt-2 pt-2 border-t border-amber-200/50">
                                    <span>Teori: {{ $mkPil->sks_teori }} | Prk: {{ $mkPil->sks_praktik }}</span>
                                    <span class="font-semibold text-slate-600">SMT {{ $mkPil->smt }}</span>
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
                @endif
            </div>
            @endif

        </div>
    </div>
</x-app-layout>