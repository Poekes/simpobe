<?php

require __DIR__.'/../vendor/autoload.php';
$app = require_once __DIR__.'/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

$file = __DIR__.'/../backup-moodle2-course-master-kerangka-scalsa-fst-1148-nu-nf.mbz';

try {
    $phar = new PharData($file);
    $xmlContent = file_get_contents($phar['moodle_backup.xml']->getPathname());
    $pos = strpos($xmlContent, '<settings>');
    if ($pos !== false) {
        echo htmlspecialchars(substr($xmlContent, $pos, 2000));
    } else {
        echo 'No <settings> tag found.';
    }
} catch (\Exception $e) {
    echo 'Error: '.$e->getMessage();
}
