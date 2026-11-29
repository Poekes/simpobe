<?php

require __DIR__.'/../vendor/autoload.php';
$app = require_once __DIR__.'/../bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

$file = __DIR__.'/../backup-moodle2-course-master-kerangka-scalsa-fst-1148-nu-nf.mbz';

try {
    $phar = new PharData($file);
    $sections = [];
    $count = 0;
    foreach (new RecursiveIteratorIterator($phar) as $fileInfo) {
        $path = $fileInfo->getPathname();
        if (str_contains($path, 'section.xml') && $count < 10) {
            $sections[] = [
                'path' => str_replace('phar://'.str_replace('\\', '/', $file).'/', '', $path),
                'content' => json_decode(json_encode(simplexml_load_string(file_get_contents($path))), true),
            ];
            $count++;
        }
    }
    echo json_encode($sections, JSON_PRETTY_PRINT);
} catch (\Exception $e) {
    echo 'Error: '.$e->getMessage();
}
