<?php

$pdo = new PDO('mysql:host=127.0.0.1;port=3306;dbname=simpobe2', 'root', '');
$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

// Lihat data prodi
$prodis = $pdo->query('SELECT id, nama_prodi FROM prodi ORDER BY id')->fetchAll();
echo "=== DATA PRODI ===\n";
foreach ($prodis as $p) {
    echo "  id={$p['id']} | {$p['nama_prodi']}\n";
}

// Cek apakah kurikulums sudah ada data
$kurikulums = $pdo->query('SELECT * FROM kurikulums ORDER BY id')->fetchAll();
echo "\n=== DATA KURIKULUMS SAAT INI ===\n";
if ($kurikulums) {
    foreach ($kurikulums as $k) {
        echo "  id={$k['id']} prodi_id={$k['prodi_id']} nama={$k['nama_kurikulum']} tahun={$k['tahun']}\n";
    }
} else {
    echo "  (kosong)\n";
}

// Cek sample data di tabel yang punya kurikulum_id
echo "\n=== SAMPLE DATA (kurikulum_id) ===\n";
$tables = ['bahan_kajian', 'cpl_prodi', 'cpmk', 'mata_kuliah', 'profil_lulusan', 'sub_cpmk'];
foreach ($tables as $t) {
    $count = $pdo->query("SELECT COUNT(*) as c FROM $t")->fetch()['c'];
    $null_count = $pdo->query("SELECT COUNT(*) as c FROM $t WHERE kurikulum_id IS NULL")->fetch()['c'];
    echo "  $t: total=$count, kurikulum_id IS NULL=$null_count\n";
}

// Cek kolom prodi di tabel-tabel tersebut
echo "\n=== SAMPLE prodi VALUES ===\n";
foreach ($tables as $t) {
    $sample = $pdo->query("SELECT DISTINCT prodi FROM $t LIMIT 5")->fetchAll(PDO::FETCH_COLUMN);
    echo "  $t.prodi: ".implode(', ', $sample)."\n";
}
