
CREATE DATABASE library_system
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE library_system;

-- ตารางสมาชิก
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('member', 'admin') DEFAULT 'member',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ตารางหนังสือ
CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    quantity INT NOT NULL DEFAULT 1,
    available INT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ตารางการยืมคืน
CREATE TABLE borrowings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,
    status ENUM('borrowed', 'returned') DEFAULT 'borrowed',

    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (book_id) REFERENCES books(id)
);

-- เพิ่มหนังสือตัวอย่าง
INSERT INTO books
(title, author, category, quantity, available)
VALUES
('เจ้าชายน้อย', 'Antoine de Saint-Exupery', 'วรรณกรรม', 5, 5),
('แฮร์รี่ พอตเตอร์', 'J.K. Rowling', 'แฟนตาซี', 3, 3),
('ความสุขของกะทิ', 'งามพรรณ เวชชาชีวะ', 'วรรณกรรม', 4, 4),
('โลกของแมว', 'นักเขียนทั่วไป', 'ทั่วไป', 2, 2);
