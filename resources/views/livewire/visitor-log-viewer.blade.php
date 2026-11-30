<div wire:poll.15s>
    @auth
        <x-slot name="header">
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
                <div>
                    <h2 class="font-bold text-xl text-slate-900 leading-tight">Catatan Pengunjung Website</h2>
                    <p class="text-xs text-slate-500 mt-1">Rekap perangkat yang masuk ke website (tercatat 1x per session/storage browser).</p>
                </div>

                <form method="POST" action="{{ route('visitors.lock') }}">
                    @csrf
                    <button type="submit" class="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-lg bg-slate-900 hover:bg-slate-800 text-white text-xs font-semibold transition">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                        </svg>
                        Kunci Halaman
                    </button>
                </form>
            </div>
        </x-slot>
    @else
        <header class="sticky top-0 z-40 bg-white/95 backdrop-blur border-b border-slate-200">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-3 flex items-center justify-between gap-4">
                <a href="{{ url('/') }}" class="flex items-center gap-2.5">
                    <div class="w-9 h-9 rounded-lg bg-indigo-600 flex items-center justify-center p-1">
                        <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-full h-full object-contain">
                    </div>
                    <div class="flex flex-col">
                        <span class="text-sm font-bold text-slate-900 leading-none">SIM<span class="text-indigo-600">POBE</span></span>
                        <span class="text-[10px] text-slate-500 font-medium mt-0.5">Catatan Pengunjung</span>
                    </div>
                </a>

                <div class="flex items-center gap-3">
                    <a href="{{ url('/') }}" class="text-xs font-semibold text-slate-600 hover:text-indigo-600 transition px-2 py-1.5">
                        Beranda
                    </a>
                    <a href="{{ route('login') }}" class="text-xs font-semibold text-slate-600 hover:text-indigo-600 transition px-2 py-1.5">
                        Masuk
                    </a>
                    <form method="POST" action="{{ route('visitors.lock') }}">
                        @csrf
                        <button type="submit" class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg bg-slate-900 hover:bg-slate-800 text-white text-xs font-semibold transition">
                            Kunci Halaman
                        </button>
                    </form>
                </div>
            </div>
        </header>
    @endauth

    <div class="py-6 bg-slate-50 min-h-screen">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-5">
            @guest
                <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-3">
                    <div>
                        <h1 class="text-xl font-bold text-slate-900">Catatan Pengunjung Website</h1>
                        <p class="text-xs text-slate-500 mt-0.5">Rekap perangkat yang masuk ke website (tercatat 1x per session/storage browser).</p>
                    </div>
                    <span class="text-[11px] font-semibold text-emerald-700 bg-emerald-50 border border-emerald-200 px-2.5 py-1 rounded-full">
                        Aktif &bull; 1x Per Device
                    </span>
                </div>
            @endguest

            {{-- Simple Summary Cards --}}
            <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
                <div class="bg-white rounded-xl p-4 border border-slate-200/80 shadow-sm">
                    <span class="text-[11px] font-semibold text-slate-400 uppercase tracking-wider">Total Pengunjung</span>
                    <div class="text-2xl font-extrabold text-slate-900 mt-1">{{ number_format($totalUniqueDevices) }}</div>
                </div>

                <div class="bg-white rounded-xl p-4 border border-slate-200/80 shadow-sm">
                    <span class="text-[11px] font-semibold text-slate-400 uppercase tracking-wider">Hari Ini</span>
                    <div class="text-2xl font-extrabold text-emerald-600 mt-1">{{ number_format($todayDevicesCount) }}</div>
                </div>

                <div class="bg-white rounded-xl p-4 border border-slate-200/80 shadow-sm">
                    <span class="text-[11px] font-semibold text-slate-400 uppercase tracking-wider">Login / Tamu</span>
                    <div class="text-2xl font-extrabold text-indigo-600 mt-1">
                        {{ number_format($identifiedUsersCount) }}
                        <span class="text-sm font-semibold text-slate-400">/ {{ number_format($guestDevicesCount) }}</span>
                    </div>
                </div>

                <div class="bg-white rounded-xl p-4 border border-slate-200/80 shadow-sm">
                    <span class="text-[11px] font-semibold text-slate-400 uppercase tracking-wider">Desktop / Mobile</span>
                    <div class="text-2xl font-extrabold text-slate-900 mt-1">
                        {{ number_format($desktopDevicesCount) }}
                        <span class="text-sm font-semibold text-slate-400">/ {{ number_format($mobileDevicesCount) }}</span>
                    </div>
                </div>
            </div>

            {{-- Filter & Table Card --}}
            <div class="bg-white rounded-xl border border-slate-200/80 shadow-sm p-5 space-y-4">
                <div class="flex flex-col gap-3">
                    <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-2">
                        <div class="flex items-center gap-2">
                            <h3 class="text-sm font-bold text-slate-900">Daftar Perangkat Pengunjung Global</h3>
                            <span class="text-xs font-semibold text-slate-500 bg-slate-100 px-2 py-0.5 rounded-full">
                                {{ number_format($visitors->total()) }}
                            </span>
                        </div>

                        @if ($hasActiveFilters)
                            <button
                                type="button"
                                wire:click="resetFilters"
                                class="text-xs font-semibold text-indigo-600 hover:text-indigo-700 transition"
                            >
                                Reset Filter
                            </button>
                        @endif
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-6 gap-2.5">
                        <div class="relative lg:col-span-2">
                            <input
                                type="text"
                                wire:model.live.debounce.300ms="search"
                                placeholder="Cari nama, IP, browser, URL..."
                                class="w-full text-xs rounded-lg border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 pl-8 pr-3 py-2 bg-slate-50"
                            >
                            <svg class="w-4 h-4 text-slate-400 absolute left-2.5 top-2.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                            </svg>
                        </div>

                        <div class="flex items-center gap-1.5">
                            <label for="dateFrom" class="text-[11px] font-semibold text-slate-500 shrink-0">Dari</label>
                            <input
                                id="dateFrom"
                                type="date"
                                wire:model.live="dateFrom"
                                aria-label="Dari tanggal"
                                class="w-full text-xs rounded-lg border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-2.5 bg-slate-50"
                            >
                        </div>

                        <div class="flex items-center gap-1.5">
                            <label for="dateTo" class="text-[11px] font-semibold text-slate-500 shrink-0">Sampai</label>
                            <input
                                id="dateTo"
                                type="date"
                                wire:model.live="dateTo"
                                aria-label="Sampai tanggal"
                                class="w-full text-xs rounded-lg border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-2.5 bg-slate-50"
                            >
                        </div>

                        <select wire:model.live="userType" aria-label="Filter tipe pengunjung" class="w-full text-xs rounded-lg border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-2.5 bg-slate-50">
                            <option value="">Semua Pengunjung</option>
                            <option value="logged_in">Sudah Login</option>
                            <option value="guest">Tamu / Guest</option>
                        </select>

                        <div class="flex items-center gap-2">
                            <select wire:model.live="deviceType" aria-label="Filter jenis perangkat" class="w-full text-xs rounded-lg border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-2.5 bg-slate-50">
                                <option value="">Semua Perangkat</option>
                                <option value="Desktop">Desktop</option>
                                <option value="Mobile">Mobile</option>
                                <option value="Tablet">Tablet</option>
                                <option value="Bot">Bot</option>
                            </select>

                            <select wire:model.live="perPage" aria-label="Jumlah baris per halaman" class="w-24 shrink-0 text-xs rounded-lg border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-2 bg-slate-50">
                                <option value="15">15</option>
                                <option value="25">25</option>
                                <option value="50">50</option>
                                <option value="100">100</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="overflow-x-auto border border-slate-200/80 rounded-lg">
                    <table class="w-full text-xs text-left border-collapse">
                        <thead class="bg-slate-50 text-slate-500 uppercase font-semibold border-b border-slate-200">
                            <tr>
                                <th class="px-4 py-3 w-12">No</th>
                                <th class="px-4 py-3">Pengunjung</th>
                                <th class="px-4 py-3">Perangkat</th>
                                <th class="px-4 py-3">IP</th>
                                <th class="px-4 py-3">Halaman Masuk</th>
                                <th class="px-4 py-3 text-right">Waktu</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 bg-white">
                            @forelse ($visitors as $index => $visitor)
                                <tr wire:key="visitor-{{ $visitor->id }}" class="hover:bg-slate-50/70 transition-colors">
                                    <td class="px-4 py-3 text-slate-400 font-medium">
                                        {{ ($visitors->firstItem() ?? 1) + $index }}
                                    </td>
                                    <td class="px-4 py-3">
                                        <div class="flex items-center gap-2 flex-wrap">
                                            <span class="font-semibold text-slate-900">{{ $visitor->user_name ?? 'Tamu / Guest' }}</span>
                                            <span class="text-[10px] px-1.5 py-0.5 rounded font-semibold {{ $visitor->user_id ? 'bg-indigo-50 text-indigo-700' : 'bg-amber-50 text-amber-700' }}">
                                                {{ ucfirst($visitor->user_role ?? ($visitor->user_id ? 'User' : 'Guest')) }}
                                            </span>
                                        </div>
                                        @if ($visitor->prodi)
                                            <div class="text-[11px] text-slate-500 mt-0.5">{{ $visitor->prodi }}</div>
                                        @endif
                                    </td>
                                    <td class="px-4 py-3">
                                        <div class="flex items-center gap-1.5 flex-wrap">
                                            <span class="px-1.5 py-0.5 rounded text-[10px] font-semibold {{ $visitor->device_type === 'Mobile' || $visitor->device_type === 'Tablet' ? 'bg-emerald-50 text-emerald-700' : ($visitor->device_type === 'Bot' ? 'bg-slate-100 text-slate-600' : 'bg-blue-50 text-blue-700') }}">
                                                {{ $visitor->device_type }}
                                            </span>
                                            <span class="font-medium text-slate-800">
                                                {{ $visitor->browser ?? 'Lainnya' }} &bull; {{ $visitor->platform ?? 'Lainnya' }}
                                            </span>
                                        </div>
                                        <div class="max-w-xs truncate text-[10px] text-slate-400 mt-0.5" title="{{ $visitor->user_agent }}">
                                            {{ $visitor->user_agent ?: '-' }}
                                        </div>
                                    </td>
                                    <td class="px-4 py-3 font-mono text-[11px] text-slate-700">
                                        {{ $visitor->ip_address ?: '-' }}
                                    </td>
                                    <td class="px-4 py-3">
                                        <div class="max-w-xs truncate text-slate-700" title="{{ $visitor->first_url }}">
                                            {{ $visitor->first_url ?: '-' }}
                                        </div>
                                    </td>
                                    <td class="px-4 py-3 text-right whitespace-nowrap">
                                        @if ($visitor->first_visited_at)
                                            <div class="font-semibold text-slate-800">
                                                {{ $visitor->first_visited_at->timezone('Asia/Jakarta')->translatedFormat('d M Y') }}
                                            </div>
                                            <div class="text-[10px] text-slate-500">
                                                {{ $visitor->first_visited_at->timezone('Asia/Jakarta')->format('H:i:s') }} WIB
                                            </div>
                                        @else
                                            <span class="text-slate-400">-</span>
                                        @endif
                                    </td>
                                </tr>
                            @empty
                                <tr>
                                    <td colspan="6" class="px-6 py-10 text-center text-slate-400">
                                        Belum ada data pengunjung yang sesuai dengan filter.
                                    </td>
                                </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>

                @if ($visitors->hasPages())
                    <div class="pt-1">
                        {{ $visitors->links() }}
                    </div>
                @endif
            </div>
        </div>
    </div>
</div>
