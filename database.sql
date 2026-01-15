DROP DATABASE IF EXISTS dil_ogrenme_db;
CREATE DATABASE dil_ogrenme_db;
USE dil_ogrenme_db;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) DEFAULT 'Student',
    total_xp INT DEFAULT 0,
    current_level INT DEFAULT 1,
    proficiency VARCHAR(5) DEFAULT 'A0'
);

CREATE TABLE reading_passages (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    content TEXT,
    cefr_level VARCHAR(10)
);

CREATE TABLE reading_questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    passage_id INT,
    question_text TEXT,
    FOREIGN KEY (passage_id) REFERENCES reading_passages(id)
);

CREATE TABLE question_options (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT,
    option_text VARCHAR(255),
    is_correct BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (question_id) REFERENCES reading_questions(id)
);

CREATE TABLE user_reading_progress (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    passage_id INT,
    score INT,
    xp_earned INT DEFAULT 0,
    completed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (id) VALUES (1);

INSERT INTO reading_passages (title, content, cefr_level) VALUES 
('Level 1: My Family and Home (A1)', 'My name is Sarah and I am twenty years old. I have a large family and we live in a big, white house in London. My father is named John. He is a doctor and works at the city hospital. He is very kind and helps sick people every day. My mother is named Mary. She is a teacher at a primary school. She loves reading books to her students. I have two brothers, Peter and Mark. Peter is ten years old and Mark is fourteen. They love playing football in the garden. We also have a dog named Max and a cat named Luna. Max is very friendly but Luna is shy. On weekends, we usually go to the park together. We have a picnic and play games. In the evening, we watch movies in the living room. I love my family very much because they are always supportive.', 'A1');

INSERT INTO reading_questions (passage_id, question_text) VALUES 
(1, 'How old is Sarah?'),
(1, 'Where does Sarah live?'),
(1, 'What is her fathers job?'),
(1, 'What does her mother do?'),
(1, 'How many brothers does Sarah have?'),
(1, 'What are the names of her brothers?'),
(1, 'What kind of pets do they have?'),
(1, 'What is the dogs name?'),
(1, 'What do they usually do on weekends?'),
(1, 'Why does Sarah love her family?');

INSERT INTO question_options (question_id, option_text, is_correct) VALUES 
(1, 'Ten', 0), (1, 'Twenty', 1), (1, 'Fourteen', 0), (1, 'Thirty', 0),
(2, 'Paris', 0), (2, 'New York', 0), (2, 'London', 1), (2, 'Berlin', 0),
(3, 'Teacher', 0), (3, 'Doctor', 1), (3, 'Driver', 0), (3, 'Pilot', 0),
(4, 'She is a nurse', 0), (4, 'She is a doctor', 0), (4, 'She is a teacher', 1), (4, 'She is a chef', 0),
(5, 'One', 0), (5, 'Two', 1), (5, 'Three', 0), (5, 'Four', 0),
(6, 'John and Max', 0), (6, 'Peter and Mark', 1), (6, 'Tom and Jerry', 0), (6, 'Luna and Mary', 0),
(7, 'A bird and a fish', 0), (7, 'Two cats', 0), (7, 'A dog and a cat', 1), (7, 'Only a dog', 0),
(8, 'Luna', 0), (8, 'Max', 1), (8, 'Peter', 0), (8, 'Rocky', 0),
(9, 'Go to the cinema', 0), (9, 'Go to the park', 1), (9, 'Sleep all day', 0), (9, 'Go to school', 0),
(10, 'They are rich', 0), (10, 'They live in London', 0), (10, 'They are supportive', 1), (10, 'They have pets', 0);

INSERT INTO reading_passages (title, content, cefr_level) VALUES 
('Level 2: The Summer Holiday (A2)', 'Last summer, my family and I went on a fantastic holiday to Antalya, Turkey. We traveled by plane from Istanbul, and the flight took about one hour. We stayed at a large hotel near the beach. The weather was very hot and sunny every day, which was perfect for swimming. In the mornings, we usually had a big breakfast with eggs, cheese, and olives. After breakfast, we went to the beach to swim in the sea and build sandcastles. My father tried scuba diving for the first time and he saw many colorful fish. One day, we visited an ancient city nearby. It was very interesting to see the old ruins and learn about history. In the evenings, we walked around the town center and bought some souvenirs. I bought a beautiful magnet for my collection. It was the best holiday of my life.', 'A2');

INSERT INTO reading_questions (passage_id, question_text) VALUES 
(2, 'Where did the family go for holiday?'),
(2, 'How did they travel?'),
(2, 'How was the weather?'),
(2, 'What did they eat for breakfast?'),
(2, 'What did they do after breakfast?'),
(2, 'What activity did the father try?'),
(2, 'What did the father see while diving?'),
(2, 'What did they visit one day?'),
(2, 'What did the writer buy?'),
(2, 'Why was it the best holiday?');

INSERT INTO question_options (question_id, option_text, is_correct) VALUES 
(11, 'Istanbul', 0), (11, 'Antalya', 1), (11, 'London', 0), (11, 'Paris', 0),
(12, 'By car', 0), (12, 'By bus', 0), (12, 'By plane', 1), (12, 'By train', 0),
(13, 'Cold and rainy', 0), (13, 'Hot and sunny', 1), (13, 'Windy', 0), (13, 'Snowy', 0),
(14, 'Pizza', 0), (14, 'Eggs, cheese, olives', 1), (14, 'Soup', 0), (14, 'Burger', 0),
(15, 'Slept', 0), (15, 'Went to the beach', 1), (15, 'Watched TV', 0), (15, 'Went skiing', 0),
(16, 'Sailing', 0), (16, 'Scuba diving', 1), (16, 'Surfing', 0), (16, 'Driving', 0),
(17, 'Sharks', 0), (17, 'Colorful fish', 1), (17, 'Boats', 0), (17, 'Nothing', 0),
(18, 'A museum', 0), (18, 'An ancient city', 1), (18, 'A zoo', 0), (18, 'A mall', 0),
(19, 'A magnet', 1), (19, 'A shirt', 0), (19, 'A hat', 0), (19, 'A bag', 0),
(20, 'Because it was short', 0), (20, 'Because they swam', 0), (20, 'Because it was fantastic', 1), (20, 'It was bad', 0);

INSERT INTO reading_passages (title, content, cefr_level) VALUES 
('Level 3: Technology in Education (B1)', 'Technology has become an essential part of modern education, transforming how students learn and teachers teach. In the past, classrooms were equipped with only blackboards and chalk. Today, however, many schools use interactive whiteboards, tablets, and computers. This digital revolution allows students to access a vast amount of information instantly. For example, instead of carrying heavy textbooks, a student can have thousands of books on a single tablet. Furthermore, educational software and games make learning more engaging and fun. Despite these benefits, there are some concerns. Some teachers worry that students might get distracted by social media or games during class. Additionally, not all students have equal access to these technologies at home, which can create a gap between rich and poor students. Therefore, it is important to find a balance and ensure that technology is used effectively to support learning, not replace traditional methods entirely.', 'B1');

INSERT INTO reading_questions (passage_id, question_text) VALUES 
(3, 'What has transformed modern education?'),
(3, 'What did classrooms have in the past?'),
(3, 'What devices are used in schools today?'),
(3, 'What is one benefit of tablets mentioned?'),
(3, 'How does software affect learning?'),
(3, 'What is a concern teachers have?'),
(3, 'What can cause a gap between students?'),
(3, 'What does the text suggest about balance?'),
(3, 'Does the text say technology should replace teachers?'),
(3, 'What is the main idea of the text?');

INSERT INTO question_options (question_id, option_text, is_correct) VALUES 
(21, 'Books', 0), (21, 'Technology', 1), (21, 'Sports', 0), (21, 'Food', 0),
(22, 'Computers', 0), (22, 'Blackboards and chalk', 1), (22, 'Tablets', 0), (22, 'Robots', 0),
(23, 'Only phones', 0), (23, 'Whiteboards, tablets, computers', 1), (23, 'Radios', 0), (23, 'Nothing', 0),
(24, 'They are heavy', 0), (24, 'They hold many books', 1), (24, 'They are expensive', 0), (24, 'They break easily', 0),
(25, 'Makes it boring', 0), (25, 'Makes it engaging and fun', 1), (25, 'Makes it hard', 0), (25, 'Makes it slow', 0),
(26, 'Too much homework', 0), (26, 'Distraction', 1), (26, 'High costs', 0), (26, 'Bad eyesight', 0),
(27, 'Intelligence', 0), (27, 'Unequal access to technology', 1), (27, 'Living location', 0), (27, 'Age', 0),
(28, 'Ban technology', 0), (28, 'Find a balance', 1), (28, 'Use only technology', 0), (28, 'Ignore it', 0),
(29, 'Yes', 0), (29, 'No', 1), (29, 'Maybe', 0), (29, 'Not mentioned', 0),
(30, 'Technology is bad', 0), (30, 'Technology in education has pros and cons', 1), (30, 'Schools are old', 0), (30, 'Tablets are cheap', 0);

INSERT INTO reading_passages (title, content, cefr_level) VALUES 
('Level 4: Environment (B1)', 'Recycling is vital for our planet. We produce too much waste...', 'B1'),
('Level 5: Careers (B2)', 'Choosing a career is a difficult decision for many young people...', 'B2'),
('Level 6: Health (B2)', 'Mental health is just as important as physical health...', 'B2'),
('Level 7: Space (C1)', 'The colonization of Mars presents significant engineering challenges...', 'C1'),
('Level 8: History (C1)', 'The Industrial Revolution changed the landscape of society forever...', 'C1'),
('Level 9: Economics (C1)', 'Inflation affects the purchasing power of consumers globally...', 'C1'),
('Level 10: Future Tech (C1)', 'Quantum computing will revolutionize data processing speeds...', 'C1');

INSERT INTO reading_questions (passage_id, question_text) VALUES 
(4, 'Why is recycling vital?'), (5, 'Is choosing a career easy?'), (6, 'What is important?'),
(7, 'What is the topic?'), (8, 'What changed society?'), (9, 'What does inflation affect?'), (10, 'What will revolutionize data?');

INSERT INTO question_options (question_id, option_text, is_correct) VALUES 
(31, 'For planet', 1), (32, 'No', 1), (33, 'Mental health', 1),
(34, 'Mars', 1), (35, 'Revolution', 1), (36, 'Power', 1), (37, 'Quantum', 1);