-- -------------------------------
-- STEP 1: CREATE DATABASE
-- -------------------------------
CREATE DATABASE IF NOT EXISTS librarydb;
USE librarydb;


-- -------------------------------
-- STEP 2: CREATE USERS TABLE
-- -------------------------------
-- The 'users' table stores login credentials and roles.
-- Roles:
--   - 'admin' : Can manage books and view all records
--   - 'member': Can only view available books

CREATE TABLE IF NOT EXISTS users (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(50) NOT NULL,
    Role ENUM('admin', 'member') NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- -------------------------------
-- STEP 3: CREATE BOOKS TABLE
-- -------------------------------
-- The 'books' table stores all available books in the library.

CREATE TABLE IF NOT EXISTS books (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    Genre VARCHAR(50),
    Year INT,
    Quantity INT DEFAULT 1,
    AddedOn TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- -------------------------------
-- STEP 4: CREATE ISSUED_BOOKS TABLE
-- -------------------------------
-- This table stores information about which member has borrowed which book.

CREATE TABLE IF NOT EXISTS issued_books (
    IssueId INT AUTO_INCREMENT PRIMARY KEY,
    UserId INT NOT NULL,
    BookId INT NOT NULL,
    IssueDate DATE DEFAULT (CURRENT_DATE),
    ReturnDate DATE,
    FOREIGN KEY (UserId) REFERENCES users(Id),
    FOREIGN KEY (BookId) REFERENCES books(Id)
);


-- -------------------------------
-- STEP 5: INSERT SAMPLE USERS
-- -------------------------------
INSERT INTO users (FullName, Username, Password, Role) VALUES
('Librarian Admin', 'libadmin', 'adminpass', 'admin'),
('John Doe', 'john.doe', 'john123', 'member'),
('Anusha T', 'anusha', '1234', 'member'),
('Kavi R', 'kavi', 'kavi2025', 'member');


-- -------------------------------
-- STEP 6: INSERT SAMPLE BOOKS
-- -------------------------------
INSERT INTO books (Title, Author, ISBN, Genre, Year, Quantity) VALUES
('The Great Java Adventure', 'A. Programmer', '978-0134685991', 'Programming', 2022, 3),
('Database Design Handbook', 'S. Query', '978-1449372820', 'Database', 2021, 2),
('Python Crash Course', 'E. Matthes', '978-1593276034', 'Programming', 2023, 4),
('The Art of Computer Programming', 'D. Knuth', '978-0201896831', 'Algorithms', 2019, 1),
('Web Development with HTML & CSS', 'J. Duckett', '978-1118008188', 'Web Design', 2020, 5);


-- -------------------------------
-- STEP 7: INSERT SAMPLE ISSUE RECORDS
-- -------------------------------
INSERT INTO issued_books (UserId, BookId, IssueDate, ReturnDate) VALUES
(2, 1, '2024-01-10', '2024-01-20'),
(3, 2, '2024-03-05', '2024-03-15'),
(4, 3, '2024-04-01', NULL);


-- -------------------------------
-- STEP 8: SAMPLE SELECT QUERIES
-- -------------------------------
-- 1. View all users
SELECT * FROM users;

-- 2. View all available books
SELECT Title, Author, Genre, Year, Quantity FROM books;

-- 3. View all books currently issued
SELECT u.FullName AS 'Borrower', b.Title AS 'Book Title', i.IssueDate, i.ReturnDate
FROM issued_books i
JOIN users u ON i.UserId = u.Id
JOIN books b ON i.BookId = b.Id;


-- -------------------------------
-- STEP 9: SAMPLE UPDATE QUERIES
-- -------------------------------
-- 1. Update quantity of a book
UPDATE books SET Quantity = Quantity - 1 WHERE Id = 1;

-- 2. Change a user's password
UPDATE users SET Password = 'newpass123' WHERE Username = 'john.doe';


-- -------------------------------
-- STEP 10: SAMPLE DELETE QUERIES
-- -------------------------------
-- 1. Remove a book record (if needed)
DELETE FROM books WHERE Title = 'Old Book Title';

-- 2. Delete inactive members
DELETE FROM users WHERE Role = 'member' AND CreatedAt < '2023-01-01';


-- -------------------------------
-- STEP 11: VIEW FINAL DATA
-- -------------------------------
SELECT * FROM users;
SELECT * FROM books;
SELECT * FROM issued_books;



