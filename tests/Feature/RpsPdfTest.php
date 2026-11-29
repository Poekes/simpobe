<?php

namespace Tests\Feature;

use App\Models\Fakultas;
use App\Models\MataKuliah;
use App\Models\Prodi;
use App\Models\Rps;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class RpsPdfTest extends TestCase
{
    use RefreshDatabase;

    public function test_user_can_view_rps_pdf(): void
    {
        $this->withoutExceptionHandling();
        // 1. Setup User
        $user = User::factory()->create();

        // 2. Setup Fakultas
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        // 3. Setup Prodi
        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        // Setup Kurikulum
        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        // 4. Setup Mata Kuliah
        $mk = MataKuliah::create([
            'kode_mk' => 'MK101',
            'nama_mk' => 'Pemrograman Web I',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        // 5. Setup RPS
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Original Description',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'prasyarat_kode_mk' => null,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        // 6. Setup RpsDetail with JSON array for metode_penilaian
        \App\Models\RpsDetail::create([
            'rps_id' => $rps->id,
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => '2026-06-23 08:00 - 10:00',
            'sub_cpmk' => 'Sub-CPMK 1',
            'indikator' => 'Indikator 1',
            'metode_penilaian' => json_encode(['Tugas', 'UTS']),
            'metode_pembelajaran' => 'PBL',
            'pengalaman_belajar' => 'Diskusi',
            'pustaka' => 'Buku A',
            'bobot' => 5,
            'pengampu_id' => $user->id,
        ]);

        // Act
        $response = $this->actingAs($user)
            ->get(route('rps.pdf', ['id' => $rps->id]));

        // Assert
        $response->assertStatus(200);
        $response->assertHeader('Content-Type', 'application/pdf');
    }

    public function test_user_can_view_rps_manual(): void
    {
        $this->withoutExceptionHandling();
        $user = User::factory()->create();

        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);

        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);

        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);

        $mk = MataKuliah::create([
            'kode_mk' => 'MK101M',
            'nama_mk' => 'Pemrograman Web Manual',
            'sks' => 3,
            'smt' => 2,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Manual Description',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $response = $this->actingAs($user)
            ->get(route('rps.manual', ['id' => $rps->id]));

        $response->assertStatus(200);
        $response->assertSee('Cetak / Download PDF');
        $response->assertSee('floating-menu');
    }

    public function test_rps_pdf_rancangan_soal_ujian_displays_decimal_bobot_and_ceiling_total(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST']);
        $prodi = Prodi::create(['nama_prodi' => 'Informatika', 'kode_prodi' => 'INF', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'MK102', 'nama_mk' => 'Pemrograman Web II', 'sks' => 3, 'smt' => 3, 'sks_teori' => 2, 'sks_praktik' => 1, 'kurikulum_id' => $kurikulum->id]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => ['Buku A'],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsUjian::create([
            'rps_id' => $rps->id,
            'tipe' => 'UTS',
            'materi' => [
                'tujuan' => 'Tujuan UTS',
                'ruang_lingkup' => 'Ruang Lingkup UTS',
                'soal' => [
                    1 => [
                        'jumlah_soal' => 2,
                        'level_kognitif' => 'C3',
                        'tipe_soal' => 'Essay',
                        'bobot' => 12.5,
                    ],
                    2 => [
                        'jumlah_soal' => 2,
                        'level_kognitif' => 'C4',
                        'tipe_soal' => 'Essay',
                        'bobot' => 12.3,
                    ],
                ],
            ],
            'jumlah_soal' => 4,
            'tipe_soal' => 'Essay',
        ]);

        $details = [
            'cover' => true, 'visiMisiUniv' => true, 'visiMisiFak' => true, 'visiMisiProdi' => true,
            'identitasMk' => true, 'pengesahan' => true, 'cpl' => true, 'cpmk' => true, 'subCpmk' => true,
            'korelasi' => true, 'penilaian' => true, 'deskripsi' => true, 'bahanKajian' => true,
            'pustaka' => true, 'dosen' => true, 'rancangan' => true, 'tugas' => true, 'ujian' => true,
        ];

        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'ujian', 'details']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '29 Juli 2026',
            'tglDibuat' => '29 Juli 2026',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        // Decimal row bobots should be present
        $this->assertStringContainsString('12.5%', $html);
        $this->assertStringContainsString('12.3%', $html);

        // Total bobot: 12.5 + 12.3 = 24.8 => ceil(24.8) = 25
        $this->assertStringContainsString('25%', $html);
    }

    public function test_pdf_renders_pustaka_penelitian_in_bold_and_waktu_double_enters(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create([
            'nama_fakultas' => 'Fakultas Sains dan Teknologi',
            'kode_fakultas' => 'FST',
        ]);
        $prodi = Prodi::create([
            'nama_prodi' => 'Informatika',
            'kode_prodi' => 'INF',
            'jenjang' => 'S1',
            'fakultas_id' => $fakultas->id,
        ]);
        $kurikulum = \App\Models\Kurikulum::create([
            'prodi_id' => $prodi->id,
            'nama_kurikulum' => 'Kurikulum Default',
            'tahun' => 2026,
            'is_aktif' => true,
        ]);
        $mk = MataKuliah::create([
            'kode_mk' => 'MK102',
            'nama_mk' => 'Pemrograman Web II',
            'sks' => 3,
            'smt' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'kurikulum_id' => $kurikulum->id,
        ]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi RPS',
            'bahan_kajian' => ['Bahan 1'],
            'pustaka' => [
                'Buku Umum 2024',
                'Jurnal Penelitian Terapan [Hasil Penelitian]',
                'Modul Pengabdian [Hasil PkM]',
            ],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $rps->details()->create([
            'minggu' => 1,
            'pertemuan' => 1,
            'waktu' => "Kelas A: Senin, 01-Sep-2026 (08:00-09:40) - Lab 101\nKelas B: Selasa, 02-Sep-2026 (10:00-11:40) - Ruang 202",
            'pengampu_id' => $user->id,
        ]);

        $details = [
            'cover' => true,
            'visiMisiUniv' => true,
            'visiMisiFak' => true,
            'visiMisiProdi' => true,
            'identitasMk' => true,
            'pengesahan' => true,
            'cpl' => true,
            'cpmk' => true,
            'subCpmk' => true,
            'korelasi' => true,
            'penilaian' => true,
            'deskripsi' => true,
            'bahanKajian' => true,
            'pustaka' => true,
            'dosen' => true,
            'rancangan' => true,
            'tugas' => true,
            'ujian' => true,
        ];

        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'ujian', 'details']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '29 Juli 2026',
            'tglDibuat' => '29 Juli 2026',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        // Check bold formatting for Research & PkM references
        $this->assertStringContainsString('<strong>Jurnal Penelitian Terapan [Hasil Penelitian]</strong>', $html);
        $this->assertStringContainsString('<strong>Modul Pengabdian [Hasil PkM]</strong>', $html);

        // Check line break (<br><br>) before Kelas B
        $this->assertStringContainsString('Kelas A: Senin, 01-Sep-2026 (08:00-09:40) - Lab 101<br><br>Kelas B: Selasa, 02-Sep-2026 (10:00-11:40) - Ruang 202', $html);
    }

    public function test_rps_pdf_renders_manual_exam_questions(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST2']);
        $prodi = Prodi::create(['nama_prodi' => 'Informatika', 'kode_prodi' => 'INF2', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'MK109', 'nama_mk' => 'Kecerdasan Buatan', 'sks' => 3, 'smt' => 5, 'sks_teori' => 3, 'sks_praktik' => 0, 'kurikulum_id' => $kurikulum->id]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'deskripsi' => 'Deskripsi MK',
            'bahan_kajian' => ['AI Basics'],
            'pustaka' => ['Buku AI'],
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        \App\Models\RpsUjian::create([
            'rps_id' => $rps->id,
            'tipe' => 'UTS',
            'materi' => [
                'tujuan' => 'Tujuan Soal Manual',
                'ruang_lingkup' => 'Lingkup Soal Manual',
                'soal' => [
                    'manual_uts_1' => [
                        'pertemuan' => 'Manual 1',
                        'jumlah_soal' => 5,
                        'level_kognitif' => 'C3 - Aplikasi',
                        'tipe_soal' => 'Studi Kasus AI',
                        'bobot' => 50,
                    ],
                ],
            ],
            'jumlah_soal' => 5,
            'tipe_soal' => 'Studi Kasus AI',
        ]);

        $details = [
            'cover' => true, 'visiMisiUniv' => true, 'visiMisiFak' => true, 'visiMisiProdi' => true,
            'identitasMk' => true, 'pengesahan' => true, 'cpl' => true, 'cpmk' => true, 'subCpmk' => true,
            'korelasi' => true, 'penilaian' => true, 'deskripsi' => true, 'bahanKajian' => true,
            'pustaka' => true, 'dosen' => true, 'rancangan' => true, 'tugas' => true, 'ujian' => true,
        ];

        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'ujian', 'details']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '29 Juli 2026',
            'tglDibuat' => '29 Juli 2026',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        $this->assertStringContainsString('Manual 1', $html);
        $this->assertStringContainsString('Studi Kasus AI', $html);
        $this->assertStringContainsString('Tujuan Soal Manual', $html);
    }

    public function test_pdf_renders_multiple_dosen_pengampu(): void
    {
        $user1 = User::factory()->create(['name' => 'Dr. Alpha']);
        $user2 = User::factory()->create(['name' => 'Prof. Beta']);
        $mk = MataKuliah::create([
            'kode_mk' => 'MK999',
            'nama_mk' => 'Pengujian Tim Dosen',
            'sks' => 3,
            'smt' => 1,
        ]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
        ]);
        $rps->pengampu()->attach([$user1->id, $user2->id]);
        $rps->details()->create([
            'minggu' => 1,
            'pertemuan' => '1',
            'waktu' => 'Senin, 08:00',
            'sub_cpmk' => 'Sub-CPMK 1',
            'indikator' => 'Indikator 1',
            'kriteria' => 'Tugas',
            'metode_pembelajaran' => 'Diskusi',
            'materi' => 'Materi Pertemuan 1',
            'bobot' => 5,
            'pengampu_id' => $user1->id,
            'pengampu_ids' => json_encode([$user1->id, $user2->id]),
        ]);

        $details = [
            'cover' => true, 'visiMisiUniv' => true, 'visiMisiFak' => true, 'visiMisiProdi' => true,
            'identitasMk' => true, 'pengesahan' => true, 'cpl' => true, 'cpmk' => true, 'subCpmk' => true,
            'korelasi' => true, 'penilaian' => true, 'deskripsi' => true, 'bahanKajian' => true,
            'pustaka' => true, 'dosen' => true, 'rancangan' => true, 'tugas' => true, 'ujian' => true,
        ];
        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'details', 'pengampu']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '2026-08-19',
            'tglDibuat' => '2026-08-19',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        $this->assertStringContainsString('Dr. Alpha', $html);
        $this->assertStringContainsString('Prof. Beta', $html);
    }

    public function test_rps_pdf_renders_correct_program_label_for_different_prodi_jenjang(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Kesehatan', 'kode_fakultas' => 'FKES']);

        // 1. D4 Prodi
        $d4Prodi = Prodi::create(['nama_prodi' => 'D4 Keperawatan Anestesiologi', 'kode_prodi' => 'ANES-D4', 'jenjang' => 'D4', 'fakultas_id' => $fakultas->id]);
        $this->assertEquals('Program Sarjana Terapan', $d4Prodi->program_label);

        // 2. D3 Prodi
        $d3Prodi = Prodi::create(['nama_prodi' => 'D3 Keperawatan', 'kode_prodi' => 'KEP-D3', 'jenjang' => 'D3', 'fakultas_id' => $fakultas->id]);
        $this->assertEquals('Program Diploma', $d3Prodi->program_label);

        // 3. Profesi Prodi
        $profesiProdi = Prodi::create(['nama_prodi' => 'Profesi Ners', 'kode_prodi' => 'NERS-P', 'jenjang' => 'Profesi', 'fakultas_id' => $fakultas->id]);
        $this->assertEquals('Program Profesi', $profesiProdi->program_label);

        // 4. S1 Prodi
        $s1Prodi = Prodi::create(['nama_prodi' => 'S1 Keperawatan', 'kode_prodi' => 'KEP-S1', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $this->assertEquals('Program Sarjana', $s1Prodi->program_label);

        // Check PDF view rendering for D4
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $d4Prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'MK-D4', 'nama_mk' => 'Asuhan Anestesi', 'sks' => 3, 'smt' => 1, 'kurikulum_id' => $kurikulum->id]);
        $rps = Rps::create(['kode_mk' => $mk->kode_mk, 'koordinator_id' => $user->id, 'user_id' => $user->id, 'prodi_id' => $d4Prodi->id, 'tahun_ajaran' => '2025/2026']);

        $details = [
            'cover' => true, 'visiMisiUniv' => true, 'visiMisiFak' => true, 'visiMisiProdi' => true,
            'identitasMk' => true, 'pengesahan' => true, 'cpl' => true, 'cpmk' => true, 'subCpmk' => true,
            'korelasi' => true, 'penilaian' => true, 'deskripsi' => true, 'bahanKajian' => true,
            'pustaka' => true, 'dosen' => true, 'rancangan' => true, 'tugas' => true, 'ujian' => true,
        ];

        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi']),
            'siteSetting' => null,
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'koordinatorName' => 'Dr. Anestesi',
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '2026-09-01',
            'tglDibuat' => '2026-09-01',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        $this->assertStringContainsString('PROGRAM SARJANA TERAPAN', $html);
    }

    public function test_scalsa_cpl_cpmk_resolution(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Kebidanan 2', 'kode_fakultas' => 'FKEB2']);
        $prodi = Prodi::create(['nama_prodi' => 'Kebidanan 2', 'kode_prodi' => 'KBD2', 'jenjang' => 'D3', 'fakultas_id' => $fakultas->id]);
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);

        $mk = MataKuliah::create(['kode_mk' => 'OBSTETRI01', 'nama_mk' => 'Obstetri', 'sks' => 2, 'smt' => 2, 'kurikulum_id' => $kurikulum->id]);
        $rps = Rps::create(['kode_mk' => $mk->kode_mk, 'koordinator_id' => $user->id, 'user_id' => $user->id, 'prodi_id' => $prodi->id, 'tahun_ajaran' => '2025/2026']);

        $cpl = \App\Models\Cpl::create(['kode_cpl' => 'CPL-SCL-01', 'deskripsi_cpl' => 'Mampu melakukan asuhan kebidanan', 'prodi' => 'Kebidanan 2']);
        $cpmk = \App\Models\Cpmk::create(['kode_cpmk' => 'CPMK-SCL-01', 'deskripsi_cpmk' => 'Memahami fisiologi kehamilan', 'prodi' => 'Kebidanan 2']);

        \App\Models\RelasiCapaian::create([
            'kode_mk' => $mk->kode_mk,
            'kode_cpl' => $cpl->kode_cpl,
            'kode_cpmk' => $cpmk->kode_cpmk,
            'kode_sub_cpmk' => 'SUB-SCL-01',
            'prodi' => 'Kebidanan 2',
            'kurikulum_id' => $kurikulum->id,
        ]);

        $relasiList = \App\Models\RelasiCapaian::with(['cpl', 'cpmk'])
            ->where('kode_mk', $rps->kode_mk)
            ->get();

        $this->assertCount(1, $relasiList);
        $this->assertEquals('CPL-SCL-01', $relasiList->first()->kode_cpl);
        $this->assertEquals('CPMK-SCL-01', $relasiList->first()->kode_cpmk);
    }

    public function test_pdf_renders_distinct_row_dosen_pengampu(): void
    {
        $user1 = User::factory()->create(['name' => 'Dr. Dosen Pertama']);
        $user2 = User::factory()->create(['name' => 'Prof. Dosen Kedua']);

        $mk = MataKuliah::create([
            'kode_mk' => 'MKPDFPENGAMPU',
            'nama_mk' => 'Pengujian Row Pengampu PDF',
            'sks' => 2,
            'smt' => 1,
        ]);
        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
        ]);
        $rps->pengampu()->attach([$user1->id, $user2->id]);

        // Detail 1 assigned to user1
        $rps->details()->create([
            'minggu' => 1,
            'pertemuan' => '1',
            'waktu' => 'Senin, 08:00',
            'sub_cpmk' => 'Sub-CPMK 1',
            'indikator' => 'Indikator 1',
            'kriteria' => 'Tugas',
            'metode_pembelajaran' => 'Diskusi',
            'materi' => 'Materi Pertemuan 1',
            'bobot' => 5,
            'pengampu_id' => $user1->id,
            'pengampu_ids' => json_encode([$user1->id]),
        ]);

        // Detail 2 assigned to user2
        $rps->details()->create([
            'minggu' => 2,
            'pertemuan' => '2',
            'waktu' => 'Senin, 10:00',
            'sub_cpmk' => 'Sub-CPMK 2',
            'indikator' => 'Indikator 2',
            'kriteria' => 'Tugas',
            'metode_pembelajaran' => 'Ceramah',
            'materi' => 'Materi Pertemuan 2',
            'bobot' => 5,
            'pengampu_id' => $user2->id,
            'pengampu_ids' => json_encode([$user2->id]),
        ]);

        $details = [
            'cover' => false, 'visiMisiUniv' => false, 'visiMisiFak' => false, 'visiMisiProdi' => false,
            'identitasMk' => false, 'pengesahan' => false, 'cpl' => false, 'cpmk' => false, 'subCpmk' => false,
            'korelasi' => false, 'penilaian' => false, 'deskripsi' => false, 'bahanKajian' => false,
            'pustaka' => false, 'dosen' => true, 'rancangan' => true, 'tugas' => false, 'ujian' => false,
        ];
        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'details', 'pengampu']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '2026-08-19',
            'details' => $details,
        ])->render();

        $this->assertStringContainsString('Dr. Dosen Pertama', $html);
        $this->assertStringContainsString('Prof. Dosen Kedua', $html);
    }

    public function test_rancangan_soal_ujian_renders_multiple_pembuat_soal_when_multiple_pengampu_exist(): void
    {
        $user1 = User::factory()->create(['name' => 'Dosen A Pertama']);
        $user1->profil()->create(['gelar_depan' => 'Dr.', 'gelar_belakang' => 'M.Kom.', 'nik' => '1001', 'nidn' => '1001', 'prodi' => 'Informatika', 'fakultas' => 'FST']);

        $user2 = User::factory()->create(['name' => 'Dosen B Kedua']);
        $user2->profil()->create(['gelar_depan' => 'Prof.', 'gelar_belakang' => 'M.T.', 'nik' => '1002', 'nidn' => '1002', 'prodi' => 'Informatika', 'fakultas' => 'FST']);

        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST_MULTI']);
        $prodi = Prodi::create(['nama_prodi' => 'Informatika', 'kode_prodi' => 'INF_MULTI', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'MK999', 'nama_mk' => 'Sistem Terdistribusi', 'sks' => 3, 'smt' => 5, 'sks_teori' => 3, 'sks_praktik' => 0, 'kurikulum_id' => $kurikulum->id]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user1->id,
            'deskripsi' => 'Deskripsi MK',
            'bahan_kajian' => ['Materi 1'],
            'pustaka' => ['Pustaka 1'],
            'user_id' => $user1->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        $rps->pengampu()->attach([$user1->id, $user2->id]);

        \App\Models\RpsUjian::create([
            'rps_id' => $rps->id,
            'tipe' => 'UTS',
            'materi' => [
                'tujuan' => 'Tujuan Penilaian UTS Multi Pengampu',
                'ruang_lingkup' => 'Lingkup UTS',
                'soal' => [
                    'soal_1' => [
                        'pertemuan' => '1',
                        'jumlah_soal' => 5,
                        'level_kognitif' => 'C3',
                        'tipe_soal' => 'Essay',
                        'bobot' => 50,
                    ],
                ],
            ],
            'pembuat_id' => $user1->id,
        ]);

        $rps->details()->create([
            'minggu' => 1,
            'pertemuan' => '1',
            'waktu' => 'Senin, 08:00',
            'sub_cpmk' => 'Sub-CPMK 1',
            'indikator' => 'Indikator 1',
            'pengampu_id' => $user1->id,
            'pengampu_ids' => json_encode([$user1->id, $user2->id]),
        ]);

        $details = [
            'cover' => false, 'visiMisiUniv' => false, 'visiMisiFak' => false, 'visiMisiProdi' => false,
            'identitasMk' => true, 'pengesahan' => false, 'cpl' => false, 'cpmk' => false, 'subCpmk' => false,
            'korelasi' => false, 'penilaian' => false, 'deskripsi' => false, 'bahanKajian' => false,
            'pustaka' => false, 'dosen' => true, 'rancangan' => true, 'tugas' => false, 'ujian' => true,
        ];

        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'ujian', 'details', 'pengampu']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi',
            'kaprodiNidn' => '12345',
            'tglPengesahan' => '2026-08-19',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        $this->assertStringContainsString('Dr. Dosen A Pertama, M.Kom.', $html);
        $this->assertStringContainsString('Prof. Dosen B Kedua, M.T.', $html);
        $this->assertStringContainsString('<ul style="margin: 0; padding-left: 14px;', $html);
    }

    public function test_pdf_removes_d4_prefix_for_d4_keperawatan_anestesiologi_prodi(): void
    {
        $fakultas = Fakultas::create(['nama_fakultas' => 'Fakultas Kesehatan', 'kode_fakultas' => 'FKES']);
        $prodi = Prodi::create([
            'nama_prodi' => 'D4 Keperawatan Anestesiologi',
            'kode_prodi' => 'ANES-D4',
            'jenjang' => 'D4',
            'fakultas_id' => $fakultas->id,
        ]);
        $mk = MataKuliah::create([
            'nama_mk' => 'Konsep Anestesiologi',
            'kode_mk' => 'ANE101',
            'sks' => 3,
            'sks_teori' => 2,
            'sks_praktik' => 1,
            'smt' => 1,
            'prodi' => 'D4 Keperawatan Anestesiologi',
            'prodi_id' => $prodi->id,
        ]);

        $user = User::factory()->create(['name' => 'Dosen Anestesi']);
        $rps = Rps::create([
            'mata_kuliah_id' => $mk->id,
            'prodi_id' => $prodi->id,
            'user_id' => $user->id,
            'koordinator_id' => $user->id,
            'kode_mk' => 'ANE101',
            'tahun_ajaran' => '2026/2027',
            'status' => 'draft',
        ]);

        $details = [
            'cover' => false, 'visiMisiUniv' => false, 'visiMisiFak' => false, 'visiMisiProdi' => false,
            'identitasMk' => true, 'pengesahan' => false, 'cpl' => false, 'cpmk' => false, 'subCpmk' => false,
            'korelasi' => false, 'penilaian' => false, 'deskripsi' => false, 'bahanKajian' => false,
            'pustaka' => false, 'dosen' => true, 'rancangan' => false, 'tugas' => false, 'ujian' => false,
        ];

        $html = view('pdf.rps-pdf', [
            'rps' => $rps->load(['mataKuliah', 'prodi', 'ujian', 'details', 'pengampu']),
            'siteSetting' => (object) ['university_logo' => null],
            'visiUniv' => null,
            'visiFakultas' => null,
            'visiProdi' => null,
            'relasiCapaian' => collect(),
            'metodePenilaian' => collect(),
            'kaprodiName' => 'Kaprodi Anestesi',
            'kaprodiNidn' => '99999',
            'tglPengesahan' => '2026-08-19',
            'details' => $details,
            'isDocx' => false,
        ])->render();

        $this->assertStringContainsString('PROGRAM STUDI KEPERAWATAN ANESTESIOLOGI', $html);
        $this->assertStringNotContainsString('PROGRAM STUDI D4 KEPERAWATAN ANESTESIOLOGI', $html);
    }

    public function test_generate_mbz_supports_17_meetings_and_assessment_labels(): void
    {
        $user = User::factory()->create();
        $fakultas = Fakultas::create(['nama_fakultas' => 'FST', 'kode_fakultas' => 'FST_MBZ']);
        $prodi = Prodi::create(['nama_prodi' => 'Informatika', 'kode_prodi' => 'INF_MBZ', 'jenjang' => 'S1', 'fakultas_id' => $fakultas->id]);
        $kurikulum = \App\Models\Kurikulum::create(['prodi_id' => $prodi->id, 'nama_kurikulum' => 'K2026', 'tahun' => 2026, 'is_aktif' => true]);
        $mk = MataKuliah::create(['kode_mk' => 'MK_MBZ17', 'nama_mk' => 'Pemrograman Lanjut', 'sks' => 3, 'smt' => 3, 'kurikulum_id' => $kurikulum->id]);

        $rps = Rps::create([
            'kode_mk' => $mk->kode_mk,
            'koordinator_id' => $user->id,
            'user_id' => $user->id,
            'prodi_id' => $prodi->id,
            'tahun_ajaran' => '2025/2026',
        ]);

        // Create 17 meetings with Keaktifan, UTS, UAS, Evaluasi 1, Evaluasi 2
        for ($i = 1; $i <= 17; $i++) {
            $rps->details()->create([
                'minggu' => $i,
                'pertemuan' => (string) $i,
                'waktu' => 'Senin, 08:00',
                'sub_cpmk' => 'Sub-CPMK '.$i,
                'indikator' => 'Indikator '.$i,
                'metode_penilaian' => json_encode([
                    ['label' => 'Keaktifan', 'bobot' => 1.5],
                    ['label' => 'Evaluasi 1', 'bobot' => 5],
                    ['label' => 'UTS', 'bobot' => 10],
                    ['label' => 'UAS', 'bobot' => 15],
                ]),
                'pengampu_id' => $user->id,
            ]);
        }

        $response = $this->actingAs($user)
            ->get(route('rps.mbz', ['id' => $rps->id, 'version' => 'lama']));

        $response->assertStatus(200);
        $this->assertTrue(str_contains($response->headers->get('content-type') ?? '', 'octet-stream') || str_contains($response->headers->get('content-disposition') ?? '', 'attachment'));
    }
}
