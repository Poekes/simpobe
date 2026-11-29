<?php

namespace App\Http\Controllers;

use App\Models\Cpl;
use App\Models\MataKuliah;
use App\Models\ProfilLulusan;
use Illuminate\Support\Facades\Auth;

class DashboardController extends Controller
{
    public function index()
    {
        // 1. Ambil prodi dari user yang login atau prodi tunggal aktif (S1 Informatika)
        $prodi = optional(Auth::user()->profil)->prodi ?: \App\Models\Prodi::currentName();

        // 2. Ambil data kurikulum aktif
        $activeKurikulum = \App\Models\Kurikulum::where('is_aktif', true)
            ->orderBy('tahun', 'desc')
            ->first()
            ?? \App\Models\Kurikulum::orderBy('tahun', 'desc')->first();

        $kurikulumId = $activeKurikulum?->id;

        // 3. Ambil data Mata Kuliah berdasarkan prodi & kurikulum user
        $query_mk = MataKuliah::query();
        if ($kurikulumId) {
            $query_mk->where('kurikulum_id', $kurikulumId);
        } else {
            $query_mk->where(function ($q) use ($prodi) {
                $q->where('prodi', $prodi)
                    ->orWhere('prodi', 'S1 Informatika');
            });
        }

        $total_mk_all = (clone $query_mk)->count();
        $total_sks_all = (int) (clone $query_mk)->sum('sks');

        // Calculation: Wajib + 4 Pilihan
        $mkWajib = (clone $query_mk)->where('is_pilihan', false)->get();
        $mkPilihanAll = (clone $query_mk)->where('is_pilihan', true)->get();

        $preferredSampleNames = [
            'Deep Learning (pilihan)',
            'Sistem Pendukung Keputusan (pilihan)',
            'Natural Language Processing (pilihan)',
            'Computer Vision (Pilihan)',
            'Penjaminan Kualitas Perangkat Lunak (pilihan)',
        ];

        $mkPilihan4 = $mkPilihanAll->sortBy(function ($item) use ($preferredSampleNames) {
            $idx = array_search(strtolower(trim($item->nama_mk)), array_map('strtolower', $preferredSampleNames));

            return $idx !== false ? $idx : 999;
        })->take(4)->values();

        $sksTeoriWajib = (int) $mkWajib->sum('sks_teori');
        $sksPraktikWajib = (int) $mkWajib->sum('sks_praktik');
        $sksTotalWajib = (int) $mkWajib->sum('sks');

        $sksTeoriPilihan = (int) $mkPilihan4->sum('sks_teori');
        $sksPraktikPilihan = (int) $mkPilihan4->sum('sks_praktik');
        $sksTotalPilihan = (int) $mkPilihan4->sum('sks');

        $sksTeoriTotal = $sksTeoriWajib + $sksTeoriPilihan;
        $sksPraktikTotal = $sksPraktikWajib + $sksPraktikPilihan;
        $sksGrandTotal = $sksTotalWajib + $sksTotalPilihan;

        // 5. Filter Profil Lulusan & CPL berdasarkan prodi & kurikulum yang sama
        $query_pl = ProfilLulusan::where('prodi', $prodi);
        $query_cpl = Cpl::where('prodi', $prodi);
        if ($kurikulumId) {
            $query_pl->where('kurikulum_id', $kurikulumId);
            $query_cpl->where('kurikulum_id', $kurikulumId);
        }

        return view('dashboard', [
            'total_mk' => $total_mk_all,
            'total_sks' => $total_sks_all,
            'profil_lulusan' => $query_pl->get(),
            'cpl_prodi' => $query_cpl->get(),
            'prodi_name' => $prodi,
            'stat_sks' => [
                'teori_total' => $sksTeoriTotal,
                'praktik_total' => $sksPraktikTotal,
                'grand_total' => $sksGrandTotal,
                'teori_wajib' => $sksTeoriWajib,
                'praktik_wajib' => $sksPraktikWajib,
                'total_wajib' => $sksTotalWajib,
                'count_wajib' => $mkWajib->count(),
                'teori_pilihan' => $sksTeoriPilihan,
                'praktik_pilihan' => $sksPraktikPilihan,
                'total_pilihan' => $sksTotalPilihan,
                'count_pilihan_diambil' => $mkPilihan4->count(),
                'count_pilihan_total' => $mkPilihanAll->count(),
                'pilihan_mks' => $mkPilihan4,
            ],
        ]);
    }
}
