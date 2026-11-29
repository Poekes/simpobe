<div class="p-6">
    {{-- Header Section --}}
<div class="flex flex-col md:flex-row justify-between items-center mb-6 gap-4">
    <div>
        <h3 class="text-lg font-bold text-gray-800 uppercase tracking-tight">Daftar Mahasiswa</h3>
        <p class="text-[10px] text-gray-500 uppercase tracking-widest font-medium">Kelola data mahasiswa, angkatan, dan kelas</p>
    </div>
    
    <div class="flex flex-wrap items-center gap-2 w-full md:w-auto justify-end">
        <div class="relative w-full md:w-48">
            <select wire:model.live="filterProdi" 
                class="border-gray-300 rounded-lg shadow-sm focus:ring-indigo-500 focus:border-indigo-500 text-sm w-full">
                <option value="">Semua Prodi</option>
                @foreach($list_prodi as $p)
                    <option value="{{ $p->nama_prodi }}">{{ $p->nama_prodi }}</option>
                @endforeach
            </select>
        </div>
        
        <div class="relative w-full md:w-64">
            <input wire:model.live.debounce.300ms="search" type="text" 
                class="border-gray-300 rounded-lg shadow-sm focus:ring-indigo-500 focus:border-indigo-500 text-sm w-full" 
                placeholder="Cari NIM atau Nama...">
        </div>
        
        {{-- HANYA KAPRODI: Tombol Import, Tambah, dan Hapus Banyak --}}
        @if(Auth::user()->isKaprodiOrSetara())
            @if(count($selectedIds) > 0)
                <x-danger-button wire:click="confirmBulkDeletion" class="h-9 text-xs">Hapus Terpilih ({{ count($selectedIds) }})</x-danger-button>
            @endif
            <x-secondary-button wire:click="showImportModal" class="h-9 text-xs">Import Excel</x-secondary-button>
            <x-button wire:click="confirmMahasiswaAddition" class="bg-indigo-600 hover:bg-indigo-700 h-9 text-xs">Tambah Mahasiswa</x-button>
        @endif

        {{-- Tombol Show All --}}
        <button wire:click="toggleShowAll"
            class="h-9 inline-flex items-center gap-1.5 px-3 text-xs font-semibold rounded-lg border transition
                {{ $showAll
                    ? 'bg-indigo-600 text-white border-indigo-600 hover:bg-indigo-700'
                    : 'bg-white text-gray-600 border-gray-300 hover:bg-gray-50' }}">
            @if($showAll)
                <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h8m-8 6h16"/>
                </svg>
                Per Halaman
            @else
                <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 10h16M4 14h16M4 18h16"/>
                </svg>
                Tampilkan Semua
            @endif
        </button>
    </div>
</div>

@if (session()->has('message'))
    <div class="mb-4 bg-emerald-50 border-l-4 border-emerald-500 p-4 text-emerald-800 text-sm shadow-sm">{{ session('message') }}</div>
@endif

{{-- Table Section --}}
<div class="w-full overflow-hidden border border-gray-200 sm:rounded-lg shadow-sm bg-white">
    <table class="w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
            <tr>
                @if(Auth::user()->isKaprodiOrSetara())
                    <th class="px-4 py-3 text-center text-xs font-bold text-gray-500 uppercase tracking-wider w-10">
                        <input type="checkbox" wire:model.live="selectAll" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                    </th>
                @endif
                <th class="px-4 py-3 text-center text-xs font-bold text-gray-500 uppercase tracking-wider w-12">No</th>
                <th class="px-6 py-3 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">NIM</th>
                <th class="px-6 py-3 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">Nama</th>
                <th class="px-6 py-3 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">Angkatan / Prodi / Kelas</th>
                
                {{-- HANYA KAPRODI: Header Kolom Aksi --}}
                @if(Auth::user()->isKaprodiOrSetara())
                    <th class="px-6 py-3 text-right text-xs font-bold text-gray-500 uppercase tracking-wider">Aksi</th>
                @endif
            </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
            @forelse ($mahasiswas as $index => $m)
                <tr class="hover:bg-gray-50 transition duration-150">
                    @if(Auth::user()->isKaprodiOrSetara())
                        <td class="px-4 py-4 whitespace-nowrap text-center">
                            <input type="checkbox" wire:model.live="selectedIds" value="{{ $m->id }}" class="rounded border-gray-300 text-indigo-600 focus:ring-indigo-500">
                        </td>
                    @endif
                    <td class="px-4 py-4 whitespace-nowrap text-sm text-gray-500 text-center font-medium">
                        {{ ($mahasiswas->currentPage() - 1) * $mahasiswas->perPage() + $index + 1 }}
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-mono font-bold text-gray-900">{{ $m->nim }}</td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600 uppercase">{{ $m->nama }}</td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                        <span class="font-bold text-indigo-600">{{ $m->angkatan }}</span> - {{ $m->prodi }} 
                        <span class="ml-2 px-2 py-0.5 bg-gray-100 rounded text-gray-600 font-bold">{{ $m->kelas ?? '-' }}</span>
                    </td>

                    {{-- HANYA KAPRODI: Isi Kolom Aksi --}}
                    @if(Auth::user()->isKaprodiOrSetara())
                        <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                            <button wire:click="editMahasiswa({{ $m->id }})" class="text-indigo-600 hover:text-indigo-900 mr-3 font-bold">Edit</button>
                            <button wire:click="confirmMahasiswaDeletion({{ $m->id }})" class="text-red-600 hover:text-red-900 font-bold">Hapus</button>
                        </td>
                    @endif
                </tr>
            @empty
                <tr>
                    {{-- Colspan dinamis: 6 kolom jika Kaprodi, 4 kolom jika role lain --}}
                    <td colspan="{{ Auth::user()->isKaprodiOrSetara() ? 6 : 4 }}" class="px-6 py-10 text-center text-gray-400 italic">
                        Data mahasiswa tidak ditemukan.
                    </td>
                </tr>
            @endforelse
        </tbody>
    </table>
</div>

    <div class="mt-4 flex flex-col sm:flex-row items-center justify-between gap-3">
        <p class="text-xs text-gray-500">
            Menampilkan
            <span class="font-bold text-gray-700">{{ $mahasiswas->firstItem() ?? 0 }}</span>
            &ndash;
            <span class="font-bold text-gray-700">{{ $mahasiswas->lastItem() ?? 0 }}</span>
            dari
            <span class="font-bold text-indigo-600">{{ $mahasiswas->total() }}</span>
            mahasiswa
            @if($showAll)<span class="ml-1 px-1.5 py-0.5 text-[10px] bg-indigo-100 text-indigo-700 rounded font-bold">SEMUA</span>@endif
        </p>
        <div>{{ $mahasiswas->links() }}</div>
    </div>

    {{-- MODAL IMPORT --}}
    <x-dialog-modal wire:model="confirmingImport">
        <x-slot name="title">Import Data Mahasiswa</x-slot>
        <x-slot name="content">
            <div class="mb-4"><x-secondary-button wire:click="downloadTemplate" class="text-xs">Download Template Excel</x-secondary-button></div>
            <div class="bg-blue-50 p-3 rounded text-[11px] text-blue-700 border border-blue-200 mb-4">
                Urutan Kolom Excel: <b>ID, NIM, NAMA, ANGKATAN, PRODI, KELAS</b>
            </div>
            <div class="mt-4">
                <x-label value="Pilih File Excel" />
                <x-file-upload id="file_import" wire:model="file_import" />
                <x-input-error for="file_import" class="mt-2" />
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingImport', false)">Batal</x-secondary-button>
            <x-button class="ml-2 bg-indigo-600" wire:click="importProses">Import Sekarang</x-button>
        </x-slot>
    </x-dialog-modal>

    {{-- MODAL TAMBAH/EDIT --}}
    <x-dialog-modal wire:model="confirmingMahasiswaAddition">
        <x-slot name="title">{{ $mahasiswaId ? 'Edit Data Mahasiswa' : 'Tambah Mahasiswa Baru' }}</x-slot>
        <x-slot name="content">
            <div class="grid grid-cols-1 gap-4">
                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <x-label for="nim" value="NIM" />
                        <x-input id="nim" type="text" class="mt-1 block w-full" wire:model="nim" />
                        <x-input-error for="nim" class="mt-2" />
                    </div>
                    <div>
                        <x-label for="kelas" value="Kelas" />
                        <x-input id="kelas" type="text" class="mt-1 block w-full" wire:model="kelas" placeholder="Contoh: A, B, atau Reguler" />
                        <x-input-error for="kelas" class="mt-2" />
                    </div>
                </div>
                <div>
                    <x-label for="nama" value="Nama Lengkap" />
                    <x-input id="nama" type="text" class="mt-1 block w-full uppercase" wire:model="nama" />
                    <x-input-error for="nama" class="mt-2" />
                </div>
                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <x-label for="prodi" value="Program Studi" />
                        <select id="prodi" wire:model.live="prodi" class="mt-1 block w-full border-gray-300 focus:border-indigo-500 focus:ring-indigo-500 rounded-md shadow-sm text-sm">
                            <option value="">-- Pilih Prodi --</option>
                            @foreach($list_prodi as $p)
                                <option value="{{ $p->nama_prodi }}">{{ $p->nama_prodi }}</option>
                            @endforeach
                        </select>
                        <x-input-error for="prodi" class="mt-2" />
                    </div>
                    <div>
                        <x-label for="angkatan" value="Angkatan" />
                        <x-input id="angkatan" type="text" class="mt-1 block w-full" wire:model="angkatan" placeholder="2024" />
                        <x-input-error for="angkatan" class="mt-2" />
                    </div>
                </div>
            </div>
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingMahasiswaAddition', false)">Batal</x-secondary-button>
            <x-button class="ms-3 bg-indigo-600" wire:click="saveMahasiswa">Simpan</x-button>
        </x-slot>
    </x-dialog-modal>

    {{-- MODAL HAPUS BANYAK --}}
    <x-confirmation-modal wire:model="confirmingBulkDeletion">
        <x-slot name="title">Hapus Mahasiswa Terpilih</x-slot>
        <x-slot name="content">
            Apakah Anda yakin ingin menghapus <strong>{{ count($selectedIds) }}</strong> mahasiswa terpilih? Tindakan ini tidak dapat dibatalkan.
        </x-slot>
        <x-slot name="footer">
            <x-secondary-button wire:click="$set('confirmingBulkDeletion', false)">Batal</x-secondary-button>
            <x-danger-button class="ml-2" wire:click="deleteSelected">Ya, Hapus</x-danger-button>
        </x-slot>
    </x-confirmation-modal>
</div>