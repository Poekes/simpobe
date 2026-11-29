<?php echo 'ok'; ?>

header('Content-Type: application/json');
echo json_encode($schemas, JSON_PRETTY_PRINT);
