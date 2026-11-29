<div class="min-h-screen bg-slate-50 text-slate-800 font-sans pb-20">
    <!-- Top Header -->
    <header class="sticky top-0 z-40 backdrop-blur-md bg-white/90 border-b border-slate-200 shadow-sm">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-3.5 flex items-center justify-between">
            <div class="flex items-center gap-3">
                <a href="{{ url('/') }}" class="flex items-center gap-2 group">
                    <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-600 to-violet-600 flex items-center justify-center p-1 shadow-md shadow-indigo-600/20 group-hover:scale-105 transition-transform">
                        <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-full h-full object-contain">
                    </div>
                    <div class="w-10 h-10 flex items-center justify-center">
                        <img src="{{ \App\Models\SiteSetting::get()->university_logo ? asset('img/' . \App\Models\SiteSetting::get()->university_logo) : asset('img/logo.png') }}" alt="Logo Universitas" class="w-full h-full object-contain">
                    </div>
                    <div class="hidden sm:flex flex-col">
                        <span class="text-base font-bold text-slate-900 leading-tight">SIM<span class="text-indigo-600">POBE</span></span>
                        <span class="text-[10px] uppercase font-semibold text-slate-500 tracking-wider">Kurikulum OBE</span>
                    </div>
                </a>
            </div>

            <div class="flex items-center gap-3">
                @auth
                    <a href="{{ route('dashboard') }}" class="px-4 py-2 bg-indigo-600 hover:bg-indigo-700 text-white text-xs font-bold rounded-lg shadow-sm transition">
                        Dashboard
                    </a>
                @else
                    <a href="{{ route('login') }}" class="px-4 py-2 bg-slate-900 hover:bg-slate-800 text-white text-xs font-bold rounded-lg shadow-sm transition">
                        Masuk Sistem
                    </a>
                @endauth
            </div>
        </div>
    </header>

    <!-- Page Title & Filters Banner -->
    <div class="bg-gradient-to-b from-white to-slate-50 border-b border-slate-200/80">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
            <div class="flex flex-col md:flex-row md:items-center justify-between gap-6">
                <div>
                    <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight">
                        Informasi Kurikulum OBE
                    </h1>
                    <p class="text-sm text-slate-500 mt-1 max-w-xl">
                        Pilih Program Studi dan Kurikulum untuk melihat struktur profil lulusan, CPL, bahan kajian, mata kuliah, hingga pemetaan capaian pembelajaran.
                    </p>
                </div>

                <!-- Filter Card -->
                <div class="bg-white p-4 rounded-2xl border border-slate-200 shadow-sm flex flex-col sm:flex-row gap-4 min-w-[340px]">
                    <div class="flex-1">
                        <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1.5">Program Studi</label>
                        <select wire:model.live="prodiId" class="w-full text-sm font-semibold text-slate-800 bg-slate-50 border-slate-200 rounded-xl focus:ring-indigo-500 focus:border-indigo-500">
                            @foreach($prodis as $p)
                                <option value="{{ $p->id }}">{{ $p->nama_prodi }} ({{ $p->jenjang ?? 'S1' }})</option>
                            @endforeach
                        </select>
                    </div>

                    <div class="flex-1">
                        <label class="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-1.5">Kurikulum</label>
                        <select wire:model.live="kurikulumId" class="w-full text-sm font-semibold text-slate-800 bg-slate-50 border-slate-200 rounded-xl focus:ring-indigo-500 focus:border-indigo-500" @if($kurikulums->isEmpty()) disabled @endif>
                            @forelse($kurikulums as $k)
                                <option value="{{ $k->id }}">
                                    {{ $k->nama_kurikulum }} (Tahun {{ $k->tahun }}) @if($k->is_aktif) [Aktif] @endif
                                </option>
                            @empty
                                <option value="">Tidak ada kurikulum</option>
                            @endforelse
                        </select>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Main Content Container -->
    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-6">

        <!-- Non-Scrollable Responsive Wrapped Tab Container -->
        <div class="bg-white rounded-2xl border border-slate-200 shadow-sm p-3 mb-6">
            <div class="flex flex-wrap gap-2">
                @foreach($tabs as $key => $label)
                    <button wire:click="switchTab('{{ $key }}')"
                        class="px-3.5 py-2 rounded-xl text-xs font-bold transition-all duration-200 flex items-center gap-1.5 {{ $activeTab === $key ? 'bg-indigo-600 text-white shadow-md shadow-indigo-600/20 ring-2 ring-indigo-500/20' : 'bg-slate-100/90 text-slate-600 hover:bg-slate-200/80 hover:text-slate-900 border border-slate-200/60' }}">
                        @if($activeTab === $key)
                            <span class="w-1.5 h-1.5 rounded-full bg-white"></span>
                        @endif
                        <span>{{ $label }}</span>
                    </button>
                @endforeach
            </div>
        </div>

        <!-- Table Card Header & Live Search -->
        <div class="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
            <div class="p-5 border-b border-slate-200 flex flex-col sm:flex-row sm:items-center justify-between gap-4 bg-slate-50/50">
                <div>
                    <h2 class="text-lg font-bold text-slate-900 flex items-center gap-2">
                        <span>{{ $tabs[$activeTab] ?? 'Data Kurikulum' }}</span>
                        <span class="text-xs px-2.5 py-0.5 rounded-full bg-indigo-50 text-indigo-700 font-semibold border border-indigo-100">{{ $data->count() }} Record</span>
                    </h2>
                    <p class="text-xs text-slate-500 mt-0.5">
                        Menampilkan data untuk {{ $selectedProdi?->nama_prodi ?? 'Prodi' }}
                    </p>
                </div>

                <div class="relative min-w-[240px]">
                    <svg class="w-4 h-4 absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path></svg>
                    <input type="text" wire:model.live.debounce.300ms="search" placeholder="Cari data..." class="w-full text-xs font-medium pl-9 pr-4 py-2.5 bg-white border border-slate-200 rounded-xl focus:ring-indigo-500 focus:border-indigo-500">
                </div>
            </div>

            <!-- Table Body Views -->
            <div class="overflow-x-auto">
                @if($data->isEmpty())
                    <div class="p-12 text-center">
                        <div class="w-12 h-12 rounded-full bg-slate-100 flex items-center justify-center mx-auto mb-3 text-slate-400">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"></path></svg>
                        </div>
                        <h3 class="text-sm font-bold text-slate-800">Tidak ada data ditemukan</h3>
                        <p class="text-xs text-slate-500 mt-1">Data belum diinput atau tidak sesuai dengan kata kunci pencarian Anda.</p>
                    </div>
                @else

                    {{-- 1. TAB: Profil Lulusan --}}
                    @if($activeTab === 'pl')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode PL</th>
                                    <th class="py-3.5 px-4">Deskripsi Profil Lulusan</th>
                                    <th class="py-3.5 px-4 w-52">Profesi Target</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_pl }}</td>
                                        <td class="py-3.5 px-4 text-slate-800 leading-relaxed">{{ $item->deskripsi_pl }}</td>
                                        <td class="py-3.5 px-4 font-semibold text-slate-700">{{ $item->profesi ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 2. TAB: CPL Prodi --}}
                    @elseif($activeTab === 'cpl')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode CPL</th>
                                    <th class="py-3.5 px-4">Uraian Capaian Pembelajaran Lulusan (CPL)</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600 whitespace-nowrap">{{ $item->kode_cpl }}</td>
                                        <td class="py-3.5 px-4 text-slate-800 leading-relaxed">{{ $item->deskripsi_cpl }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 3. TAB: Pemetaan CPL - PL --}}
                    @elseif($activeTab === 'cpl-pl')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode CPL</th>
                                    <th class="py-3.5 px-4">Deskripsi CPL</th>
                                    <th class="py-3.5 px-4 w-28">Kode PL</th>
                                    <th class="py-3.5 px-4">Deskripsi / Profesi PL</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_cpl }}</td>
                                        <td class="py-3.5 px-4 text-slate-700">{{ $item->cpl?->deskripsi_cpl ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-violet-600">{{ $item->kode_pl }}</td>
                                        <td class="py-3.5 px-4 text-slate-700">{{ $item->pl?->profesi ?? $item->pl?->deskripsi_pl ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 4. TAB: Bahan Kajian (BK) --}}
                    @elseif($activeTab === 'bk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode BK</th>
                                    <th class="py-3.5 px-4">Nama Bahan Kajian</th>
                                    <th class="py-3.5 px-4">Knowledge Area</th>
                                    <th class="py-3.5 px-4">Deskripsi</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-amber-600">{{ $item->kode_bk }}</td>
                                        <td class="py-3.5 px-4 font-bold text-slate-900">{{ $item->bahan_kajian }}</td>
                                        <td class="py-3.5 px-4 text-slate-600">{{ $item->knowledge_area ?? '-' }}</td>
                                        <td class="py-3.5 px-4 text-slate-600 max-w-md">{{ $item->deskripsi ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 5. TAB: Pemetaan CPL - BK --}}
                    @elseif($activeTab === 'cpl-bk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode CPL</th>
                                    <th class="py-3.5 px-4">Deskripsi CPL</th>
                                    <th class="py-3.5 px-4 w-28">Kode BK</th>
                                    <th class="py-3.5 px-4">Nama Bahan Kajian</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_cpl }}</td>
                                        <td class="py-3.5 px-4 text-slate-700">{{ $item->cpl?->deskripsi_cpl ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-amber-600">{{ $item->kode_bk }}</td>
                                        <td class="py-3.5 px-4 text-slate-900 font-semibold">{{ $item->bahanKajian?->bahan_kajian ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 6. TAB: Mata Kuliah --}}
                    @elseif($activeTab === 'mata-kuliah')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-24">Kode MK</th>
                                    <th class="py-3.5 px-4">Nama Mata Kuliah</th>
                                    <th class="py-3.5 px-4 text-center">SKS</th>
                                    <th class="py-3.5 px-4 text-center">Teori / Praktik</th>
                                    <th class="py-3.5 px-4 text-center">Semester</th>
                                    <th class="py-3.5 px-4 text-center">Jenis</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_mk }}</td>
                                        <td class="py-3.5 px-4 font-bold text-slate-900">{{ $item->nama_mk }}</td>
                                        <td class="py-3.5 px-4 text-center font-extrabold text-indigo-700">{{ $item->sks }}</td>
                                        <td class="py-3.5 px-4 text-center text-slate-600">{{ $item->sks_teori }} / {{ $item->sks_praktik }}</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-800">SMT {{ $item->smt }}</td>
                                        <td class="py-3.5 px-4 text-center">
                                            @if($item->is_pilihan)
                                                <span class="px-2 py-0.5 rounded-full text-[10px] font-bold bg-amber-100 text-amber-800">Pilihan</span>
                                            @else
                                                <span class="px-2 py-0.5 rounded-full text-[10px] font-bold bg-slate-100 text-slate-700">Wajib</span>
                                            @endif
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 7. TAB: Pemetaan BK - MK --}}
                    @elseif($activeTab === 'bk-mk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode BK</th>
                                    <th class="py-3.5 px-4">Nama Bahan Kajian</th>
                                    <th class="py-3.5 px-4 w-28">Kode MK</th>
                                    <th class="py-3.5 px-4">Nama Mata Kuliah</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-amber-600">{{ $item->kode_bk }}</td>
                                        <td class="py-3.5 px-4 font-semibold text-slate-900">{{ $item->bahanKajian?->bahan_kajian ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_mk }}</td>
                                        <td class="py-3.5 px-4 font-semibold text-slate-800">{{ $item->mataKuliah?->nama_mk ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 8. TAB: Pemetaan CPL - MK --}}
                    @elseif($activeTab === 'cpl-mk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode CPL</th>
                                    <th class="py-3.5 px-4">Deskripsi CPL</th>
                                    <th class="py-3.5 px-4 w-28">Kode MK</th>
                                    <th class="py-3.5 px-4">Nama Mata Kuliah</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_cpl }}</td>
                                        <td class="py-3.5 px-4 text-slate-700">{{ $item->cpl?->deskripsi_cpl ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-emerald-600">{{ $item->kode_mk }}</td>
                                        <td class="py-3.5 px-4 font-semibold text-slate-900">{{ $item->mataKuliah?->nama_mk ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 9. TAB: Pemetaan CPL & BK - MK --}}
                    @elseif($activeTab === 'cplbk-mk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode CPL</th>
                                    <th class="py-3.5 px-4 w-28">Kode BK</th>
                                    <th class="py-3.5 px-4">Nama Bahan Kajian</th>
                                    <th class="py-3.5 px-4 w-28">Kode MK</th>
                                    <th class="py-3.5 px-4">Nama Mata Kuliah</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_cpl }}</td>
                                        <td class="py-3.5 px-4 font-bold text-amber-600">{{ $item->kode_bk }}</td>
                                        <td class="py-3.5 px-4 text-slate-700">{{ $item->bahanKajian?->bahan_kajian ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-emerald-600">{{ $item->kode_mk }}</td>
                                        <td class="py-3.5 px-4 font-semibold text-slate-900">{{ $item->mataKuliah?->nama_mk ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 10. TAB: CPMK --}}
                    @elseif($activeTab === 'cpmk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-32">Kode CPMK</th>
                                    <th class="py-3.5 px-4">Deskripsi Capaian Pembelajaran Mata Kuliah (CPMK)</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-emerald-600 whitespace-nowrap">{{ $item->kode_cpmk }}</td>
                                        <td class="py-3.5 px-4 text-slate-800 leading-relaxed">{{ $item->deskripsi_cpmk }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 11. TAB: Sub CPMK --}}
                    @elseif($activeTab === 'sub-cpmk')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-36">Kode Sub-CPMK</th>
                                    <th class="py-3.5 px-4">Uraian Sub-CPMK</th>
                                    <th class="py-3.5 px-4">Materi Pembelajaran</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-teal-600 whitespace-nowrap">{{ $item->kode_sub_cpmk }}</td>
                                        <td class="py-3.5 px-4 text-slate-800 leading-relaxed">{{ $item->uraian_sub_cpmk }}</td>
                                        <td class="py-3.5 px-4 text-slate-600">{{ $item->materi_pembelajaran ?? '-' }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 12. TAB: Relasi Capaian --}}
                    @elseif($activeTab === 'relasi')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode MK</th>
                                    <th class="py-3.5 px-4">Mata Kuliah</th>
                                    <th class="py-3.5 px-4 w-24">CPL</th>
                                    <th class="py-3.5 px-4 w-28">CPMK</th>
                                    <th class="py-3.5 px-4 w-32">Sub-CPMK</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_mk }}</td>
                                        <td class="py-3.5 px-4 font-bold text-slate-900">{{ $item->mataKuliah?->nama_mk ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-violet-600">{{ $item->kode_cpl }}</td>
                                        <td class="py-3.5 px-4 font-bold text-emerald-600">{{ $item->kode_cpmk }}</td>
                                        <td class="py-3.5 px-4 font-bold text-teal-600">{{ $item->kode_sub_cpmk }}</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    {{-- 13. TAB: Metode Penilaian --}}
                    @elseif($activeTab === 'metodepenilaian')
                        <table class="w-full text-left border-collapse">
                            <thead class="bg-slate-50 text-[11px] font-bold text-slate-500 uppercase tracking-wider border-b border-slate-200">
                                <tr>
                                    <th class="py-3.5 px-4 w-28">Kode MK</th>
                                    <th class="py-3.5 px-4">Mata Kuliah</th>
                                    <th class="py-3.5 px-4 w-28">CPMK</th>
                                    <th class="py-3.5 px-4 text-center">Hadir</th>
                                    <th class="py-3.5 px-4 text-center">Tugas</th>
                                    <th class="py-3.5 px-4 text-center">Quiz</th>
                                    <th class="py-3.5 px-4 text-center">UTS</th>
                                    <th class="py-3.5 px-4 text-center">UAS</th>
                                    <th class="py-3.5 px-4 text-center">Praktik</th>
                                    <th class="py-3.5 px-4 text-center">MBKM</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 text-xs font-medium text-slate-700">
                                @foreach($data as $item)
                                    <tr class="hover:bg-slate-50/80 transition">
                                        <td class="py-3.5 px-4 font-bold text-indigo-600">{{ $item->kode_mk }}</td>
                                        <td class="py-3.5 px-4 font-semibold text-slate-900">{{ $item->mataKuliah?->nama_mk ?? '-' }}</td>
                                        <td class="py-3.5 px-4 font-bold text-emerald-600">{{ $item->kode_cpmk }}</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->kehadiran ?? 0 }}%</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->tugas ?? 0 }}%</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->quiz ?? 0 }}%</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->uts ?? 0 }}%</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->uas ?? 0 }}%</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->praktik ?? 0 }}%</td>
                                        <td class="py-3.5 px-4 text-center font-semibold text-slate-700">{{ $item->mbkm ?? 0 }}%</td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    @endif
                @endif
            </div>
        </div>
    </main>
</div>
