<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Panduan Tutorial SIMPOBE OBE - Dr. Imam Ahmad Ashari, S.Kom., M.Kom.</title>
    <style>
        @page {
            margin: 1.2cm;
        }
        body {
            font-family: Arial, Helvetica, sans-serif;
            font-size: 9.5pt;
            line-height: 1.45;
            color: #1e293b;
        }
        .header-title {
            text-align: center;
            background-color: #0f172a;
            color: #ffffff;
            padding: 18px 12px;
            border-radius: 8px;
            margin-bottom: 18px;
        }
        .header-title h1 {
            font-size: 14pt;
            font-weight: bold;
            margin: 0 0 6px 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .header-title p {
            font-size: 9pt;
            margin: 0;
            color: #cbd5e1;
        }
        .author-box {
            background-color: #f8fafc;
            border: 1px solid #cbd5e1;
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 18px;
        }
        .section-header {
            background-color: #1e293b;
            color: #ffffff;
            padding: 6px 10px;
            font-size: 10.5pt;
            font-weight: bold;
            border-radius: 4px;
            margin-top: 18px;
            margin-bottom: 10px;
        }
        .sub-header {
            font-size: 10pt;
            font-weight: bold;
            color: #0f172a;
            border-bottom: 1.5px solid #cbd5e1;
            padding-bottom: 3px;
            margin-top: 12px;
            margin-bottom: 6px;
        }
        .callout {
            background-color: #f0f9ff;
            border-left: 4px solid #0284c7;
            padding: 8px 12px;
            font-size: 9pt;
            margin: 10px 0;
            border-radius: 2px;
        }
        .callout-warning {
            background-color: #fff1f2;
            border-left: 4px solid #e11d48;
            color: #881337;
        }
        .table-custom {
            width: 100%;
            border-collapse: collapse;
            margin: 10px 0;
            font-size: 8.5pt;
        }
        .table-custom th {
            background-color: #334155;
            color: #ffffff;
            padding: 6px 8px;
            text-align: left;
            border: 1px solid #334155;
        }
        .table-custom td {
            padding: 6px 8px;
            border: 1px solid #cbd5e1;
        }
        .flow-container {
            background-color: #f1f5f9;
            border: 1px solid #cbd5e1;
            padding: 10px;
            border-radius: 6px;
            text-align: center;
            font-weight: bold;
            font-size: 9pt;
            color: #0f172a;
            margin: 10px 0;
        }
        .page-break {
            page-break-after: always;
        }
        .footer {
            margin-top: 25px;
            padding-top: 10px;
            border-top: 1px solid #cbd5e1;
            text-align: center;
            font-size: 8pt;
            color: #64748b;
        }
    </style>
</head>
<body>

    <!-- Header Logos Bar -->
    <table style="width: 100%; margin-bottom: 12px; border-bottom: 2px solid #cbd5e1; padding-bottom: 8px;">
        <tr>
            <td style="width: 33%; text-align: left; vertical-align: middle;">
                <img src="https://uhb.ac.id/wp-content/uploads/2024/03/logo_UHB_r-1.png" style="height: 42px;" alt="Logo UHB">
            </td>
            <td style="width: 34%; text-align: center; vertical-align: middle;">
                <img src="https://lppm.usm.ac.id/wp-content/uploads/2025/10/Logo-Tersier-Diktisaintek-Berdampak-1-1.png" style="height: 42px;" alt="Logo Diktisaintek Berdampak">
            </td>
            <td style="width: 33%; text-align: right; vertical-align: middle;">
                <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/9/9c/Logo_of_Ministry_of_Education_and_Culture_of_Republic_of_Indonesia.svg/500px-Logo_of_Ministry_of_Education_and_Culture_of_Republic_of_Indonesia.svg.png?utm_source=id.wikipedia.org&utm_campaign=index&utm_content=thumbnail" style="height: 42px;" alt="Logo Kemdikbudristek">
            </td>
        </tr>
    </table>

    <!-- Header Banner -->
    <div class="header-title">
        <h1>PANDUAN TUTORIAL SIMPOBE</h1>
        <p>Implementasi Kurikulum Outcome-Based Education (OBE): Panduan Penyusunan RPS &amp; Pengelolaan Portofolio Assessment</p>
    </div>

    <!-- Author Info Box -->
    <div class="author-box">
        <strong>Penyusun:</strong> Dr. Imam Ahmad Ashari, S.Kom., M.Kom.<br>
        Dosen S1 Informatika &mdash; Universitas Harapan Bangsa<br>
        <strong>Platform:</strong> SIMPOBE (Sistem Integrasi Manajemen Penjaminan Outcome-Based Education)
    </div>

    <!-- PENDAHULUAN -->
    <div class="section-header">PENDAHULUAN &amp; KONSEP DASAR SIMPOBE UHB</div>
    <p>
        <strong>SIMPOBE (Sistem Integrasi Manajemen Penjaminan Outcome-Based Education)</strong> Universitas Harapan Bangsa merumuskan seluruh siklus perencanaan hingga asesmen ketercapaian berbasis kurikulum OBE. Sistem ini memfasilitasi pembuatan <strong>RPS terstandar UHB</strong>, pemetaan <strong>CPL, CPMK, Sub-CPMK</strong>, rekapitulasi penilaian komponen, serta pembentukan berkas <strong>Portofolio Assessment Mata Kuliah</strong> secara otomatis untuk audit mutu internal dan akreditasi.
    </p>

    <!-- BAB I -->
    <div class="section-header">BAB I: AKSES AWAL &amp; REGISTRASI AKUN DOSEN</div>
    
    <div class="sub-header">1.1 Pendaftaran Akun Dosen Baru</div>
    <p>Untuk memulai pengisian portofolio assessment dan penyusunan RPS pada SIMPOBE, dosen mendaftarkan akun melalui URL resmi:</p>
    
    <div class="callout">
        <strong>URL Pendaftaran:</strong> <a href="https://simpobe.uhb.ac.id/register" style="color: #0284c7;">https://simpobe.uhb.ac.id/register</a><br>
        <strong>Kode Akses Registrasi Wajib:</strong> <span style="font-family: monospace; font-weight: bold; font-size: 10pt; color: #0369a1;">puyerobe</span>
    </div>
    
    <p><strong>Langkah Pendaftaran:</strong></p>
    <ol>
        <li>Akses tautan pendaftaran di atas pada browser Anda.</li>
        <li>Isikan <strong>Kode Akses Registrasi (puyerobe)</strong>.</li>
        <li>Lengkapi formulir Nama Lengkap beserta Gelar Akademik, NIDN/NIK, Email Institusi, Password, dan pilih Program Studi homebase (contoh: <em>S1 Informatika</em>).</li>
        <li>Klik <strong>Daftar Akun</strong>, lalu masuk ke sistem menggunakan Email dan Password terdaftar.</li>
    </ol>

    <!-- BAB II -->
    <div class="section-header">BAB II: MODUL 1 &mdash; PENGELOLAAN PENILAIAN &amp; PORTOFOLIO ASSESSMENT</div>

    <div class="sub-header">2.1 Input Data Mahasiswa &amp; Import Nilai Excel</div>
    <p>Navigasi ke menu <strong>Penilaian OBE &rarr; Data Mahasiswa</strong> (<em>https://simpobe.uhb.ac.id/penilaian-obe/mahasiswa</em>).</p>
    
    <table class="table-custom">
        <thead>
            <tr>
                <th width="30%">Metode Input Data</th>
                <th width="70%">Prosedur &amp; Ketentuan Teknis</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><strong>Import Excel (.xlsx)</strong><br><em>(Disarankan)</em></td>
                <td>Klik <strong>Import Excel</strong> &rarr; Unduh template Excel &rarr; Isikan NIM, Nama Mahasiswa, Angkatan, dan Kelas &rarr; Upload berkas. Pastikan seluruh sel terisi lengkap tanpa ada NIM kosong.</td>
            </tr>
            <tr>
                <td><strong>Tambah Manual</strong></td>
                <td>Klik <strong>Tambah Mahasiswa Manual</strong> &rarr; Isikan data NIM, Nama, Angkatan, dan Kelas &rarr; Klik Simpan.</td>
            </tr>
            <tr>
                <td><strong>Import Nilai Excel</strong></td>
                <td>Masuk ke menu <strong>Import Nilai Excel</strong> &rarr; Pilih MK &amp; Angkatan &rarr; Unduh format nilai &rarr; Isikan nilai komponen mahasiswa (0-100) &rarr; Unggah kembali.</td>
            </tr>
        </tbody>
    </table>

    <div class="sub-header">2.2 Melengkapi &amp; Mengunduh Portofolio Assessment</div>
    <p>Navigasi ke menu <strong>Penilaian OBE &rarr; Portofolio</strong> (<em>https://simpobe.uhb.ac.id/penilaian-obe/portofolio</em>).</p>
    
    <ol>
        <li><strong>Pemeriksaan Awal</strong>: Cari data Portofolio MK &amp; Angkatan, lalu klik <strong>Edit Portofolio</strong>. Periksa Data Identitas serta Tabel Evaluasi Nilai Sub-CPMK.</li>
        <li><strong>Pengisian Link Bukti Pembelajaran</strong>: Masukkan link publik Google Drive / Repository:
            <ul>
                <li>Link Jurnal Pengajaran &amp; Presensi Kehadiran Mahasiswa</li>
                <li>Link Bahan Ajar / Modul &amp; Link Analisis Soal Ujian (UTS &amp; UAS)</li>
                <li>Link Sampel Pekerjaan Mahasiswa (Kategori High, Medium, Low) &amp; Link Nilai Lengkap</li>
            </ul>
        </li>
        <li><strong>Evaluasi &amp; Tindak Lanjut</strong>: Isikan analisis hasil evaluasi ketercapaian dan rencana tindak lanjut perbaikan pembelajaran semester depan.</li>
        <li><strong>Simpan &amp; Cetak PDF</strong>: Klik <strong>Simpan</strong> kemudian klik <strong>Download Portofolio PDF</strong> untuk mengunduh laporan fisik resmi.</li>
    </ol>

    <div class="sub-header">2.3 Monitoring Ketercapaian CPL &amp; Analisis CPL</div>
    <p>Buka menu <strong>Ketercapaian CPL Mahasiswa</strong> dan <strong>Analisis CPL</strong> untuk melihat rekapan penilaian dan visualisasi grafik radar ketercapaian CPL per mahasiswa hingga per angkatan lulusan.</p>

    <!-- PAGE BREAK -->
    <div class="page-break"></div>

    <!-- BAB III -->
    <div class="section-header">BAB III: MODUL 2 &mdash; PENYUSUNAN RENCANA PEMBELAJARAN SEMESTER (RPS)</div>

    <div class="sub-header">3.1 Membuat RPS Baru &amp; Informasi Dasar</div>
    <ol>
        <li>Akses menu <strong>RPS &rarr; Buat RPS Baru</strong> (<em>https://simpobe.uhb.ac.id/rps/create</em>).</li>
        <li>Pilih Mata Kuliah, Dosen Koordinator, Tim Pengampu, Deskripsi MK, serta Pustaka (centang penanda Integrasi Penelitian / PkM jika relevan).</li>
        <li>Klik <strong>Simpan RPS</strong>, lalu pada daftar tabel RPS klik <strong>Edit RPS</strong> untuk melengkapi detail rincian pembelajaran.</li>
    </ol>

    <div class="sub-header">3.2 Section 2: Rancangan Perkuliahan (Metode Cepat 100% Presisi)</div>
    
    <div class="flow-container">
        URUTAN CEPAT PENGISIAN:<br>
        <span style="color: #e11d48;">1. Import Excel (.xlsx)</span> &nbsp;&rarr;&nbsp; 
        <span style="color: #d97706;">2. Isi Otomatis</span> &nbsp;&rarr;&nbsp; 
        <span style="color: #4f46e5;">3. Penyesuaian Manual</span>
    </div>

    <div class="callout callout-warning">
        <strong>Aturan Mutlak Bobot Penilaian:</strong> Pastikan total gabungan bobot penilaian seluruh komponen (UTS, UAS, Tugas, Quiz, Praktik, Kehadiran, dll.) bernilai tepat <strong>100%</strong>. Disarankan menggunakan fitur Import Excel agar 16 pertemuan terisi presisi dan bebas eror.
    </div>

    <div class="sub-header">3.3 Section 3: Rencana Pembelajaran Mahasiswa &amp; Fitur "Salin Prompt AI"</div>
    <p>Untuk membuat Uraian Tugas, Rencana Praktik, Kuis, atau MBKM dengan deskripsi dan rubrik yang kaya:</p>
    <ol>
        <li>Klik tombol <strong>"Salin Prompt AI"</strong> pada kotak rekomendasi prompt di SIMPOBE.</li>
        <li>Buka AI Assistant (ChatGPT / Gemini / NotebookLM) dan <strong>Tempel (Paste)</strong> prompt tersebut.</li>
        <li>Salin hasil uraian tugas &amp; rubrik dari AI, lalu tempelkan ke kolom editor (CKEditor) SIMPOBE.</li>
    </ol>

    <div class="sub-header">3.4 Section 4: Rancangan Soal Ujian (UTS &amp; UAS)</div>
    <p>Isi Tujuan Penilaian &amp; Ruang Lingkup. Anda juga dapat menambah baris kisi-kisi soal secara fleksibel menggunakan tombol <strong>`+ Tambah Soal Manual`</strong> untuk menentukan Pertemuan, Jumlah Soal, Level Kognitif (C1-C6), Tipe Soal (PG/Essay), dan Bobot Nilai (%).</p>

    <!-- FITUR EKSPOR -->
    <div class="section-header">FITUR PENYELESAIAN, EKSPOR CANGGIH, &amp; DUPLIKASI RPS</div>
    
    <table class="table-custom">
        <thead>
            <tr>
                <th width="30%">Fitur Ekspor / Aksi</th>
                <th width="70%">Fungsi Utama</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><strong>Download PDF RPS</strong></td>
                <td>Mengunduh dokumen fisik resmi RPS UHB berformat PDF lengkap dengan Cover, Matriks CPL-CPMK, Rancangan Pertemuan, dan Lembar Pengesahan.</td>
            </tr>
            <tr>
                <td><strong>Download SCALSA</strong></td>
                <td>Mengunduh berkas format SCALSA UHB yang siap di-<em>restore</em> langsung ke LMS SCALSA UHB untuk membentuk topik dan tugas otomatis.</td>
            </tr>
            <tr>
                <td><strong>Download Format Nilai</strong></td>
                <td>Mengunduh berkas format nilai Excel OBE yang sudah terstruktur sesuai persentase bobot penilaian di RPS.</td>
            </tr>
            <tr>
                <td><strong>Fitur Salin RPS</strong></td>
                <td>Menduplikasi seluruh struktur RPS yang pernah dibuat sebelumnya untuk digunakan pada semester/tahun ajaran berikutnya tanpa perlu membuat dari awal.</td>
            </tr>
        </tbody>
    </table>

    <div class="footer">
        <strong>Hak Cipta &copy; 2026 &mdash; Dr. Imam Ahmad Ashari, S.Kom., M.Kom.</strong> | Dosen S1 Informatika<br>
        UNIVERSITAS HARAPAN BANGSA &mdash; SIMPOBE (Sistem Integrasi Manajemen Penjaminan Outcome-Based Education)
    </div>

</body>
</html>
