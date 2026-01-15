let currentQuestionIndex = 0;
let questionsData = [];
let userAnswers = {};
let currentPassageId = 1;

document.addEventListener("DOMContentLoaded", () => {
    fetchUserProfile();
    fetchLesson(1); // İlk açılışta Level 1
});

// Profil Bilgilerini Çek
async function fetchUserProfile() {
    const res = await fetch('get_profile.php');
    const user = await res.json();
    document.getElementById('user-level').innerText = user.current_level;
    document.getElementById('user-xp').innerText = user.total_xp;
    document.getElementById('user-prof').innerText = user.proficiency;
}

// Dropdown'dan ders seçilirse
function changeLesson() {
    const lessonId = document.getElementById('lesson-select').value;
    fetchLesson(lessonId);
}

// Dersi Getir ve Ekrana Bas
async function fetchLesson(id) {
    currentPassageId = parseInt(id); // ID'yi sayıya çevir
    
    // Dropdown'ı da güncelle (Next Level yapınca orası da değişsin diye)
    document.getElementById('lesson-select').value = currentPassageId;

    try {
        // RESETLEME İŞLEMİ (Eski cevapları sil)
        currentQuestionIndex = 0;
        userAnswers = {};
        
        const response = await fetch(`get_lesson.php?id=${currentPassageId}`);
        const data = await response.json();

        if (data.error) {
            alert("This level is not ready yet!");
            return;
        }

        document.getElementById('passage-title').innerText = data.passage.title;
        document.getElementById('passage-content').innerText = data.passage.content;

        questionsData = data.questions;
        loadQuestion(0);

    } catch (error) { console.error(error); }
}

function loadQuestion(index) {
    const question = questionsData[index];
    document.getElementById('question-text').innerText = question.question_text;
    document.getElementById('question-counter').innerText = `Question ${index + 1} / ${questionsData.length}`;

    const optionsContainer = document.getElementById('options-container');
    optionsContainer.innerHTML = '';

    question.options.forEach(opt => {
        const btn = document.createElement('button');
        btn.className = 'option-btn';
        btn.innerText = opt.option_text;
        
        // Önceki cevabı hatırla ve boya
        if (userAnswers[question.id] === opt.id) {
            btn.classList.add('selected');
        }

        btn.onclick = () => selectOption(question.id, opt.id, btn);
        optionsContainer.appendChild(btn);
    });

    // İleri/Geri Buton Kontrolü
    document.getElementById('prev-btn').disabled = index === 0;
    
    if (index === questionsData.length - 1) {
        document.getElementById('next-btn').style.display = 'none';
        document.getElementById('finish-btn').style.display = 'inline-block';
    } else {
        document.getElementById('next-btn').style.display = 'inline-block';
        document.getElementById('finish-btn').style.display = 'none';
    }
}

function selectOption(questionId, optionId, btnElement) {
    const allBtns = document.querySelectorAll('.option-btn');
    allBtns.forEach(b => b.classList.remove('selected'));
    btnElement.classList.add('selected');
    userAnswers[questionId] = optionId;
}

function nextQuestion() {
    if (currentQuestionIndex < questionsData.length - 1) {
        currentQuestionIndex++;
        loadQuestion(currentQuestionIndex);
    }
}

function prevQuestion() {
    if (currentQuestionIndex > 0) {
        currentQuestionIndex--;
        loadQuestion(currentQuestionIndex);
    }
}

async function finishTest() {
    let correctCount = 0;
    questionsData.forEach(q => {
        const correctOption = q.options.find(opt => opt.is_correct == 1);
        if (userAnswers[q.id] === correctOption.id) correctCount++;
    });

    const response = await fetch('submit_score.php', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ passage_id: currentPassageId, correct_count: correctCount })
    });

    const result = await response.json();

    document.getElementById('correct-count').innerText = `${correctCount} / ${questionsData.length}`;
    document.getElementById('xp-gained').innerText = result.xp_earned;
    document.getElementById('xp-status-msg').innerText = result.status_message; // "Review Mode" uyarısı
    
    document.getElementById('new-total-xp').innerText = result.total_xp;
    document.getElementById('new-level').innerText = result.new_level;

    document.getElementById('result-modal').style.display = 'flex';
    fetchUserProfile();
}

// ZORUNLU LEVEL GEÇİŞ FONKSİYONU
function goToNextLevel() {
    document.getElementById('result-modal').style.display = 'none';
    
    // Bir sonraki ID'ye geç (Maksimum 10)
    if(currentPassageId < 10) {
        currentPassageId++;
        fetchLesson(currentPassageId);
    } else {
        alert("Congratulations! You have finished all levels.");
    }
}