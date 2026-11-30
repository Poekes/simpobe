<div wire:poll.15s>
    @auth
        <x-slot name="header">
            <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
                <div>
                    <h2 class="font-bold text-2xl text-slate-800 leading-tight flex items-center gap-2">
                        <svg class="w-7 h-7 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z" />
                        </svg>
                        Catatan Pengunjung Global Website
                    </h2>
                    <p class="text-sm text-slate-500 mt-1">Rekap seluruh pengunjung yang masuk ke website SIMPOBE, tercatat 1x per perangkat.</p>
                </div>

                <div class="flex items-center gap-3">
                    <span class="inline-flex items-center gap-2 bg-emerald-50 text-emerald-700 border border-emerald-200 px-3 py-1.5 rounded-full text-xs font-semibold shadow-sm">
                        <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
                        1x Per Device
                    </span>

                    <form method="POST" action="{{ route('visitors.lock') }}">
                        @csrf
                        <button type="submit" class="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-slate-900 hover:bg-slate-800 text-white text-xs font-bold transition shadow-sm">
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                            </svg>
                            Kunci Halaman
                        </button>
                    </form>
                </div>
            </div>
        </x-slot>
    @else
        <header class="sticky top-0 z-40 backdrop-blur-md bg-white/90 border-b border-slate-200 shadow-sm">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-3.5 flex items-center justify-between gap-4">
                <a href="{{ url('/') }}" class="flex items-center gap-3">
                    <div class="flex items-center gap-2">
                        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-600 to-violet-600 flex items-center justify-center p-1 shadow-md shadow-indigo-600/20">
                            <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-full h-full object-contain">
                        </div>
                        <div class="w-10 h-10 flex items-center justify-center">
                            <img src="{{ \App\Models\SiteSetting::get()->university_logo ? asset('img/' . \App\Models\SiteSetting::get()->university_logo) : asset('img/logo.png') }}" alt="Logo Universitas" class="w-full h-full object-contain">
                        </div>
                    </div>
                    <div class="hidden sm:flex flex-col">
                        <span class="text-base font-bold text-slate-900 leading-tight">SIM<span class="text-indigo-600">POBE</span></span>
                        <span class="text-[10px] uppercase font-semibold text-slate-500 tracking-wider">Catatan Pengunjung Global</span>
                    </div>
                </a>

                <div class="flex items-center gap-3">
                    <a href="{{ url('/') }}" class="text-xs font-semibold text-slate-600 hover:text-indigo-600 transition px-3 py-2">
                        Beranda
                    </a>
                    <a href="{{ route('login') }}" class="text-xs font-semibold text-slate-600 hover:text-indigo-600 transition px-3 py-2">
                        Masuk Sistem
                    </a>
                    <form method="POST" action="{{ route('visitors.lock') }}">
                        @csrf
                        <button type="submit" class="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-slate-900 hover:bg-slate-800 text-white text-xs font-bold transition shadow-sm">
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                            </svg>
                            Kunci Halaman
                        </button>
                    </form>
                </div>
            </div>
        </header>
    @endauth

    <div class="py-8 bg-slate-50 min-h-screen">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 space-y-6">
            @guest
                <div class="bg-white rounded-2xl border border-slate-200/80 shadow-sm p-6 flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
                    <div>
                        <span class="text-[10px] font-bold uppercase tracking-widest text-indigo-600">Monitoring Global Website</span>
                        <h1 class="text-2xl font-extrabold text-slate-900 mt-1">Catatan Pengunjung Website</h1>
                        <p class="text-xs text-slate-500 mt-1">Setiap perangkat yang memasuki website SIMPOBE dicatat 1 kali beserta identitas pengguna (jika login), perangkat, IP, dan halaman masuk.</p>
                    </div>
                    <span class="inline-flex items-center gap-2 bg-emerald-50 text-emerald-700 border border-emerald-200 px-3 py-1.5 rounded-full text-xs font-semibold shrink-0">
                        <span class="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
                        Tercatat 1x Per Device
                    </span>
                </div>
            @endguest

            {{-- Summary KPI Cards --}}
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <div class="bg-gradient-to-br from-slate-900 via-indigo-950 to-slate-900 text-white rounded-2xl p-5 shadow-lg relative overflow-hidden">
                    <div class="absolute -right-6 -bottom-6 w-24 h-24 bg-indigo-500/20 rounded-full blur-2xl"></div>
                    <div class="flex justify-between items-start gap-3">
                        <div>
                            <span class="text-[11px] font-bold text-indigo-300 uppercase tracking-wider">Total Device Unik</span>
                            <div class="text-3xl font-extrabold mt-2">{{ number_format($totalUniqueDevices) }}</div>
                        </div>
                        <div class="p-3 bg-indigo-500/20 rounded-xl text-indigo-300 border border-indigo-400/20">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-300 border-t border-slate-800 pt-3 flex justify-between">
                        <span>Update WIB</span>
                        <span class="font-semibold">{{ now()->timezone('Asia/Jakarta')->format('H:i:s') }}</span>
                    </div>
                </div>

                <div class="bg-white rounded-2xl p-5 shadow-sm border border-slate-200/80">
                    <div class="flex justify-between items-start gap-3">
                        <div>
                            <span class="text-[11px] font-bold text-slate-400 uppercase tracking-wider">Device Baru Hari Ini</span>
                            <div class="text-3xl font-extrabold text-slate-900 mt-2">{{ number_format($todayDevicesCount) }}</div>
                        </div>
                        <div class="p-3 bg-emerald-50 text-emerald-600 rounded-xl">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-500 border-t border-slate-100 pt-3 flex justify-between">
                        <span>Zona Waktu</span>
                        <span class="font-bold text-emerald-700">{{ now()->timezone('Asia/Jakarta')->translatedFormat('d M Y') }}</span>
                    </div>
                </div>

                <div class="bg-white rounded-2xl p-5 shadow-sm border border-slate-200/80">
                    <div class="flex justify-between items-start gap-3">
                        <div>
                            <span class="text-[11px] font-bold text-slate-400 uppercase tracking-wider">Pengguna Login</span>
                            <div class="text-3xl font-extrabold text-indigo-700 mt-2">{{ number_format($identifiedUsersCount) }}</div>
                        </div>
                        <div class="p-3 bg-indigo-50 text-indigo-600 rounded-xl">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-500 border-t border-slate-100 pt-3 flex justify-between">
                        <span>Tamu / Guest</span>
                        <span class="font-bold text-amber-600">{{ number_format($guestDevicesCount) }} Device</span>
                    </div>
                </div>

                <div class="bg-white rounded-2xl p-5 shadow-sm border border-slate-200/80">
                    <div class="flex justify-between items-start gap-3">
                        <div>
                            <span class="text-[11px] font-bold text-slate-400 uppercase tracking-wider">Desktop vs Mobile</span>
                            <div class="text-3xl font-extrabold text-slate-900 mt-2">
                                {{ number_format($desktopDevicesCount) }}
                                <span class="text-sm font-semibold text-slate-400">/ {{ number_format($mobileDevicesCount) }}</span>
                            </div>
                        </div>
                        <div class="p-3 bg-amber-50 text-amber-600 rounded-xl">
                            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z" />
                            </svg>
                        </div>
                    </div>
                    <div class="mt-4 text-xs text-slate-500 border-t border-slate-100 pt-3 flex justify-between">
                        <span>Desktop: <strong>{{ number_format($desktopDevicesCount) }}</strong></span>
                        <span>Mobile/Tablet: <strong>{{ number_format($mobileDevicesCount) }}</strong></span>
                    </div>
                </div>
            </div>

            {{-- Visitor Table Card --}}
            <div class="bg-white rounded-2xl shadow-sm border border-slate-200/80 p-6 space-y-5">
                <div class="flex flex-col lg:flex-row justify-between items-stretch lg:items-center gap-4">
                    <div>
                        <h3 class="text-lg font-bold text-slate-900">Daftar Perangkat Pengunjung Global</h3>
                        <p class="text-xs text-slate-500 mt-0.5">Menampilkan {{ $visitors->total() }} perangkat unik yang pernah mengakses website.</p>
                    </div>

                    <div class="flex flex-col sm:flex-row flex-wrap items-stretch sm:items-center gap-3">
                        <select wire:model.live="userType" aria-label="Filter tipe pengunjung" class="text-xs rounded-xl border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-3 bg-slate-50 font-medium">
                            <option value="">Semua Pengunjung</option>
                            <option value="logged_in">Sudah Login (Teridentifikasi)</option>
                            <option value="guest">Tamu / Guest</option>
                        </select>

                        <select wire:model.live="deviceType" aria-label="Filter jenis perangkat" class="text-xs rounded-xl border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-3 bg-slate-50 font-medium">
                            <option value="">Semua Perangkat</option>
                            <option value="Desktop">Desktop</option>
                            <option value="Mobile">Mobile</option>
                            <option value="Tablet">Tablet</option>
                            <option value="Bot">Bot</option>
                        </select>

                        <select wire:model.live="perPage" aria-label="Jumlah baris per halaman" class="text-xs rounded-xl border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 py-2 px-3 bg-slate-50 font-medium">
                            <option value="15">15 / hal</option>
                            <option value="25">25 / hal</option>
                            <option value="50">50 / hal</option>
                            <option value="100">100 / hal</option>
                        </select>

                        <div class="relative w-full sm:w-64">
                            <input
                                type="text"
                                wire:model.live.debounce.300ms="search"
                                placeholder="Cari nama, IP, browser, URL..."
                                class="w-full text-xs rounded-xl border-slate-200 focus:border-indigo-500 focus:ring-indigo-500 pl-8 pr-3 py-2 bg-slate-50"
                            >
                            <svg class="w-4 h-4 text-slate-400 absolute left-2.5 top-2.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                            </svg>
                        </div>
                    </div>
                </div>

                <div class="overflow-hidden border border-slate-200/80 rounded-xl">
                    <div class="overflow-x-auto">
                        <table class="w-full text-xs text-left border-collapse">
                            <thead class="bg-slate-50 text-slate-500 uppercase font-bold border-b border-slate-200">
                                <tr>
                                    <th class="px-4 py-3.5 w-12">No</th>
                                    <th class="px-4 py-3.5">Pengunjung</th>
                                    <th class="px-4 py-3.5">Perangkat &amp; Browser</th>
                                    <th class="px-4 py-3.5">Alamat IP</th>
                                    <th class="px-4 py-3.5">Halaman Masuk</th>
                                    <th class="px-4 py-3.5 text-right">Waktu Masuk</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-100 bg-white">
                                @forelse ($visitors as $index => $visitor)
                                    <tr wire:key="visitor-{{ $visitor->id }}" class="hover:bg-slate-50/80 transition-colors">
                                        <td class="px-4 py-3.5 font-semibold text-slate-400">
                                            {{ ($visitors->firstItem() ?? 1) + $index }}
                                        </td>
                                        <td class="px-4 py-3.5">
                                            <div class="flex items-center gap-3">
                                                <div class="w-9 h-9 rounded-full flex items-center justify-center font-bold text-xs shrink-0 {{ $visitor->user_id ? 'bg-indigo-100 text-indigo-700 border border-indigo-200' : 'bg-amber-100 text-amber-700 border border-amber-200' }}">
                                                    {{ $visitor->user_id ? mb_strtoupper(mb_substr($visitor->user_name ?? 'U', 0, 1)) : 'G' }}
                                                </div>
                                                <div>
                                                    <div class="font-bold text-slate-900 flex items-center gap-1.5 flex-wrap">
                                                        <span>{{ $visitor->user_name ?? 'Tamu / Guest' }}</span>
                                                        <span class="text-[10px] px-1.5 py-0.5 rounded font-semibold border {{ $visitor->user_id ? 'bg-indigo-50 text-indigo-700 border-indigo-200' : 'bg-amber-50 text-amber-700 border-amber-200' }}">
                                                            {{ ucfirst($visitor->user_role ?? ($visitor->user_id ? 'User' : 'Guest')) }}
                                                        </span>
                                                    </div>
                                                    @if ($visitor->prodi)
                                                        <div class="text-[11px] text-indigo-600 font-semibold mt-0.5">{{ $visitor->prodi }}</div>
                                                    @elseif (! $visitor->user_id)
                                                        <div class="text-[11px] text-slate-400 mt-0.5">Pengunjung Publik (Belum Login)</div>
                                                    @endif
                                                </div>
                                            </div>
                                        </td>
                                        <td class="px-4 py-3.5">
                                            <div class="flex items-center gap-1.5 flex-wrap">
                                                <span class="px-2 py-0.5 rounded-full text-[10px] font-bold border {{ $visitor->device_type === 'Mobile' || $visitor->device_type === 'Tablet' ? 'bg-emerald-50 text-emerald-700 border-emerald-200' : ($visitor->device_type === 'Bot' ? 'bg-slate-100 text-slate-600 border-slate-200' : 'bg-blue-50 text-blue-700 border-blue-200') }}">
                                                    {{ $visitor->device_type }}
                                                </span>
                                                <span class="font-semibold text-slate-800">
                                                    {{ $visitor->browser ?? 'Lainnya' }} &bull; {{ $visitor->platform ?? 'Lainnya' }}
                                                </span>
                                            </div>
                                            <div class="max-w-xs truncate text-[10px] text-slate-400 mt-1" title="{{ $visitor->user_agent }}">
                                                {{ $visitor->user_agent ?: '-' }}
                                            </div>
                                        </td>
                                        <td class="px-4 py-3.5">
                                            <span class="font-mono text-[11px] bg-slate-100 text-slate-700 px-2 py-1 rounded border border-slate-200/80">
                                                {{ $visitor->ip_address ?: '-' }}
                                            </span>
                                        </td>
                                        <td class="px-4 py-3.5">
                                            <div class="max-w-xs truncate font-medium text-slate-700" title="{{ $visitor->first_url }}">
                                                {{ $visitor->first_url ?: '-' }}
                                            </div>
                                            @if ($visitor->last_url && $visitor->last_url !== $visitor->first_url)
                                                <div class="max-w-xs truncate text-[10px] text-slate-400 mt-0.5" title="Terakhir: {{ $visitor->last_url }}">
                                                    Terakhir: {{ $visitor->last_url }}
                                                </div>
                                            @endif
                                            <span class="inline-block mt-1 text-[10px] font-semibold text-slate-500 bg-slate-100 px-1.5 py-0.5 rounded">
                                                {{ $visitor->visit_count }}x kunjungan
                                            </span>
                                        </td>
                                        <td class="px-4 py-3.5 text-right whitespace-nowrap">
                                            @if ($visitor->first_visited_at)
                                                <div class="font-bold text-slate-800">
                                                    {{ $visitor->first_visited_at->timezone('Asia/Jakarta')->translatedFormat('d M Y') }}
                                                </div>
                                                <div class="text-[10px] text-indigo-600 font-semibold">
                                                    {{ $visitor->first_visited_at->timezone('Asia/Jakarta')->format('H:i:s') }} WIB
                                                </div>
                                                @if ($visitor->last_visited_at && $visitor->last_visited_at->gt($visitor->first_visited_at))
                                                    <div class="text-[10px] text-slate-400 mt-0.5">
                                                        Aktif {{ $visitor->last_visited_at->diffForHumans() }}
                                                    </div>
                                                @endif
                                            @else
                                                <span class="text-slate-400">-</span>
                                            @endif
                                        </td>
                                    </tr>
                                @empty
                                    <tr>
                                        <td colspan="6" class="px-6 py-12 text-center text-slate-400 italic">
                                            Belum ada catatan perangkat pengunjung yang sesuai dengan filter.
                                        </td>
                                    </tr>
                                @endforelse
                            </tbody>
                        </table>
                    </div>
                </div>

                @if ($visitors->hasPages())
                    <div class="pt-2">
                        {{ $visitors->links() }}
                    </div>
                @endif
            </div>
        </div>
    </div>
</div>
