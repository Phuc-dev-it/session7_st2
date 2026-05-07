/*
1. Giải pháp kiến trúc (Scalar Subquery)
cần vừa giữ từng dòng khóa học, vừa lấy được giá trung bình toàn bộ bảng.
=> Cách đúng: nhét Scalar Subquery vào SELECT.
Subquery (SELECT AVG(price) FROM courses) chỉ trả về 1 giá trị duy nhất
Nó được tính 1 lần và dùng cho mọi dòng
Không phá vỡ dữ liệu gốc, không cần GROUP BY
*/

CREATE DATABASE course_platform_db;
USE course_platform_db;

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO courses (title, price) VALUES
('SQL Cơ Bản', 300000),
('SQL Nâng Cao', 500000),
('Python Cho Người Mới', 400000),
('Web Fullstack', 800000),
('Data Analysis', 600000),
('Machine Learning Intro', 1000000);

SELECT 
    title,
    price,
    price - (SELECT AVG(price) FROM courses) AS Price_Difference
FROM courses;