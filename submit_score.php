<?php
header('Content-Type: application/json');
require 'db.php';

$data = json_decode(file_get_contents('php://input'), true);
$passage_id = $data['passage_id'];
$correct_count = $data['correct_count'];
$user_id = 1; // Sabit kullanıcı

// 1. ZORLUK SEVİYESİNİ ÇEK
$stmt = $pdo->prepare("SELECT cefr_level FROM reading_passages WHERE id = ?");
$stmt->execute([$passage_id]);
$passage = $stmt->fetch(PDO::FETCH_ASSOC);
$level = $passage['cefr_level'];

// 2. XP ÇARPANLARI
$multiplier = 10;
switch ($level) {
    case 'A1': $multiplier = 10; break;
    case 'A2': $multiplier = 15; break;
    case 'B1': $multiplier = 20; break;
    case 'B2': $multiplier = 25; break;
    case 'C1': $multiplier = 30; break;
}

// 3. DAHA ÖNCE ÇÖZÜLMÜŞ MÜ KONTROL ET (XP HİLESİ ENGELLEME)
$check = $pdo->prepare("SELECT COUNT(*) FROM user_reading_progress WHERE user_id = ? AND passage_id = ?");
$check->execute([$user_id, $passage_id]);
$already_solved = $check->fetchColumn();

if ($already_solved > 0) {
    // Daha önce çözdüyse XP verme
    $xp_earned = 0;
    $message = "Review Mode (No XP)";
} else {
    // İlk defa çözüyorsa XP ver
    $xp_earned = $correct_count * $multiplier;
    $message = "First Completion";
}

// 4. SONUCU KAYDET (Her denemeyi kaydeder ama XP sadece ilkinde işler)
$stmt = $pdo->prepare("INSERT INTO user_reading_progress (user_id, passage_id, score, xp_earned) VALUES (?, ?, ?, ?)");
$stmt->execute([$user_id, $passage_id, $correct_count, $xp_earned]);

// 5. TOPLAM PUAN VE LEVEL GÜNCELLE
$stmt = $pdo->prepare("SELECT total_xp FROM users WHERE id = ?");
$stmt->execute([$user_id]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);

$new_total_xp = $user['total_xp'] + $xp_earned; // 0 gelirse artmaz
$new_level = floor($new_total_xp / 100) + 1;

// Proficieny hesaplama (Son 10 test ortalaması)
$stmt = $pdo->prepare("SELECT p.cefr_level FROM user_reading_progress u JOIN reading_passages p ON u.passage_id = p.id WHERE u.user_id = ? ORDER BY u.completed_at DESC LIMIT 10");
$stmt->execute([$user_id]);
$history = $stmt->fetchAll(PDO::FETCH_COLUMN);

$level_points = ['A1'=>1, 'A2'=>2, 'B1'=>3, 'B2'=>4, 'C1'=>5];
$total_points = 0; $count = 0;
foreach ($history as $lvl) { if (isset($level_points[$lvl])) { $total_points += $level_points[$lvl]; $count++; } }

$avg_proficiency = 'A0';
if ($count > 0) {
    $avg = round($total_points / $count);
    $avg_proficiency = array_search($avg, $level_points);
}

$update = $pdo->prepare("UPDATE users SET total_xp = ?, current_level = ?, proficiency = ? WHERE id = ?");
$update->execute([$new_total_xp, $new_level, $avg_proficiency, $user_id]);

echo json_encode([
    'xp_earned' => $xp_earned,
    'total_xp' => $new_total_xp,
    'new_level' => $new_level,
    'proficiency' => $avg_proficiency,
    'multiplier' => $multiplier,
    'status_message' => $message
]);
?>