<?php

namespace App\Http\Controllers;

use App\Models\Cpl;
use App\Models\Kurikulum;
use App\Models\Mahasiswa;
use App\Models\MetodePenilaian;
use App\Models\RelasiCapaian;
use App\Models\User;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\Support\Facades\Auth;

class AnalisisCplController extends Controller
{
    public function index(): \Illuminate\Contracts\View\View
    {
        return view('analisis-cpl.index');
    }

    public function downloadPdf(Request $request): Response
    {
        $angkatan = $request->get('angkatan');
        $selected_cpl = $request->get('selected_cpl');
        $kurikulumId = $request->get('kurikulum_id');
        $kelas = $request->get('kelas');

        $prodi = Auth::user()->profil->prodi ?? null;

        if (! $angkatan || ! $selected_cpl || ! $kurikulumId || ! $prodi) {
            abort(400, 'Parameter filter tidak lengkap.');
        }

        $kurikulum = Kurikulum::find($kurikulumId);
        $cpl = Cpl::where('kode_cpl', $selected_cpl)
            ->where('prodi', $prodi)
            ->where('kurikulum_id', $kurikulumId)
            ->first();

        $relasi = RelasiCapaian::where('kode_cpl', $selected_cpl)
            ->where('prodi', $prodi)
            ->where('kurikulum_id', $kurikulumId)
            ->with(['mataKuliah'])->get();

        $uniqueMk = $relasi->pluck('kode_mk')->unique();

        $komponen_penilaian = MetodePenilaian::whereIn('kode_mk', $uniqueMk)
            ->whereIn('kode_cpmk', $relasi->pluck('kode_cpmk'))
            ->with(['mataKuliah'])->get();

        $total_skor_maks = $komponen_penilaian->sum(function ($kp) {
            return $kp->mbkm + $kp->kehadiran + $kp->tugas + $kp->quiz + $kp->uts + $kp->uas + $kp->praktik;
        });

        $mahasiswas = Mahasiswa::where('angkatan', $angkatan)
            ->where('prodi', $prodi)
            ->when($kelas, fn ($q) => $q->where('kelas', $kelas))
            ->with(['penilaian'])->get();

        $mahasiswa_list = [];
        $stats = ['Tinggi' => 0, 'Sedang' => 0, 'Rendah' => 0, 'Tidak Tercapai' => 0, 'Belum Ditempuh' => 0];

        foreach ($mahasiswas as $mhs) {
            $nilai_per_cpmk = [];
            $total_nilai_kumulatif = 0;
            $count_cpmk_taken = 0;

            foreach ($komponen_penilaian as $kp) {
                $nilaiMhs = $mhs->penilaian->where('kode_mk', $kp->kode_mk)->first();
                $skor = $nilaiMhs ? (float) $nilaiMhs->nilai_akhir : 0;
                $nilai_per_cpmk[] = ['skor' => $skor];

                if ($skor > 0) {
                    $total_nilai_kumulatif += $skor;
                    $count_cpmk_taken++;
                }
            }

            $nilai_akhir_cpl = $count_cpmk_taken > 0 ? ($total_nilai_kumulatif / $count_cpmk_taken) : 0;

            if ($count_cpmk_taken === 0 || $nilai_akhir_cpl == 0) {
                $predikat = 'Belum Ditempuh';
            } elseif ($nilai_akhir_cpl >= 80) {
                $predikat = 'Tinggi';
            } elseif ($nilai_akhir_cpl >= 60) {
                $predikat = 'Sedang';
            } elseif ($nilai_akhir_cpl >= 40) {
                $predikat = 'Rendah';
            } else {
                $predikat = 'Tidak Tercapai';
            }

            if (! isset($stats[$predikat])) {
                $stats[$predikat] = 0;
            }
            $stats[$predikat]++;

            $mahasiswa_list[] = [
                'nim' => $mhs->nim,
                'nama' => $mhs->nama,
                'items' => $nilai_per_cpmk,
                'nilai_akhir' => number_format($nilai_akhir_cpl, 2),
                'predikat' => $predikat,
            ];
        }

        $kaprodi = User::with('profil')
            ->whereHas('profil', function ($q) use ($prodi) {
                $q->where('jabatan_struktural', 'Kaprodi')
                    ->where('prodi', $prodi);
            })->first();

        $service = new \App\Services\CplAnalysisService;
        $analisisData = $service->generateSingleCplAnalysis($cpl, $komponen_penilaian, $mahasiswa_list);

        $data = [
            'angkatan' => $angkatan,
            'kelas' => $kelas,
            'selected_cpl' => $selected_cpl,
            'cpl' => $cpl,
            'prodi' => $prodi,
            'kurikulum' => $kurikulum,
            'komponen_penilaian' => $komponen_penilaian,
            'total_skor_maks' => $total_skor_maks,
            'mahasiswa_list' => $mahasiswa_list,
            'stats' => $stats,
            'kaprodi' => $kaprodi,
            'analisisData' => $analisisData,
        ];

        $pdf = Pdf::loadView('pdf.analisis-cpl', $data);
        $pdf->setPaper('a4', 'landscape');

        return $pdf->stream('Analisis_CPL_'.$selected_cpl.'_'.$angkatan.'.pdf');
    }
}
