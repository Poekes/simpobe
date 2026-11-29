<div wire:poll.5s>
    <x-slot name="header">
        <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
            <div>
                <h2 class="font-bold text-2xl text-slate-800 leading-tight flex items-center gap-2">
                    <svg class="w-7 h-7 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
                    </svg>
                    Statistik Pengunjung & Log Akses Realtime
                </h2>
                <p class="text-sm text-slate-500 mt-1">Pantau aktivitas sesi user, statistik traffic per Prodi, Dosen teraktif, dan grafik tren secara langsung.</p>
            </div>
            <div class="flex items-center gap-2 bg-emerald-50 text-emerald-700 border border-emerald-200 px-3 py-1.5 rounded-full text-xs font-semibold shadow-sm">
                <span class="relative flex h-2.5 w-2.5">
                  <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75"></span>
                  <span class="relative inline-flex rounded-full h-2.5 w-2.5 bg-emerald-500"></span>
                </span>
                Live Realtime Polling (5s)
            </div>
        </div>
    </x-slot>

    <div class="py-8 bg-slate-50 min-h-screen">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8 space-y-8">
            
            {{-- Top KPI Cards --}}
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-5">
                {{-- Card 1: Online Realtime --}}
                <div class="bg-gradient-to-br from-slate-900 via-indigo-950 to-slate-900 text-white rounded-2xl p-5 shadow-lg relative overflow-hidden">
                    <div class="absolute -right-6 -bottom-6 w-24 h-24 bg-emerald-500/10 rounded-full blur-2xl"></div>
                    <div class="flex justify-between items-start">
                        <div>
                            <span class="text-xs font-semibold text-emerald-400 uppercase tracking-wider">Pengunjung Online (&lt; 5 Min)</span>
                            <div class="text-3xl font-extrabold mt-2 flex items-center gap-2">
                                {{ number_format($onlineRealtimeCount) }}
                                <span class="text-xs font-medium bg-emerald-500/20 text-emerald-300 px-2 py-0.5 rounded-full border border-emerald-500/30 flex items-center gap-1">
                                    <span class="w-1.5 h-1.5 rounded-full bg-emerald-400"></span> Aktif
                                </span>
                            </div>
                        </div>
                        <div class="p-3 bg-emerald-500/20 rounded-xl text-emerald-400 border border-emerald-500/30">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-300 flex items-center justify-between border-t border-slate-800 pt-3">
                        <span>User Login Aktif: <strong>{{ $uniqueUsersOnline }}</strong></span>
                        <span>Update: {{ now()->timezone('Asia/Jakarta')->format('H:i:s') }} WIB</span>
                    </div>
                </div>

                {{-- Card 2: Pengunjung Hari Ini (24 Jam) --}}
                <div class="bg-white rounded-2xl p-5 shadow-sm border border-slate-200/80">
                    <div class="flex justify-between items-start">
                        <div>
                            <span class="text-xs font-bold text-slate-400 uppercase tracking-wider">Sesi 24 Jam Terakhir</span>
                            <div class="text-3xl font-extrabold text-slate-800 mt-2">
                                {{ number_format($todayCount) }}
                            </div>
                        </div>
                        <div class="p-3 bg-indigo-50 text-indigo-600 rounded-xl">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-500 border-t border-slate-100 pt-3 flex justify-between">
                        <span>Total Sesi Aktif</span>
                        <span class="font-bold text-slate-700">{{ number_format($totalSessions) }} Sesi</span>
                    </div>
                </div>

                {{-- Card 3: Prodi Paling Aktif --}}
                <div class="bg-white rounded-2xl p-5 shadow-sm border border-slate-200/80">
                    <div class="flex justify-between items-start">
                        <div>
                            <span class="text-xs font-bold text-slate-400 uppercase tracking-wider">Prodi Teraktif</span>
                            <div class="text-lg font-bold text-indigo-700 mt-2 truncate max-w-[180px]" title="{{ $prodiStats[0]['name'] ?? '-' }}">
                                {{ $prodiStats[0]['name'] ?? '-' }}
                            </div>
                        </div>
                        <div class="p-3 bg-purple-50 text-purple-600 rounded-xl">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5m0 0h5m0 0v-5a2 2 0 012-2h2a2 2 0 012 2v5"/>
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-500 border-t border-slate-100 pt-3 flex justify-between">
                        <span>Online: <strong class="text-emerald-600">{{ $prodiStats[0]['online'] ?? 0 }}</strong></span>
                        <span>Akses: <strong class="text-indigo-600">{{ number_format($prodiStats[0]['total_all'] ?? 0) }}</strong></span>
                    </div>
                </div>

                {{-- Card 4: Pengunjung Tamu / Guest --}}
                <div class="bg-white rounded-2xl p-5 shadow-sm border border-slate-200/80">
                    <div class="flex justify-between items-start">
                        <div>
                            <span class="text-xs font-bold text-slate-400 uppercase tracking-wider">Pengunjung Tamu / Public</span>
                            <div class="text-3xl font-extrabold text-amber-600 mt-2">
                                {{ number_format($guestStats['online']) }}
                                <span class="text-xs font-medium text-slate-400">online</span>
                            </div>
                        </div>
                        <div class="p-3 bg-amber-50 text-amber-600 rounded-xl">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-500 border-t border-slate-100 pt-3 flex justify-between">
                        <span>Akses Tamu (Total)</span>
                        <span class="font-bold text-amber-700">{{ number_format($guestStats['total_all']) }}</span>
                    </div>
                </div>
            </div>

            {{-- SECTION: STATISTIK VISUAL BERBASIS GRAFIK (CHARTS) --}}
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
                
                {{-- Chart 1: Traffic Akses Per Prodi --}}
                <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 flex flex-col justify-between">
                    <div class="flex items-center justify-between border-b border-slate-100 pb-4 mb-4">
                        <div>
                            <h3 class="font-bold text-base text-slate-800 flex items-center gap-2">
                                <svg class="w-5 h-5 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
                                </svg>
                                Traffic Akses Per Program Studi
                            </h3>
                            <p class="text-xs text-slate-500 mt-0.5">Perbandingan frekuensi akses pengguna berdasarkan Prodi origin.</p>
                        </div>
                        <span class="text-[10px] font-bold uppercase bg-indigo-50 text-indigo-600 px-2.5 py-1 rounded-full border border-indigo-100">
                            Grafik Akses
                        </span>
                    </div>
                    <div class="relative w-full h-72">
                        <canvas id="chartTrafficProdi"></canvas>
                    </div>
                </div>

                {{-- Chart 2: Top Dosen / User Teraktif --}}
                <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 flex flex-col justify-between">
                    <div class="flex items-center justify-between border-b border-slate-100 pb-4 mb-4">
                        <div>
                            <h3 class="font-bold text-base text-slate-800 flex items-center gap-2">
                                <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                                </svg>
                                Dosen & User Paling Sering Akses
                            </h3>
                            <p class="text-xs text-slate-500 mt-0.5">Top dosen dan penggunanya dengan tingkat aktivitas sistem tertinggi.</p>
                        </div>
                        <span class="text-[10px] font-bold uppercase bg-purple-50 text-purple-600 px-2.5 py-1 rounded-full border border-purple-100">
                            Top Active Dosen
                        </span>
                    </div>
                    <div class="relative w-full h-72">
                        <canvas id="chartTopDosen"></canvas>
                    </div>
                </div>

                {{-- Chart 3: Jumlah Akses Harian --}}
                <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 flex flex-col justify-between">
                    <div class="flex items-center justify-between border-b border-slate-100 pb-4 mb-4">
                        <div>
                            <h3 class="font-bold text-base text-slate-800 flex items-center gap-2">
                                <svg class="w-5 h-5 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 12l3-3 3 3 4-4M8 21l4-4 4 4M3 4h18M4 4h16v12a1 1 0 01-1 1H5a1 1 0 01-1-1V4z"/>
                                </svg>
                                Tren Jumlah Akses Harian (7 Hari Terakhir)
                            </h3>
                            <p class="text-xs text-slate-500 mt-0.5">Grafik dinamika pertumbuhan aktivitas pengunjung per hari.</p>
                        </div>
                        <span class="text-[10px] font-bold uppercase bg-emerald-50 text-emerald-600 px-2.5 py-1 rounded-full border border-emerald-100">
                            Akses Harian
                        </span>
                    </div>
                    <div class="relative w-full h-72">
                        <canvas id="chartDailyTrend"></canvas>
                    </div>
                </div>

                {{-- Chart 4: Distribusi Perangkat & Browser --}}
                <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 flex flex-col justify-between">
                    <div class="flex items-center justify-between border-b border-slate-100 pb-4 mb-4">
                        <div>
                            <h3 class="font-bold text-base text-slate-800 flex items-center gap-2">
                                <svg class="w-5 h-5 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                                </svg>
                                Distribusi Perangkat & Browser
                            </h3>
                            <p class="text-xs text-slate-500 mt-0.5">Persentase akses berdasarkan jenis peramban web (browser).</p>
                        </div>
                        <span class="text-[10px] font-bold uppercase bg-amber-50 text-amber-600 px-2.5 py-1 rounded-full border border-amber-100">
                            Device Breakdown
                        </span>
                    </div>
                    <div class="relative w-full h-72">
                        <canvas id="chartDeviceBreakdown"></canvas>
                    </div>
                </div>

            </div>

            {{-- SECTION: STATISTIK PENGUNJUNG PER PRODI (GRID CARDS) --}}
            <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 space-y-6">
                <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-3 border-b border-slate-100 pb-4">
                    <div>
                        <h3 class="text-lg font-bold text-slate-800 flex items-center gap-2">
                            <svg class="w-5 h-5 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"/>
                            </svg>
                            Rincian Statistik Per Program Studi
                        </h3>
                        <p class="text-xs text-slate-500 mt-0.5">Distribusi sesi pengguna dan pengunjung online realtime berdasarkan Prodi.</p>
                    </div>
                    <span class="text-xs font-semibold bg-indigo-50 text-indigo-700 px-3 py-1 rounded-full border border-indigo-100">
                        Total {{ count($prodiStats) }} Program Studi
                    </span>
                </div>

                {{-- Prodi Grid Cards --}}
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                    @foreach($prodiStats as $stat)
                        @php
                            $maxAll = max(array_column($prodiStats, 'total_all')) ?: 1;
                            $percentage = round(($stat['total_all'] / $maxAll) * 100);
                        @endphp
                        <div class="border border-slate-200/80 rounded-xl p-4 bg-slate-50/50 hover:bg-white hover:border-indigo-200 transition-all shadow-none hover:shadow-md">
                            <div class="flex justify-between items-start mb-2">
                                <h4 class="font-bold text-sm text-slate-800 leading-snug truncate max-w-[200px]" title="{{ $stat['name'] }}">
                                    {{ $stat['name'] }}
                                </h4>
                                @if($stat['online'] > 0)
                                    <span class="bg-emerald-100 text-emerald-700 border border-emerald-200 text-[10px] font-extrabold px-2 py-0.5 rounded-full flex items-center gap-1">
                                        <span class="w-1.5 h-1.5 rounded-full bg-emerald-500 animate-pulse"></span>
                                        {{ $stat['online'] }} Online
                                    </span>
                                @else
                                    <span class="bg-slate-100 text-slate-400 text-[10px] font-semibold px-2 py-0.5 rounded-full">
                                        Offline
                                    </span>
                                @endif
                            </div>

                            <div class="space-y-2 mt-3">
                                <div class="w-full bg-slate-200 rounded-full h-2 overflow-hidden">
                                    <div class="bg-gradient-to-r from-indigo-500 to-purple-600 h-2 rounded-full transition-all duration-500" style="width: {{ max($percentage, 5) }}%"></div>
                                </div>

                                <div class="grid grid-cols-2 text-xs gap-2 pt-1">
                                    <div class="bg-white border border-slate-100 rounded-lg p-2 text-center">
                                        <span class="text-[10px] text-slate-400 uppercase font-bold block">Total Akses</span>
                                        <span class="font-extrabold text-slate-800 text-sm">{{ number_format($stat['total_all']) }}</span>
                                    </div>
                                    <div class="bg-white border border-slate-100 rounded-lg p-2 text-center">
                                        <span class="text-[10px] text-slate-400 uppercase font-bold block">User Unik</span>
                                        <span class="font-extrabold text-indigo-600 text-sm">{{ number_format($stat['users_count']) }}</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>
            </div>

            {{-- SECTION: TABEL LOG AKSES USER REALTIME --}}
            <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 space-y-6">
                
                {{-- Table Controls & Filter --}}
                <div class="flex flex-col md:flex-row justify-between items-stretch md:items-center gap-4">
                    <div>
                        <h3 class="text-lg font-bold text-slate-800">Rincian Log Akses Realtime</h3>
                        <p class="text-xs text-slate-500">100 Aktivitas Pengunjung Terbaru (Auto-refresh realtime).</p>
                    </div>

                    <div class="flex flex-col sm:flex-row items-center gap-3">
                        {{-- Filter Prodi --}}
                        <select wire:model.live="selectedProdi" class="w-full sm:w-auto text-xs rounded-xl border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-3 bg-slate-50 font-medium">
                            <option value="">Semua Prodi / Tamu</option>
                            <option value="Guest">Tamu / Guest (Belum Login)</option>
                            <option value="Lainnya">Lainnya / Non-Dosen</option>
                            <hr>
                            @foreach($prodiList as $p)
                                <option value="{{ $p }}">{{ $p }}</option>
                            @endforeach
                        </select>

                        {{-- Search Input --}}
                        <div class="relative w-full sm:w-64">
                            <input type="text" wire:model.live.debounce.300ms="search" placeholder="Cari user, IP, prodi..." 
                                   class="w-full text-xs rounded-xl border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 pl-8 pr-3 py-2 bg-slate-50">
                            <svg class="w-4 h-4 text-slate-400 absolute left-2.5 top-2.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                            </svg>
                        </div>
                    </div>
                </div>

                {{-- Table Container --}}
                <div class="overflow-hidden border border-slate-200/80 rounded-xl shadow-sm">
                    <div class="overflow-x-auto">
                        <table class="w-full text-xs text-left border-collapse">
                            <thead class="bg-slate-50 text-slate-500 uppercase font-bold border-b border-slate-200">
                                <tr>
                                    <th class="px-5 py-3.5">User & Asal Prodi</th>
                                    <th class="px-5 py-3.5">Status Session</th>
                                    <th class="px-5 py-3.5">Alamat IP</th>
                                    <th class="px-5 py-3.5">Perangkat & Browser</th>
                                    <th class="px-5 py-3.5 text-right">Aktivitas Terakhir</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 bg-white">
                                @forelse($sessions as $session)
                                    @php
                                        $isOnline = (now()->timestamp - $session->last_activity) <= 300; // <= 5 min
                                        $userProdi = $session->user?->profil?->prodi ?? $session->user?->dosenProfil?->prodi;
                                        $userRole = $session->user?->role ?? ($session->user ? 'User' : 'Guest');
                                    @endphp
                                    <tr class="hover:bg-slate-50/80 transition-colors">
                                        <td class="px-5 py-3.5">
                                            <div class="flex items-center gap-3">
                                                <img class="h-9 w-9 rounded-full object-cover border border-slate-200 shadow-sm flex-shrink-0" 
                                                     src="{{ $session->user ? $session->user->profile_photo_url : 'https://ui-avatars.com/api/?name=Guest&color=7F9CF5&background=EBF4FF' }}" 
                                                     alt="">
                                                <div>
                                                    <div class="font-bold text-slate-800 text-xs flex items-center gap-1.5">
                                                        {{ $session->user->name ?? 'Guest / Visitor' }}
                                                        @if($session->user)
                                                            <span class="text-[10px] px-1.5 py-0.2 bg-slate-100 text-slate-600 font-semibold rounded border border-slate-200">
                                                                {{ ucfirst($userRole) }}
                                                            </span>
                                                        @endif
                                                    </div>
                                                    <div class="text-[11px] text-slate-400 mt-0.5">
                                                        @if($userProdi)
                                                            <span class="inline-flex items-center text-indigo-600 font-semibold">
                                                                {{ $userProdi }}
                                                            </span>
                                                        @elseif($session->user)
                                                            <span class="text-slate-400 italic">User (Tanpa Prodi)</span>
                                                        @else
                                                            <span class="text-amber-600 font-medium">Pengunjung Tamu</span>
                                                        @endif
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="px-5 py-3.5">
                                            @if($isOnline)
                                                <span class="bg-emerald-100 text-emerald-700 border border-emerald-200 px-2.5 py-1 rounded-full font-extrabold text-[10px] inline-flex items-center gap-1.5 shadow-sm">
                                                    <span class="w-1.5 h-1.5 rounded-full bg-emerald-500 animate-pulse"></span>
                                                    Online
                                                </span>
                                            @else
                                                <span class="bg-slate-100 text-slate-400 px-2.5 py-1 rounded-full font-semibold text-[10px] inline-flex items-center gap-1">
                                                    Idle / Off
                                                </span>
                                            @endif
                                        </td>
                                        <td class="px-5 py-3.5">
                                            <span class="font-mono text-[11px] bg-slate-100 text-slate-700 px-2 py-1 rounded border border-slate-200/80">
                                                {{ $session->ip_address }}
                                            </span>
                                        </td>
                                        <td class="px-5 py-3.5 text-slate-600">
                                            <div class="font-medium text-slate-700 text-xs">
                                                {{ $this->getDeviceName($session->user_agent) }}
                                            </div>
                                            <div class="max-w-xs truncate text-[10px] text-slate-400 mt-0.5" title="{{ $session->user_agent }}">
                                                {{ $session->user_agent }}
                                            </div>
                                        </td>
                                        <td class="px-5 py-3.5 text-right whitespace-nowrap">
                                            <div class="font-bold text-slate-800">
                                                {{ \Carbon\Carbon::createFromTimestamp($session->last_activity)->timezone('Asia/Jakarta')->translatedFormat('d M Y') }}
                                            </div>
                                            <div class="text-[10px] text-indigo-600 font-semibold uppercase tracking-tight">
                                                {{ \Carbon\Carbon::createFromTimestamp($session->last_activity)->timezone('Asia/Jakarta')->format('H:i:s') }} WIB
                                                <span class="text-slate-400 font-normal">({{ \Carbon\Carbon::createFromTimestamp($session->last_activity)->diffForHumans() }})</span>
                                            </div>
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="5" class="px-6 py-12 text-center text-slate-400 italic">
                                            Tidak ada data log sesi yang sesuai dengan kriteria pencarian.
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="flex justify-between items-center text-[10px] text-slate-400 font-bold uppercase tracking-widest pt-2">
                    <span>Sistem Tracking Realtime SIMPOBE</span>
                    <span>Diperbarui: {{ now()->timezone('Asia/Jakarta')->format('H:i:s') }} WIB</span>
                </div>
            </div>

        </div>
    </div>
</div>

{{-- Chart.js CDN & Rendering Script --}}
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    let chartProdiInstance = null;
    let chartDosenInstance = null;
    let chartDailyInstance = null;
    let chartDeviceInstance = null;

    function renderSessionCharts() {
        if (typeof Chart === 'undefined') return;

        const prodiLabels = @json($chartProdiLabels);
        const prodiValues = @json($chartProdiValues);

        const dosenLabels = @json($chartDosenLabels);
        const dosenValues = @json($chartDosenValues);

        const dailyLabels = @json($chartDailyLabels);
        const dailyValues = @json($chartDailyValues);

        const deviceLabels = @json($chartDeviceLabels);
        const deviceValues = @json($chartDeviceValues);

        // 1. Chart Traffic Prodi
        const ctxProdi = document.getElementById('chartTrafficProdi');
        if (ctxProdi) {
            if (chartProdiInstance) chartProdiInstance.destroy();
            chartProdiInstance = new Chart(ctxProdi, {
                type: 'bar',
                data: {
                    labels: prodiLabels,
                    datasets: [{
                        label: 'Total Akses Sesi',
                        data: prodiValues,
                        backgroundColor: 'rgba(99, 102, 241, 0.8)',
                        borderColor: 'rgb(79, 70, 229)',
                        borderWidth: 1.5,
                        borderRadius: 6,
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        y: { beginAtZero: true, ticks: { precision: 0 } },
                        x: { ticks: { font: { size: 10 } } }
                    }
                }
            });
        }

        // 2. Chart Top Dosen
        const ctxDosen = document.getElementById('chartTopDosen');
        if (ctxDosen) {
            if (chartDosenInstance) chartDosenInstance.destroy();
            chartDosenInstance = new Chart(ctxDosen, {
                type: 'bar',
                data: {
                    labels: dosenLabels,
                    datasets: [{
                        label: 'Jumlah Akses',
                        data: dosenValues,
                        backgroundColor: 'rgba(168, 85, 247, 0.8)',
                        borderColor: 'rgb(147, 51, 234)',
                        borderWidth: 1.5,
                        borderRadius: 6,
                    }]
                },
                options: {
                    indexAxis: 'y',
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        x: { beginAtZero: true, ticks: { precision: 0 } },
                        y: { ticks: { font: { size: 10 } } }
                    }
                }
            });
        }

        // 3. Chart Akses Harian
        const ctxDaily = document.getElementById('chartDailyTrend');
        if (ctxDaily) {
            if (chartDailyInstance) chartDailyInstance.destroy();
            chartDailyInstance = new Chart(ctxDaily, {
                type: 'line',
                data: {
                    labels: dailyLabels,
                    datasets: [{
                        label: 'Pengunjung Harian',
                        data: dailyValues,
                        fill: true,
                        backgroundColor: 'rgba(16, 185, 129, 0.15)',
                        borderColor: 'rgb(16, 185, 129)',
                        borderWidth: 3,
                        tension: 0.35,
                        pointBackgroundColor: 'rgb(16, 185, 129)',
                        pointRadius: 4,
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false }
                    },
                    scales: {
                        y: { beginAtZero: true, ticks: { precision: 0 } }
                    }
                }
            });
        }

        // 4. Chart Device
        const ctxDevice = document.getElementById('chartDeviceBreakdown');
        if (ctxDevice) {
            if (chartDeviceInstance) chartDeviceInstance.destroy();
            chartDeviceInstance = new Chart(ctxDevice, {
                type: 'doughnut',
                data: {
                    labels: deviceLabels,
                    datasets: [{
                        data: deviceValues,
                        backgroundColor: [
                            'rgba(59, 130, 246, 0.85)',
                            'rgba(249, 115, 22, 0.85)',
                            'rgba(16, 185, 129, 0.85)',
                            'rgba(139, 92, 246, 0.85)',
                            'rgba(148, 163, 184, 0.85)'
                        ],
                        borderWidth: 2,
                        borderColor: '#ffffff',
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { position: 'bottom', labels: { font: { size: 11 } } }
                    }
                }
            });
        }
    }

    document.addEventListener('DOMContentLoaded', renderSessionCharts);
    document.addEventListener('livewire:navigated', renderSessionCharts);
    document.addEventListener('livewire:initialized', () => {
        Livewire.hook('commit', ({ component, commit, respond, succeed, fail }) => {
            succeed(() => {
                setTimeout(renderSessionCharts, 100);
            });
        });
    });
</script>