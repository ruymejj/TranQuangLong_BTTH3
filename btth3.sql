CREATE DATABASE book_worm_db;
USE book_worm_db;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP()
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'VietNam'),
('Agatha Christie', 1890, 'England'),
('Dale Carnegie', 1888, 'USA');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat Biec', 'Van Hoc', 1, 80000, 1990),
('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 90000, 2010),
('An mang tren chuyen tau toc hanh', 'Trinh tham', 2, 120000, 1934),
('Vu an bi an tai Styles', 'Trinh tham', 2, 110000, 1920),
('Đac nhan tam', 'Ky nang', 3, 100000, 1936),
('Quang ganh lo di va vui song', 'Ky nang', 3, 95000, 1948),
('Noi buon chien tranh', 'Van hoc', 1, 85000, 1990),
('Sherlock Holmes', 'Trinh tham', 2, 130000, 1892);

INSERT INTO customers (full_name, email, phone) VALUES
('Tran Quang Long', 'ruymej@gmail.com', '0949231389'),
('Hoang Kim Ngoc', 'kimngoc1511@gmail.com', '0968638579'),
('Nguyen Thi Ngoc Tram', 'cham06@gmail.com', '0825519263'),
('Nguyen Bao Nhu', 'pukhu141107@gmail.com', '0827551557'),
('Phan Thi Nhu Quynh', 'ifyouknowyouknow@gmail.com', '0343670961');

INSERT INTO customers (full_name, email, phone)
VALUES ('Tran Khong Biet', 'ruymej@gmail.com', '0949231389');