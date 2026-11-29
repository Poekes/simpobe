<?php

namespace App\Helpers;

use Illuminate\Support\Facades\DB;
use OpenSpout\Common\Entity\Row;
use OpenSpout\Writer\XLSX\Writer;
use Symfony\Component\HttpFoundation\BinaryFileResponse;

class ExcelExportHelper
{
    public static function exportTable(string $table, string $prodi, ?int $kurikulumId): BinaryFileResponse
    {
        $mappings = [
            'bahan_kajian' => [
                'table' => 'bahan_kajian',
                'columns' => ['id', 'kode_bk', 'bahan_kajian', 'deskripsi', 'referensi', 'knowledge_area', 'prodi'],
            ],
            'bk_mk' => [
                'table' => 'bk_mk',
                'columns' => ['id', 'kode_mk', 'kode_bk', 'prodi'],
            ],
            'cpl_bk' => [
                'table' => 'cpl_bk',
                'columns' => ['id', 'kode_bk', 'kode_cpl', 'prodi'],
            ],
            'cpl_bk_mk' => [
                'table' => 'cpl_bk_mk',
                'columns' => ['id', 'kode_bk', 'kode_cpl', 'kode_mk', 'prodi'],
            ],
            'cpl_cpmk' => [
                'table' => 'cpl_cpmk',
                'columns' => ['id', 'kode_cpl', 'kode_cpmk', 'kode_mk', 'prodi'],
            ],
            'cpl_mk' => [
                'table' => 'cpl_mk',
                'columns' => ['id', 'kode_cpl', 'kode_mk', 'prodi'],
            ],
            'cpl_pl' => [
                'table' => 'cpl_pl',
                'columns' => ['id', 'kode_cpl', 'kode_pl', 'prodi'],
            ],
            'cpl_prodi' => [
                'table' => 'cpl_prodi',
                'columns' => ['id', 'kode_cpl', 'deskripsi_cpl', 'prodi'],
            ],
            'cpmk' => [
                'table' => 'cpmk',
                'columns' => ['id', 'kode_cpmk', 'deskripsi_cpmk', 'prodi'],
            ],
            'mata_kuliah' => [
                'table' => 'mata_kuliah',
                'columns' => ['id', 'kode_mk', 'nama_mk', 'deskripsi', 'sks', 'sks_teori', 'sks_praktik', 'smt', 'prodi'],
            ],
            'metode_penilaian' => [
                'table' => 'metode_penilaian',
                'columns' => ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'mbkm', 'kehadiran', 'tugas', 'quiz', 'uts', 'uas', 'praktik', 'prodi'],
            ],
            'organisasi_mk' => [
                'table' => 'organisasi_mk',
                'columns' => ['id', 'kode_mk', 'kategori', 'prodi'],
            ],
            'pemetaan_mk_cpl_cpmk' => [
                'table' => 'pemetaan_mk_cpl_cpmk',
                'columns' => ['id', 'kode_mk', 'kode_cpl', 'kode_cpmk', 'prodi'],
            ],
            'profil_lulusan' => [
                'table' => 'profil_lulusan',
                'columns' => ['id', 'kode_pl', 'deskripsi_pl', 'profesi', 'prodi'],
            ],
            'relasi_capaian' => [
                'table' => 'relasi_capaian',
                'columns' => ['id', 'kode_mk', 'kode_cpl', 'kode_cpmk', 'kode_sub_cpmk', 'prodi'],
            ],
            'sub_cpmk' => [
                'table' => 'sub_cpmk',
                'columns' => ['id', 'kode_sub_cpmk', 'uraian_sub_cpmk', 'materi_pembelajaran', 'prodi'],
            ],
        ];

        if (! isset($mappings[$table])) {
            abort(404, "Table mapping not found for: {$table}");
        }

        $config = $mappings[$table];
        $dbTable = $config['table'];
        $columns = $config['columns'];

        $headers = $columns;
        if ($table === 'metode_penilaian') {
            if ($prodi === 'S1 Kebidanan' || $prodi === 'D4 Keperawatan Anestesiologi') {
                $headers = ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'Kampus Berdampak', 'Kehadiran', 'Tugas', 'Quiz', 'Evaluasi 1', 'Evaluasi 2', 'Praktik/ Unjuk Kerja', 'prodi'];
            } elseif ($prodi === 'S1 Farmasi' || $prodi === 'Profesi Apoteker') {
                $headers = ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'Kampus Berdampak', 'Partisipasi', 'Tugas', 'Quiz', 'Ujian Teori', 'Unjuk Kerja Praktik', 'Ujian Praktik', 'prodi'];
            } elseif ($prodi === 'S1 Hukum') {
                $headers = ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'Kampus Berdampak', 'Partisipasi', 'Observasi', 'Unjuk Kerja', 'UTS', 'UAS', 'Tes Lisan', 'prodi'];
            } elseif ($prodi === 'Profesi Ners') {
                $columns = ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'mbkm', 'kehadiran', 'tugas', 'uts', 'praktik', 'prodi'];
                $headers = ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'Kampus Berdampak', 'Partisipasi - Analisis', 'Observasi', 'Tes Tulis', 'Praktik/ Unjuk Kerja', 'prodi'];
            } else {
                $headers = ['id', 'kode_mk', 'kode_cpmk', 'kode_sub_cpmk', 'Kampus Berdampak', 'Kehadiran', 'Tugas', 'Quiz', 'UTS', 'UAS', 'Praktik', 'prodi'];
            }
        } else {
            // Apply Kampus Berdampak to all tables that might have mbkm/nilai_mbkm headers
            $headers = array_map(function ($col) {
                if ($col === 'mbkm' || $col === 'nilai_mbkm') {
                    return 'Kampus Berdampak';
                }

                return $col;
            }, $headers);
        }

        // Query the database
        $query = DB::table($dbTable)->where('prodi', $prodi);
        if ($kurikulumId) {
            $query->where('kurikulum_id', $kurikulumId);
        }
        $records = $query->get();

        // Generate Excel file
        $tempFile = tempnam(sys_get_temp_dir(), 'export_').'.xlsx';
        $writer = new Writer;
        $writer->openToFile($tempFile);

        // Header Row
        $writer->addRow(Row::fromValues($headers));

        // Data Rows
        foreach ($records as $record) {
            $rowData = [];
            foreach ($columns as $col) {
                $rowData[] = $record->{$col} ?? '';
            }
            $writer->addRow(Row::fromValues($rowData));
        }

        $writer->close();

        // Convert key table name to Title Case for file name
        $nameParts = explode('_', $table);
        $titleName = implode(' ', array_map('ucfirst', $nameParts));
        $fileName = 'Template_'.$titleName.'.xlsx';

        return response()->download($tempFile, $fileName)->deleteFileAfterSend(true);
    }
}
