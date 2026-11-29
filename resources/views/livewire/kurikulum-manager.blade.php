<div>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Manajemen Kurikulum') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-xl sm:rounded-lg p-6">
                {{-- Flash Messages --}}
    @if (session()->has('message'))
        <div class="mb-4 bg-green-100 border-l-4 border-green-500 text-green-700 p-3 text-sm rounded shadow-sm">
            {{ session('message') }}
        </div>
    @endif
    @if (session()->has('error'))
        <div class="mb-4 bg-red-100 border-l-4 border-red-500 text-red-700 p-3 text-sm rounded shadow-sm">
            {{ session('error') }}
        </div>
    @endif

    {{-- Header --}}
    <div class="flex flex-col md:flex-row justify-between items-start md:items-center mb-6 gap-4">
        <div>
            <h3 class="text-lg font-medium text-gray-900 uppercase">Manajemen Kurikulum</h3>
            <p class="text-xs text-gray-500 mt-0.5">Kelola versi kurikulum OBE untuk program studi Anda.</p>
        </div>
        <div class="flex items-center gap-2">
            @if(Auth::user()->isKaprodiOrSetara() && count($selectedIds) > 0)
                <x-danger-button wire:click="confirmBulkDeletion" class="h-10">Hapus Terpilih ({{ count($selectedIds) }})</x-danger-button>
            @endif
            @if(Auth::user()->isKaprodiOrSetara() || Auth::user()->level == 1)
                <x-button wire:click="showModal" class="h-10">+ Tambah Kurikulum</x-button>
            @endif
        </div>
    </div>

    {{-- Admin Prodi Filter --}}
    @if($isAdmin)
        <div class="mb-5 flex items-center gap-3">
            <label class="text-sm font-medium text-gray-700">Filter Prodi:</label>
            <select wire:model.live="filterProdiId"
                class="text-sm border-gray-300 rounded-md shadow-sm focus:ring-indigo-500 focus:border-indigo-500">
                <option value="">— Semua Prodi —</option>
                @foreach($allProdis as $p)
                    <option value="{{ $p->id }}">{{ $p->nama_prodi }}</option>
                @endforeach
            </select>
            @if($filterProdiId)
                <button wire:click="$set('filterProdiId', null)"
                    class="text-xs text-gray-500 hover:text-gray-700 underline">Reset</button>
            @endif
        </div>
    @endif

    {{-- Info Box --}}
    <div class="mb-5 p-4 bg-blue-50 border border-blue-200 rounded-lg text-xs text-blue-700 leading-relaxed">
        <strong>ℹ️ Tentang Kurikulum Versioning:</strong> Setiap versi kurikulum memiliki data CPL, PL, BK, dan Mata Kuliah masing-masing yang terpisah.
        Data lama tetap tersimpan saat kurikulum baru dibuat. Pilih kurikulum yang ingin dilihat/diedit melalui dropdown di halaman masing-masing menu OBE.
    </div>

    {{-- Tabel Kurikulum --}}
    <div class="overflow-x-auto shadow-sm rounded-lg border">
        <table class="w-full text-left border-collapse bg-white">
            <thead>
                <tr class="bg-gray-50 text-gray-700 uppercase text-[10px] font-bold border-b">
                    @if(Auth::user()->isKaprodiOrSetara())
                        <th class="p-3 border text-center w-10">
                            <input type="checkbox" wire:model.live="selectAll" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                        </th>
                    @endif
                    <th class="p-3 border text-center w-10">No</th>
                    <th class="p-3 border">Nama Kurikulum</th>
                    @if($isAdmin)
                        <th class="p-3 border">Prodi</th>
                    @endif
                    <th class="p-3 border w-20 text-center">Tahun</th>
                    <th class="p-3 border">Deskripsi</th>
                    <th class="p-3 border w-28 text-center">Status</th>
                    @if(Auth::user()->isKaprodiOrSetara() || Auth::user()->level == 1)
                        <th class="p-3 border text-center w-28">Aksi</th>
                    @endif
                </tr>
            </thead>
            <tbody class="text-sm">
                @forelse($kurikulums as $kurikulum)
                    <tr class="hover:bg-gray-50 border-b transition">
                        @if(Auth::user()->isKaprodiOrSetara())
                            <td class="p-3 border text-center">
                                <input type="checkbox" wire:model.live="selectedIds" value="{{ $kurikulum->id }}" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                            </td>
                        @endif
                        <td class="p-3 border text-center text-gray-400 text-xs">{{ $loop->iteration }}</td>
                        <td class="p-3 border font-semibold text-gray-800">
                            {{ $kurikulum->nama_kurikulum }}
                        </td>
                        @if($isAdmin)
                            <td class="p-3 border text-xs text-gray-600">
                                {{ $kurikulum->prodi?->nama_prodi ?? '-' }}
                            </td>
                        @endif
                        <td class="p-3 border text-center text-gray-600 font-mono">{{ $kurikulum->tahun }}</td>
                        <td class="p-3 border text-gray-500 text-xs leading-relaxed">
                            {{ $kurikulum->deskripsi ?? '-' }}
                        </td>
                        <td class="p-3 border text-center">
                            @if($kurikulum->is_aktif)
                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                                    ✓ Aktif
                                </span>
                            @else
                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-gray-100 text-gray-600">
                                    Nonaktif
                                </span>
                            @endif
                        </td>
                        @if(Auth::user()->isKaprodiOrSetara() || Auth::user()->level == 1)
                            <td class="p-3 border text-center whitespace-nowrap">
                                {{-- Toggle Aktif --}}
                                <button wire:click="toggleAktif({{ $kurikulum->id }})"
                                    class="text-{{ $kurikulum->is_aktif ? 'yellow' : 'green' }}-600 hover:text-{{ $kurikulum->is_aktif ? 'yellow' : 'green' }}-800 px-1.5"
                                    title="{{ $kurikulum->is_aktif ? 'Nonaktifkan' : 'Aktifkan' }}">
                                    <svg class="w-4 h-4 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="{{ $kurikulum->is_aktif ? 'M18.364 18.364A9 9 0 005.636 5.636m12.728 12.728A9 9 0 015.636 5.636m12.728 12.728L5.636 5.636' : 'M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z' }}" />
                                    </svg>
                                </button>
                                {{-- Edit --}}
                                <button wire:click="edit({{ $kurikulum->id }})" class="text-blue-600 hover:text-blue-800 px-1.5" title="Edit">
                                    <svg class="w-4 h-4 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                                    </svg>
                                </button>
                                {{-- Hapus --}}
                                <button wire:click="confirmDelete({{ $kurikulum->id }})" class="text-red-600 hover:text-red-800 px-1.5" title="Hapus">
                                    <svg class="w-4 h-4 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                                    </svg>
                                </button>
                            </td>
                        @endif
                    </tr>
                @empty
                    <tr>
                        <td colspan="{{ Auth::user()->level == 1 ? 7 : (Auth::user()->isKaprodiOrSetara() ? 7 : 5) }}"
                            class="p-8 text-center text-gray-400 italic text-sm">
                            Belum ada kurikulum. Tambahkan kurikulum baru untuk memulai.
                        </td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>

    {{-- Modal Tambah/Edit Kurikulum --}}
    <x-dialog-modal wire:model="confirmingItemAddEdit">
        <x-slot name="title">{{ $selected_id ? 'Edit Kurikulum' : 'Tambah Kurikulum Baru' }}</x-slot>
        <x-slot name="content">
            <div class="grid grid-cols-1 gap-4">
                @if($isAdmin)
                <div>
                    <x-label for="prodi_id" value="Program Studi" class="font-bold text-xs" />
                    <select id="prodi_id" wire:model.defer="prodi_id"
                        class="mt-1 block w-full border-gray-300 focus:border-indigo-300 focus:ring focus:ring-indigo-200 focus:ring-opacity-50 rounded-md shadow-sm text-sm">
                        <option value="">— Pilih Program Studi —</option>
                        @foreach(\App\Models\Prodi::orderBy('nama_prodi')->get() as $p)
                            <option value="{{ $p->id }}">{{ $p->nama_prodi }}</option>
                        @endforeach
                    </select>
                    <x-input-error for="prodi_id" class="mt-1" />
                </div>
                @endif
                <div>
                    <x-label for="nama_kurikulum" value="Nama Kurikulum" />
                    <x-input id="nama_kurikulum" type="text" class="mt-1 block w-full"
                        wire:model.defer="nama_kurikulum" placeholder="Kurikulum OBE 2024" />
                    <x-input-error for="nama_kurikulum" class="mt-1" />
                </div>
                <div>
                    <x-label for="tahun" value="Tahun" />
                    <x-input id="tahun" type="number" class="mt-1 block w-full"
                        wire:model.defer="tahun" placeholder="2024" min="2000" max="2099" />
                    <x-input-error for="tahun" class="mt-1" />
                </div>
                <div>
                    <x-label for="deskripsi" value="Deskripsi (opsional)" />
                    <textarea id="deskripsi" wire:model.defer="deskripsi" rows="3"
                        class="mt-1 block w-full border-gray-300 focus:border-indigo-300 focus:ring focus:ring-indigo-200 focus:ring-opacity-50 rounded-md shadow-sm text-sm"
                        placeholder="Catatan singkat tentang kurikulum ini..."></textarea>
                    <x-input-error for="deskripsi" class="mt-1" />
                </div>
                <div class="flex items-center gap-3">
                    <input id="is_aktif" type="checkbox" wire:model.defer="is_aktif"
                        class="rounded border-gray-300 text-indigo-600 shadow-sm focus:ring-indigo-500">
                    <x-label for="is_aktif" value="Tandai sebagai kurikulum Aktif" />
                </div>
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingItemAddEdit', false)">Batal</x-secondary-button>
            <x-button class="ml-2" wire:click="save" wire:loading.attr="disabled">Simpan</x-button>
        </x-slot>
    </x-dialog-modal>

    {{-- Modal Hapus --}}
    <x-confirmation-modal wire:model="confirmingItemDeletion">
        <x-slot name="title">Hapus Kurikulum</x-slot>
        <x-slot name="content">
            <p class="text-sm text-gray-700">Yakin ingin menghapus kurikulum ini?</p>
            <p class="mt-2 text-xs text-red-600 font-medium">⚠️ Semua data OBE (CPL, PL, BK, MK, CPMK) yang terkait kurikulum ini akan kehilangan referensinya.</p>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingItemDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ml-2" wire:click="delete">Hapus</x-danger-button>
        </x-slot>
    </x-confirmation-modal>

    {{-- Modal Hapus Terpilih --}}
    <x-confirmation-modal wire:model="confirmingBulkDeletion">
        <x-slot name="title">Hapus Kurikulum Terpilih</x-slot>
        <x-slot name="content">
            <p class="text-sm text-gray-700">Apakah Anda yakin ingin menghapus data kurikulum yang dipilih? Tindakan ini tidak dapat dibatalkan.</p>
            <p class="mt-2 text-xs text-red-600 font-medium">⚠️ Semua data OBE (CPL, PL, BK, MK, CPMK) yang terkait dengan kurikulum terpilih akan kehilangan referensinya.</p>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingBulkDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ml-2" wire:click="deleteSelected">Hapus Terpilih</x-danger-button>
        </x-slot>
    </x-confirmation-modal>
            </div>
        </div>
    </div>
</div>
