-- Force UTF-8 communication
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- Create Database
CREATE DATABASE IF NOT EXISTS yuwangi_exam CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE yuwangi_exam;

-- 5.25 project, Initials YW
-- Candidate Table
CREATE TABLE IF NOT EXISTS YW_CANDIDATE (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    ticket_number VARCHAR(10) NOT NULL UNIQUE,
    score INT DEFAULT 0,
    exam_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    status INT DEFAULT 0 -- 0: Not started, 1: Finished
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Question Table
CREATE TABLE IF NOT EXISTS YW_QUESTION (
    id INT AUTO_INCREMENT PRIMARY KEY,
    content TEXT NOT NULL,
    type VARCHAR(20) NOT NULL, -- SINGLE, MULTIPLE
    options TEXT NOT NULL, -- JSON formatted options
    answer VARCHAR(255) NOT NULL, -- Correct answers, comma separated for multiple
    score INT DEFAULT 5
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Exam Record Table (Answers submitted by candidates)
CREATE TABLE IF NOT EXISTS YW_EXAM_RECORD (
    id INT AUTO_INCREMENT PRIMARY KEY,
    candidate_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_answer VARCHAR(255),
    is_correct BOOLEAN,
    FOREIGN KEY (candidate_id) REFERENCES YW_CANDIDATE(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES YW_QUESTION(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed Questions
INSERT INTO YW_QUESTION (content, type, options, answer, score) VALUES
('Java 中 String 是基本数据类型吗？', 'SINGLE', '["是", "不是"]', '不是', 10),
('以下哪些是 Java 的关键字？', 'MULTIPLE', '["class", "interface", "string", "void"]', 'class,interface,void', 10),
('Spring Boot 默认端口是？', 'SINGLE', '["8080", "8888", "9090", "3000"]', '8080', 10),
('HTML5 中哪些是语义化标签？', 'MULTIPLE', '["header", "div", "section", "span"]', 'header,section', 10),
('SQL 中用于删除数据的关键字是？', 'SINGLE', '["DELETE", "REMOVE", "DROP", "CLEAR"]', 'DELETE', 10);

-- Seed Candidates
INSERT INTO YW_CANDIDATE (name, ticket_number, score, status) VALUES
('张三', '1234567890', 0, 0),
('李四', '0987654321', 0, 0);

-- Admin Table
CREATE TABLE IF NOT EXISTS YW_ADMIN (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL -- Store plain text for this demo as requested "123456"
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Seed Admin
INSERT INTO YW_ADMIN (username, password) VALUES ('admin', '123456');
