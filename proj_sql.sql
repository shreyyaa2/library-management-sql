SHOW DATABASES;
CREATE DATABASE Library;
use Library;
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Category VARCHAR(50),
    AvailableCopies INT
);
CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Department VARCHAR(50),
    LastBorrowDate DATE
);
CREATE TABLE IssuedBooks (
    IssueID INT PRIMARY KEY AUTO_INCREMENT,
    BookID INT,
    StudentID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);
INSERT INTO Books (Title, Author, Category, AvailableCopies) VALUES
('Wise and Otherwise', 'Sudha Murthy', 'Fiction', 5),
('The Day I Stopped Drinking Milk', 'Sudha Murthy', 'Fiction', 4),
('Mahashweta', 'Sudha Murthy', 'Fiction', 3),
('Dollar Bahu', 'Sudha Murthy', 'Fiction', 6),
('House of Cards', 'Sudha Murthy', 'Fiction', 4),
('The Mother I Never Knew', 'Sudha Murthy', 'Fiction', 5),
('Three Thousand Stitches', 'Sudha Murthy', 'Fiction', 3),
('Grandma’s Bag of Stories', 'Sudha Murthy', 'Children', 7),
('How I Taught My Grandmother to Read', 'Sudha Murthy', 'Children', 6),
('The Magic Drum and Other Favourite Stories', 'Sudha Murthy', 'Children', 5);
INSERT INTO Students (Name, Department, LastBorrowDate) VALUES
('Shreya', 'CSE', '2026-03-10'),
('Divya', 'IT', '2026-02-25'),
('Anjali', 'ECE', '2026-03-15'),
('Priya', 'EEE', '2025-12-20'),
('Shaari', 'CSE', '2026-03-05');
INSERT INTO IssuedBooks (BookID, StudentID, IssueDate, ReturnDate) VALUES
(1, 1, '2026-03-01', NULL),        -- overdue
(2, 2, '2026-03-25', NULL),        -- not overdue
(3, 3, '2026-02-15', '2026-02-20'), -- returned
(4, 1, '2026-03-10', '2026-03-12'); -- returned quickly
SELECT 
    s.Name,
    b.Title,
    i.IssueDate
FROM IssuedBooks i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID
WHERE i.ReturnDate IS NULL
AND DATEDIFF(CURDATE(), i.IssueDate) > 14;
-- penalty
SELECT 
    s.Name,
    b.Title,
    i.IssueDate,
    DATEDIFF(CURDATE(), i.IssueDate) AS DaysOverdue,
    (DATEDIFF(CURDATE(), i.IssueDate) - 14) * 10 AS Fine
FROM IssuedBooks i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID
WHERE i.ReturnDate IS NULL
AND DATEDIFF(CURDATE(), i.IssueDate) > 14;
SELECT 
    b.Category,
    COUNT(*) AS TotalBorrows
FROM IssuedBooks i
JOIN Books b ON i.BookID = b.BookID
GROUP BY b.Category
ORDER BY TotalBorrows DESC;
 