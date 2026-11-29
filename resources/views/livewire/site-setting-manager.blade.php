<div>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Pengaturan Website') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-xl sm:rounded-lg p-8">
                @if (session()->has('message'))
                    <div x-data="{ show: true }" x-show="show" x-init="setTimeout(() => show = false, 3000)" 
                         class="flex items-center p-4 mb-6 text-emerald-800 rounded-2xl bg-emerald-50 border border-emerald-100 shadow-sm" role="alert">
                        <svg class="flex-shrink-0 w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
                        </svg>
                        <div class="ml-3 text-sm font-bold tracking-tight">
                            {{ __('Konfigurasi Berhasil Disimpan!') }}
                            <span class="font-medium opacity-80 ml-1">{{ session('message') }}</span>
                        </div>
                    </div>
                @endif

                <form wire:submit.prevent="save">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <!-- Site Name -->
                        <div class="col-span-1">
                            <x-label for="name" value="{{ __('Nama Website') }}" />
                            <x-input id="name" type="text" class="mt-1 block w-full" wire:model.defer="name" />
                            <x-input-error for="name" class="mt-2" />
                        </div>

                        <!-- Site Title -->
                        <div class="col-span-1">
                            <x-label for="title" value="{{ __('Title Website') }}" />
                            <x-input id="title" type="text" class="mt-1 block w-full" wire:model.defer="title" />
                            <x-input-error for="title" class="mt-2" />
                        </div>

                        <!-- Description -->
                        <div class="col-span-2">
                            <x-label for="description" value="{{ __('Deskripsi Website') }}" />
                            <textarea id="description" class="mt-1 block w-full border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm" rows="3" wire:model.defer="description"></textarea>
                            <x-input-error for="description" class="mt-2" />
                        </div>

                        <!-- Meta Description -->
                        <div class="col-span-1">
                            <x-label for="meta_description" value="{{ __('Meta Description') }}" />
                            <textarea id="meta_description" class="mt-1 block w-full border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm" rows="3" wire:model.defer="meta_description"></textarea>
                            <x-input-error for="meta_description" class="mt-2" />
                        </div>

                        <!-- Meta Keywords -->
                        <div class="col-span-1">
                            <x-label for="meta_keywords" value="{{ __('Meta Keywords') }}" />
                            <textarea id="meta_keywords" class="mt-1 block w-full border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm" rows="3" wire:model.defer="meta_keywords"></textarea>
                            <x-input-error for="meta_keywords" class="mt-2" />
                        </div>

                        <!-- Logo Site -->
                        <div class="col-span-1">
                            <x-label for="new_logo" value="{{ __('Logo Website (SIMPOBE)') }}" />
                            <div class="mt-2 p-4 bg-slate-50 border border-dashed border-slate-300 rounded-xl">
                                @if ($new_logo)
                                    <img src="{{ $new_logo->temporaryUrl() }}" class="h-16 w-auto mx-auto mb-2">
                                @elseif ($logo)
                                    <img src="{{ asset('img/'.$logo) }}" class="h-16 w-auto mx-auto mb-2">
                                @endif
                                <input type="file" id="new_logo" wire:model="new_logo" class="text-xs text-slate-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-xs file:font-semibold file:bg-indigo-50 file:text-indigo-700 hover:file:bg-indigo-100" />
                            </div>
                            <x-input-error for="new_logo" class="mt-2" />
                        </div>

                        <!-- University Logo -->
                        <div class="col-span-1">
                            <x-label for="new_university_logo" value="{{ __('Logo Universitas') }}" />
                            <div class="mt-2 p-4 bg-slate-50 border border-dashed border-slate-300 rounded-xl">
                                @if ($new_university_logo)
                                    <img src="{{ $new_university_logo->temporaryUrl() }}" class="h-16 w-auto mx-auto mb-2">
                                @elseif ($university_logo)
                                    <img src="{{ asset('img/'.$university_logo) }}" class="h-16 w-auto mx-auto mb-2">
                                @endif
                                <input type="file" id="new_university_logo" wire:model="new_university_logo" class="text-xs text-slate-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-xs file:font-semibold file:bg-indigo-50 file:text-indigo-700 hover:file:bg-indigo-100" />
                            </div>
                            <x-input-error for="new_university_logo" class="mt-2" />
                        </div>

                        <!-- Favicon -->
                        <div class="col-span-1">
                            <x-label for="new_favicon" value="{{ __('Favicon Website') }}" />
                            <div class="mt-2 p-4 bg-slate-50 border border-dashed border-slate-300 rounded-xl">
                                @if ($new_favicon)
                                    <img src="{{ $new_favicon->temporaryUrl() }}" class="h-8 w-auto mx-auto mb-2">
                                @elseif ($favicon)
                                    <img src="{{ asset('img/'.$favicon) }}" class="h-8 w-auto mx-auto mb-2">
                                @endif
                                <input type="file" id="new_favicon" wire:model="new_favicon" class="text-xs text-slate-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-xs file:font-semibold file:bg-indigo-50 file:text-indigo-700 hover:file:bg-indigo-100" />
                            </div>
                            <x-input-error for="new_favicon" class="mt-2" />
                        </div>
                    </div>

                    <div class="flex items-center justify-end mt-6">
                        <x-button wire:loading.attr="disabled">
                            {{ __('Simpan Perubahan') }}
                        </x-button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
