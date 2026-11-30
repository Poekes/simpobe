@php
    $rawNumber = (string) config('services.whatsapp.number', '6289635002203');
    $digits = preg_replace('/\D+/', '', $rawNumber) ?? '';
    $waNumber = str_starts_with($digits, '0') ? '62'.substr($digits, 1) : $digits;
    $displayNumber = str_starts_with($waNumber, '62') ? '0'.substr($waNumber, 2) : $waNumber;
    $bottomPositionClass = request()->routeIs('rps.edit') ? 'bottom-24' : 'bottom-6';
@endphp

@if ($waNumber !== '')
    <div class="fixed {{ $bottomPositionClass }} right-6 z-40 print:hidden no-print">
        <a href="https://wa.me/{{ $waNumber }}"
           target="_blank"
           rel="noopener noreferrer"
           aria-label="Hubungi Admin via WhatsApp ({{ $displayNumber }})"
           title="Chat WhatsApp ({{ $displayNumber }})"
           class="group relative flex items-center justify-center w-12 h-12 sm:w-14 sm:h-14 rounded-full bg-[#25D366] hover:bg-[#1ebe5d] text-white shadow-lg shadow-emerald-600/30 hover:shadow-xl hover:shadow-emerald-600/40 ring-4 ring-white/80 transition-all duration-300 hover:scale-110 active:scale-95 focus:outline-none focus:ring-4 focus:ring-emerald-300">
            <span class="hidden sm:flex items-center gap-1.5 absolute right-full mr-3 px-3.5 py-2 rounded-xl bg-slate-900/95 text-white text-xs font-semibold whitespace-nowrap shadow-lg opacity-0 translate-x-2 pointer-events-none group-hover:opacity-100 group-hover:translate-x-0 group-focus-visible:opacity-100 group-focus-visible:translate-x-0 transition-all duration-200">
                <span>Chat WhatsApp</span>
            </span>
            <svg class="w-6 h-6 sm:w-7 sm:h-7 fill-current" viewBox="0 0 24 24" aria-hidden="true">
                <path fill-rule="evenodd" clip-rule="evenodd" d="M20.52 3.48A11.86 11.86 0 0 0 12.06 0C5.47 0 .1 5.37.1 11.96c0 2.11.55 4.17 1.6 5.98L0 24l6.23-1.63a11.94 11.94 0 0 0 5.83 1.5h.01c6.59 0 11.96-5.37 11.96-11.96 0-3.19-1.24-6.19-3.51-8.43ZM12.07 21.85h-.01a9.9 9.9 0 0 1-5.05-1.38l-.36-.21-3.7.97.99-3.61-.24-.37a9.9 9.9 0 0 1-1.52-5.29c0-5.47 4.45-9.92 9.93-9.92 2.65 0 5.14 1.03 7.01 2.91a9.86 9.86 0 0 1 2.9 7.02c0 5.47-4.45 9.92-9.95 9.92Zm5.44-7.43c-.3-.15-1.76-.87-2.04-.97-.27-.1-.47-.15-.67.15-.2.3-.77.97-.94 1.17-.17.2-.35.22-.65.07-.3-.15-1.26-.46-2.4-1.48-.89-.79-1.49-1.77-1.66-2.07-.17-.3-.02-.46.13-.61.13-.13.3-.35.45-.52.15-.17.2-.3.3-.5.1-.2.05-.37-.02-.52-.08-.15-.67-1.62-.92-2.22-.24-.58-.49-.5-.67-.51h-.57c-.2 0-.52.07-.79.37-.27.3-1.04 1.02-1.04 2.48s1.07 2.88 1.22 3.08c.15.2 2.1 3.21 5.09 4.5.71.31 1.27.49 1.7.63.71.23 1.36.2 1.87.12.57-.09 1.76-.72 2.01-1.41.25-.7.25-1.29.17-1.42-.07-.12-.27-.2-.57-.35Z" />
            </svg>
        </a>
    </div>
@endif
