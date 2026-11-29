<?php

$output = [];
$returnCode = 0;
chdir(dirname(__DIR__));
exec('php artisan migrate --no-interaction --force 2>&1', $output, $returnCode);
echo "Status: $returnCode\n";
echo implode("\n", $output);
