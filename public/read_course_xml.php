<?php

require __DIR__.'/../vendor/autoload.php';
$app = require_once __DIR__.'/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

$file = __DIR__.'/../backup-moodle2-course-master-kerangka-scalsa-fst-1148-nu-nf.mbz';

try {
    $phar = new PharData($file);
    // Find course/course.xml
    $xmlContent = file_get_contents($phar['course/course.xml']->getPathname());
    echo htmlspecialchars(substr($xmlContent, 0, 2000));
} catch (\Exception $e) {
    echo 'Error: '.$e->getMessage();
}
