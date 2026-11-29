<?php

namespace App\Http\Controllers;

use App\Models\Cpl;
use App\Models\Kurikulum;
use App\Models\Mahasiswa;
use App\Models\RelasiCapaian;
use App\Models\User;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Http\Response;
use Illuminate\Support\Facades\Auth;

class KetercapaianCplController extends Controller
{
    public function index(): \Illuminate\Contracts\View\View
    {
        return view('ketercapaian-cpl.index');
    }

    public function downloadPdf(Request $request): Response
    {
        $angkatan = $request->get('angkatan');
        $kurikulumId = $request->get('kurikulum_id');
        $search = $request->get('search');
        $kelas = $request->get('kelas');

        $prodi = Auth::user()->profil->prodi ?? null;

        if (! $angkatan || ! $kurikulumId || ! $prodi) {
            abort(400, 'Parameter filter tidak lengkap.');
        }

        $kurikulum = Kurikulum::find($kurikulumId);
        $list_cpl = Cpl::where('prodi', $prodi)
            ->where('kurikulum_id', $kurikulumId)
            ->orderBy('kode_cpl', 'asc')
            ->get();

        $petaCpl = RelasiCapaian::whereHas('cpl', function ($q) use ($prodi, $kurikulumId) {
            $q->where('prodi', $prodi)
                ->where('kurikulum_id', $kurikulumId);
        })->get()->groupBy('kode_cpl');

        $query = Mahasiswa::where('angkatan', $angkatan)
            ->where('prodi', $prodi)
            ->when($kelas, fn ($q) => $q->where('kelas', $kelas))
            ->with(['penilaian']);

        if ($search) {
            $query->where(function ($q) use ($search) {
                $q->where('nama', 'like', '%'.$search.'%')
                    ->orWhere('nim', 'like', '%'.$search.'%');
            });
        }

        $results = $query->get()->map(function ($mhs) use ($petaCpl, $list_cpl) {
            $hasilCpl = [];
            foreach ($list_cpl as $cpl) {
                $listRelasi = $petaCpl->get($cpl->kode_cpl);
                if ($listRelasi) {
                    $uniqueMk = $listRelasi->pluck('kode_mk')->unique();
                    $avgNilai = $mhs->penilaian->whereIn('kode_mk', $uniqueMk)->avg('nilai_akhir');
                    $hasilCpl[$cpl->kode_cpl] = $avgNilai ? number_format($avgNilai, 2) : 0;
                } else {
                    $hasilCpl[$cpl->kode_cpl] = 0;
                }
            }

            return [
                'nim' => $mhs->nim,
                'nama' => $mhs->nama,
                'prodi' => $mhs->prodi,
                'cpl' => $hasilCpl,
            ];
        });

        $kaprodi = User::with('profil')
            ->whereHas('profil', function ($q) use ($prodi) {
                $q->where('jabatan_struktural', 'Kaprodi')
                    ->where('prodi', $prodi);
            })->first();

        $service = new \App\Services\CplAnalysisService;
        $analisisData = $service->generateAnalysis($list_cpl, $results->toArray());

        $data = [
            'angkatan' => $angkatan,
            'kelas' => $kelas,
            'prodi' => $prodi,
            'list_cpl' => $list_cpl,
            'search_results' => $results->toArray(),
            'kurikulum' => $kurikulum,
            'kaprodi' => $kaprodi,
            'analisisData' => $analisisData,
        ];

        $pdf = Pdf::loadView('pdf.ketercapaian-cpl', $data);
        $pdf->setPaper('a4', 'landscape');

        return $pdf->stream('Laporan_Ketercapaian_CPL_'.$angkatan.'.pdf');
    }
}
