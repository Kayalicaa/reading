<?php
header('Content-Type: application/json');
require 'db.php';

$user_id = 1;

$stmt = $pdo->prepare("SELECT * FROM users WHERE id = ?");
$stmt->execute([$user_id]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

echo json_encode($user);
?>