<?php

$content = file_get_contents(__DIR__.'/../resources/views/livewire/rps-manager.blade.php');
$lines = explode("\n", $content);
foreach ($lines as $i => $line) {
    if (stripos($line, 'placeholder') !== false) {
        echo ($i + 1).': '.trim($line)."\n";
    }
}
