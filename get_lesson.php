<?php
header('Content-Type: application/json');
require 'db.php';

$passage_id = isset($_GET['id']) ? (int)$_GET['id'] : 1;

$stmt = $pdo->prepare("SELECT * FROM reading_passages WHERE id = ?");
$stmt->execute([$passage_id]);
$passage = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$passage) {
    echo json_encode(['error' => 'Lesson not found']);
    exit;
}

$stmt = $pdo->prepare("SELECT * FROM reading_questions WHERE passage_id = ?");
$stmt->execute([$passage_id]);
$questions = $stmt->fetchAll(PDO::FETCH_ASSOC);

foreach ($questions as &$q) {
    $stmt = $pdo->prepare("SELECT id, option_text, is_correct FROM question_options WHERE question_id = ?");
    $stmt->execute([$q['id']]);
    $q['options'] = $stmt->fetchAll(PDO::FETCH_ASSOC);
}

echo json_encode([
    'passage' => $passage,
    'questions' => $questions
]);
?>