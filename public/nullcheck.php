<?php

$pdo = new PDO('mysql:host=127.0.0.1;port=3306;dbname=simpobe2', 'root', '');
$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

// Cek nilai prodi yang belum ter-update di cpl_prodi dan sub_cpmk
echo "=== cpl_prodi yang kurikulum_id masih NULL ===\n";
$rows = $pdo->query('SELECT DISTINCT prodi, COUNT(*) as c FROM cpl_prodi WHERE kurikulum_id IS NULL GROUP BY prodi')->fetchAll();
foreach ($rows as $r) {
    echo "  prodi='{$r['prodi']}' count={$r['c']}\n";
}

echo "\n=== sub_cpmk yang kurikulum_id masih NULL ===\n";
$rows = $pdo->query('SELECT DISTINCT prodi, COUNT(*) as c FROM sub_cpmk WHERE kurikulum_id IS NULL GROUP BY prodi')->fetchAll();
foreach ($rows as $r) {
    echo "  prodi='{$r['prodi']}' count={$r['c']}\n";
}

echo "\n=== Kurikulums yang ada ===\n";
$ks = $pdo->query('SELECT k.id, k.prodi_id, p.nama_prodi FROM kurikulums k JOIN prodi p ON k.prodi_id = p.id ORDER BY k.id')->fetchAll();
foreach ($ks as $k) {
    echo "  kurikulum_id={$k['id']} prodi_id={$k['prodi_id']} '{$k['nama_prodi']}'\n";
}
