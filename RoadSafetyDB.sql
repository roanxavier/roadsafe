CREATE DATABASE IF NOT EXISTS RoadSafetyDB;
USE RoadSafetyDB;

-- 1. Users table
CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
);

-- 2. Road Safety Classes
CREATE TABLE Road_Safety_Classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(100) NOT NULL,
    description TEXT
);

-- 3. Learning Modules
CREATE TABLE Learning_Modules (
    module_id INT PRIMARY KEY AUTO_INCREMENT,
    class_id INT NOT NULL,
    module_name VARCHAR(100) NOT NULL,
    content TEXT,
    FOREIGN KEY (class_id) REFERENCES Road_Safety_Classes(class_id)
);

-- 4. Quizzes
CREATE TABLE Quizzes (
    quiz_id INT PRIMARY KEY AUTO_INCREMENT,
    module_id INT NOT NULL,
    quiz_name VARCHAR(100) NOT NULL,
    FOREIGN KEY (module_id) REFERENCES Learning_Modules(module_id)
);

-- 5. Quiz Questions
CREATE TABLE Quiz_Questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    quiz_id INT NOT NULL,
    question TEXT NOT NULL,
    FOREIGN KEY (quiz_id) REFERENCES Quizzes(quiz_id)
);

-- 6. Quiz Attempts
CREATE TABLE Quiz_Attempts (
    attempt_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    quiz_id INT NOT NULL,
    score INT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (quiz_id) REFERENCES Quizzes(quiz_id)
);

-- 7. Quiz Answers
CREATE TABLE Quiz_Answers (
    answer_id INT PRIMARY KEY AUTO_INCREMENT,
    attempt_id INT NOT NULL,
    question_id INT NOT NULL,
    answer TEXT,
    FOREIGN KEY (attempt_id) REFERENCES Quiz_Attempts(attempt_id),
    FOREIGN KEY (question_id) REFERENCES Quiz_Questions(question_id)
);

-- 8. Problem Reports
CREATE TABLE Problem_Reports (
    report_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    problem_type VARCHAR(100),
    description TEXT NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);
