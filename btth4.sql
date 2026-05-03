DROP DATABASE IF EXISTS edu_pro;
CREATE DATABASE edu_pro;
USE edu_pro;

-- Sinh viên
CREATE TABLE students(
    student_id VARCHAR(10) PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    major VARCHAR(100)
);

-- Khóa học
CREATE TABLE courses(
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    tuition_fee DECIMAL(10,2)
);

-- Đăng ký học
CREATE TABLE enrollments(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    score DECIMAL(4,2),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- =========================================
-- DỮ LIỆU MẪU
-- =========================================

-- Sinh viên
INSERT INTO students(student_id, student_name, age, major) VALUES
('SV001', 'Nguyen Van A', 22, 'CNTT'),
('SV002', 'Tran Thi B', 20, 'QTKD'),
('SV003', 'Le Van C', 19, 'CNTT'),
('SV004', 'Pham Thi D', 23, 'Marketing'),
('SV005', 'Hoang Van E', 18, 'CNTT');

-- Khóa học
INSERT INTO courses(course_id, course_name, tuition_fee) VALUES
('KH001', 'Tiếng Anh Giao Tiếp', 2500000),
('KH002', 'Lập Trình Java', 3000000),
('KH003', 'Triết học', 1500000),
('KH004', 'Cơ sở dữ liệu', 2800000);

-- Đăng ký học
INSERT INTO enrollments(student_id, course_id, score) VALUES
('SV001', 'KH001', 9.5),
('SV002', 'KH001', 9.5),
('SV003', 'KH001', 8.0),
('SV001', 'KH002', 7.5),
('SV003', 'KH002', 8.5),
('SV002', 'KH003', 6.0),
('SV004', 'KH003', 5.0);

-- 1. TÌM SINH VIÊN TRẺ HƠN SINH VIÊN CÓ MÃ "SV001"
SELECT *
FROM students
WHERE age < (
    SELECT age
    FROM students
    WHERE student_id = 'SV001'
);

-- 2. TÌM THỦ KHOA MÔN "TIẾNG ANH GIAO TIẾP"
-- HIỂN THỊ TẤT CẢ NẾU ĐỒNG ĐIỂM CAO NHẤT
SELECT 
    s.student_id,
    s.student_name,
    e.score
FROM students s
JOIN enrollments e
    ON s.student_id = e.student_id
JOIN courses c
    ON e.course_id = c.course_id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2
        ON e2.course_id = c2.course_id
    WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

-- 3. TÌM SINH VIÊN CHƯA ĐĂNG KÝ KHÓA HỌC NÀO
SELECT *
FROM students
WHERE student_id NOT IN (
    SELECT student_id
    FROM enrollments
);

-- 4. XÓA KHÓA HỌC "TRIẾT HỌC" KHÔNG BỊ LỖI FOREIGN KEY
-- BƯỚC 1: XÓA CÁC BẢN GHI ĐĂNG KÝ TRƯỚC
DELETE FROM enrollments
WHERE course_id = (
    SELECT course_id_temp.course_id
    FROM (
        SELECT course_id
        FROM courses
        WHERE course_name = 'Triết học'
    ) AS course_id_temp
);

-- BƯỚC 2: XÓA KHÓA HỌC
DELETE FROM courses
WHERE course_name = 'Triết học';