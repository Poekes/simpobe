<?php

$pdo = new PDO('mysql:host=127.0.0.1;port=3306;dbname=simpobe2', 'root', '');
$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

$now = date('Y-m-d H:i:s');

// ============================================================
// STEP 1: Insert kurikulums untuk semua prodi, tahun 2023
// ============================================================
$prodis = $pdo->query('SELECT id, nama_prodi FROM prodi ORDER BY id')->fetchAll();

echo "=== STEP 1: INSERT KURIKULUMS ===\n";
$pdo->beginTransaction();
try {
    $stmt = $pdo->prepare("INSERT INTO kurikulums (prodi_id, nama_kurikulum, tahun, is_aktif, deskripsi, created_at, updated_at) VALUES (?, 'Kurikulum OBE', 2023, 1, 'Kurikulum Outcome-Based Education (OBE) Tahun 2023', ?, ?)");
    foreach ($prodis as $p) {
        $stmt->execute([$p['id'], $now, $now]);
        echo '  OK: id='.$pdo->lastInsertId()." prodi_id={$p['id']} - {$p['nama_prodi']}\n";
    }
    $pdo->commit();
    echo "  => Semua kurikulum berhasil diinsert!\n";
} catch (Exception $e) {
    $pdo->rollBack();
    echo '  ERROR: '.$e->getMessage()."\n";
    exit;
}

// ============================================================
// STEP 2: Ambil mapping prodi_id => kurikulum_id yang baru dibuat
// ============================================================
$kurikulums = $pdo->query("SELECT k.id as kurikulum_id, p.nama_prodi FROM kurikulums k JOIN prodi p ON k.prodi_id = p.id WHERE k.tahun = 2023 AND k.nama_kurikulum = 'Kurikulum OBE'")->fetchAll();

$prodiToKurikulum = [];
foreach ($kurikulums as $k) {
    $prodiToKurikulum[$k['nama_prodi']] = $k['kurikulum_id'];
}

echo "\nMapping prodi -> kurikulum_id:\n";
foreach ($prodiToKurikulum as $nama => $kid) {
    echo "  '$nama' => kurikulum_id=$kid\n";
}

// ============================================================
// STEP 3: Update kurikulum_id di semua tabel terkait
// Kolom 'prodi' berisi nama prodi (string), matching ke nama_prodi
// ============================================================
$tables = [
    'bahan_kajian',
    'cpl_prodi',
    'cpmk',
    'mata_kuliah',
    'profil_lulusan',
    'sub_cpmk',
];

echo "\n=== STEP 2: UPDATE kurikulum_id ===\n";

foreach ($tables as $table) {
    $totalUpdated = 0;
    $pdo->beginTransaction();
    try {
        $stmt = $pdo->prepare("UPDATE $table SET kurikulum_id = ? WHERE prodi = ?");
        foreach ($prodiToKurikulum as $namaProdi => $kurikulumId) {
            $stmt->execute([$kurikulumId, $namaProdi]);
            $affected = $stmt->rowCount();
            if ($affected > 0) {
                echo "  $table WHERE prodi='$namaProdi': $affected rows updated\n";
            }
            $totalUpdated += $affected;
        }
        $pdo->commit();
        echo "  => $table: total $totalUpdated rows updated\n\n";
    } catch (Exception $e) {
        $pdo->rollBack();
        echo "  ERROR on $table: ".$e->getMessage()."\n";
    }
}

// ============================================================
// STEP 4: Verifikasi
// ============================================================
echo "=== VERIFIKASI ===\n";
foreach ($tables as $table) {
    $total = $pdo->query("SELECT COUNT(*) as c FROM $table")->fetch()['c'];
    $null_count = $pdo->query("SELECT COUNT(*) as c FROM $table WHERE kurikulum_id IS NULL")->fetch()['c'];
    $filled = $total - $null_count;
    echo "  $table: $filled/$total rows punya kurikulum_id".($null_count > 0 ? " [$null_count masih NULL]" : ' ✓')."\n";
}

echo "\n=== SELESAI ===\n";
