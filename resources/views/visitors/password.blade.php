<x-guest-layout>
    <div class="min-h-screen bg-slate-50 text-slate-800 relative overflow-hidden font-sans flex flex-col justify-between">
        <div class="absolute top-[-10%] left-[-10%] w-[45%] h-[45%] bg-indigo-100/60 rounded-full blur-[120px] pointer-events-none"></div>
        <div class="absolute bottom-[-10%] right-[-10%] w-[45%] h-[45%] bg-violet-100/60 rounded-full blur-[120px] pointer-events-none"></div>

        <header class="sticky top-0 z-40 backdrop-blur-md bg-white/85 border-b border-slate-200/70 shadow-sm">
            <nav class="flex items-center justify-between px-6 py-4 max-w-7xl mx-auto">
                <a href="{{ url('/') }}" class="flex items-center gap-3">
                    <div class="flex items-center gap-2">
                        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-600 to-violet-600 flex items-center justify-center p-1 shadow-md shadow-indigo-600/20">
                            <img src="{{ asset('img/simpobe.png') }}" alt="Logo SIMPOBE" class="w-full h-full object-contain">
                        </div>
                        <div class="w-10 h-10 flex items-center justify-center">
                            <img src="{{ \App\Models\SiteSetting::get()->university_logo ? asset('img/' . \App\Models\SiteSetting::get()->university_logo) : asset('img/logo.png') }}" alt="Logo Universitas" class="w-full h-full object-contain">
                        </div>
                    </div>
                    <div class="flex flex-col">
                        <span class="text-lg font-bold tracking-tight text-slate-900 leading-none">SIM<span class="text-indigo-600">POBE</span></span>
                        <span class="text-[9px] uppercase tracking-widest text-slate-500 font-semibold mt-0.5">Catatan Pengunjung</span>
                    </div>
                </a>

                <div class="flex items-center gap-3">
                    <a href="{{ url('/') }}" class="text-xs font-semibold text-slate-600 hover:text-indigo-600 transition px-3 py-2">
                        Beranda
                    </a>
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
            </nav>
        </header>

        <main class="flex-1 flex items-center justify-center px-4 py-12 relative z-10">
            <div class="w-full max-w-md bg-white border border-slate-200/80 rounded-2xl shadow-xl shadow-slate-200/60 p-8">
                <div class="flex items-center gap-3 mb-6">
                    <div class="w-12 h-12 rounded-xl bg-indigo-50 border border-indigo-100 text-indigo-600 flex items-center justify-center shrink-0">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                        </svg>
                    </div>
                    <div>
                        <span class="text-[10px] font-bold uppercase tracking-widest text-indigo-600">Proteksi Halaman</span>
                        <h1 class="text-xl font-extrabold text-slate-900">Catatan Pengunjung Website</h1>
                    </div>
                </div>

                <p class="text-xs text-slate-500 leading-relaxed mb-6">
                    Masukkan password akses untuk melihat daftar catatan pengunjung global website (tercatat 1x per perangkat).
                </p>

                @if (session('status'))
                    <div class="mb-4 rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-3 text-xs font-semibold text-emerald-700">
                        {{ session('status') }}
                    </div>
                @endif

                @if (! $isPasswordConfigured)
                    <div class="mb-5 rounded-xl border border-amber-200 bg-amber-50 px-4 py-3 text-xs text-amber-800 leading-relaxed">
                        <span class="font-bold block mb-1">Password Belum Dikonfigurasi</span>
                        Silakan atur variabel <code class="font-mono bg-amber-100 px-1.5 py-0.5 rounded">password_page_pengunjung</code> pada file <code class="font-mono bg-amber-100 px-1.5 py-0.5 rounded">.env</code> terlebih dahulu.
                    </div>
                @endif

                @if ($errors->any())
                    <div class="mb-5 rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-xs font-semibold text-red-600">
                        {{ $errors->first('password') }}
                    </div>
                @endif

                <form method="POST" action="{{ route('visitors.authenticate') }}" class="space-y-5" x-data="{ showPassword: false }">
                    @csrf

                    <div>
                        <label for="visitor_page_password" class="block text-xs font-bold text-slate-700 mb-1.5">
                            Password Halaman Pengunjung
                        </label>
                        <div class="relative">
                            <input
                                id="visitor_page_password"
                                name="password"
                                :type="showPassword ? 'text' : 'password'"
                                type="password"
                                required
                                autofocus
                                autocomplete="current-password"
                                placeholder="Masukkan password..."
                                @disabled(! $isPasswordConfigured)
                                class="w-full rounded-xl border-slate-200 bg-slate-50 pr-16 py-2.5 text-sm text-slate-800 focus:bg-white focus:border-indigo-500 focus:ring-indigo-500 disabled:opacity-60"
                            >
                            <button
                                type="button"
                                @click="showPassword = !showPassword"
                                class="absolute inset-y-0 right-0 px-3 text-xs font-semibold text-slate-500 hover:text-indigo-600 transition"
                            >
                                <span x-text="showPassword ? 'Tutup' : 'Lihat'">Lihat</span>
                            </button>
                        </div>
                    </div>

                    <button
                        type="submit"
                        @disabled(! $isPasswordConfigured)
                        class="w-full py-3 px-4 bg-indigo-600 hover:bg-indigo-700 disabled:bg-slate-300 disabled:cursor-not-allowed text-white font-bold rounded-xl text-xs uppercase tracking-widest shadow-lg shadow-indigo-600/20 transition duration-200"
                    >
                        Buka Catatan Pengunjung
                    </button>
                </form>
            </div>
        </main>

        <footer class="py-6 text-center text-xs text-slate-400 relative z-10">
            &copy; {{ date('Y') }} SIMPOBE &bull; Universitas Harapan Bangsa
        </footer>
    </div>
</x-guest-layout>
