<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reading Module</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="top-bar">
        <div class="lesson-selector">
            <label for="lesson-select">Select Level:</label>
            <select id="lesson-select" onchange="changeLesson()" disabled>
                <option value="1">Level 1: My Family (A1)</option>
                <option value="2">Level 2: Summer Holiday (A2)</option>
                <option value="3">Level 3: Tech in Education (B1)</option>
                <option value="4">Level 4: Environment (B1)</option>
                <option value="5">Level 5: Careers (B2)</option>
                <option value="6">Level 6: Health (B2)</option>
                <option value="7">Level 7: Space (C1)</option>
                <option value="8">Level 8: History (C1)</option>
                <option value="9">Level 9: Economics (C1)</option>
                <option value="10">Level 10: Future Tech (C1)</option>
            </select>
        </div>

        <div class="stats-bar">
            <div class="stat-item">Level: <span id="user-level">1</span></div>
            <div class="stat-item">Total XP: <span id="user-xp">0</span></div>
            <div class="stat-item">Proficiency: <span id="user-prof">A0</span></div>
        </div>
    </div>

    <div class="main-container">
        <div class="left-panel">
            <h2 id="passage-title">Loading Lesson...</h2>
            <div id="passage-content" class="content-text">
                Please wait, connecting to server...
            </div>
        </div>

        <div class="right-panel">
            <div class="progress-header">
                <span id="question-counter">Question 1 / 10</span>
            </div>

            <div class="question-box">
                <h3 id="question-text">Loading...</h3>
                <div id="options-container" class="options-list"></div>
            </div>

            <div class="nav-buttons">
                <button id="prev-btn" onclick="prevQuestion()" disabled>Previous</button>
                <button id="next-btn" onclick="nextQuestion()">Next</button>
                <button id="finish-btn" onclick="finishTest()" style="display:none;">Finish Test</button>
            </div>
        </div>
    </div>

    <div id="result-modal" class="modal" style="display: none;">
        <div class="modal-content">
            <h2>🎉 Test Completed!</h2>
            
            <div class="result-info">
                <p>Correct Answers: <strong id="correct-count">0</strong></p>
                <p class="xp-text">+<span id="xp-gained">0</span> XP</p>
                <p style="font-size:12px; color:gray;" id="xp-status-msg"></p>
            </div>

            <hr>
            
            <div class="profile-update">
                <p>Total XP: <strong id="new-total-xp">0</strong></p>
                <p>Level: <strong id="new-level" class="level-highlight">1</strong></p>
            </div>

            <button class="close-btn" onclick="goToNextLevel()">Next Level (Required)</button>
        </div>
    </div>

    <script src="script.js"></script>
</body>
</html>