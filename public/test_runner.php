<?php

$output = [];
$returnCode = 0;
chdir(dirname(__DIR__));
exec('vendor\\bin\\phpunit --colors=never 2>&1', $output, $returnCode);
echo "Status: $returnCode\n";
echo implode("\n", $output);
