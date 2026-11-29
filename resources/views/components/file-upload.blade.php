@props(['id' => null])

<div
    x-data="{ uploading: false, progress: 0 }"
    x-on:livewire-upload-start="uploading = true"
    x-on:livewire-upload-finish="uploading = false; progress = 0;"
    x-on:livewire-upload-error="uploading = false"
    x-on:livewire-upload-progress="progress = $event.detail.progress"
    class="mt-1"
>
    <!-- File Input -->
    <input 
        type="file" 
        @if($id) id="{{ $id }}" @endif
        {{ $attributes->merge(['class' => 'block w-full text-xs text-slate-500 file:mr-4 file:py-2 file:px-4 file:rounded-md file:border-0 file:text-xs file:font-semibold file:bg-indigo-50 file:text-indigo-700 hover:file:bg-indigo-100 border border-gray-200 rounded-md p-1.5 focus:outline-none focus:ring-1 focus:ring-indigo-500']) }} 
    />

    <!-- Premium Progress Bar -->
    <div x-show="uploading" x-transition class="mt-3 space-y-1.5" style="display: none;">
        <div class="flex justify-between items-center text-[10px] font-semibold text-indigo-700">
            <span class="flex items-center gap-1.5">
                <svg class="animate-spin h-3.5 w-3.5 text-indigo-600" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                Mengunggah berkas...
            </span>
            <span x-text="progress + '%'"></span>
        </div>
        <div class="w-full bg-slate-100 rounded-full h-2 overflow-hidden shadow-inner">
            <div 
                class="bg-gradient-to-r from-indigo-500 via-purple-500 to-pink-500 h-full rounded-full transition-all duration-300 ease-out" 
                x-bind:style="'width: ' + progress + '%'"
            ></div>
        </div>
    </div>
</div>
