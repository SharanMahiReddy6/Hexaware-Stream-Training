CREATE DATABASE LibraryDB;

USE LibraryDB;

CREATE TABLE Authors (
    AuthorId INT PRIMARY KEY IDENTITY(1,1),
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
);

CREATE TABLE Books (
    BookId INT PRIMARY KEY IDENTITY(1,1),
    BookTitle VARCHAR(150) NOT NULL,
    AuthorId INT NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    AvailableCopies INT NOT NULL CHECK (AvailableCopies >= 0),

    FOREIGN KEY (AuthorId) REFERENCES Authors(AuthorId)
);

CREATE TABLE Members (
    MemberId INT PRIMARY KEY IDENTITY(1,1),
    MemberName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    City VARCHAR(50) NOT NULL,
    JoiningDate DATE DEFAULT GETDATE(),
    IsActive BIT DEFAULT 1
);

CREATE TABLE Borrowings (
    BorrowId INT PRIMARY KEY IDENTITY(1,1),
    MemberId INT NOT NULL,
    BookId INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10,2) DEFAULT 0 CHECK (FineAmount >= 0),

    FOREIGN KEY (MemberId) REFERENCES Members(MemberId),
    FOREIGN KEY (BookId) REFERENCES Books(BookId)
);

INSERT INTO Authors (AuthorName, Country) VALUES
('James Clear', 'USA'),
('Robert Martin', 'USA'),
('A P J Abdul Kalam', 'India'),
('J K Rowling', 'UK'),
('Morgan Housel', 'USA'),
('Chetan Bhagat', 'India'),
('Paulo Coelho', 'Brazil'),
('George Orwell', 'UK');

INSERT INTO Books (BookTitle, AuthorId, Category, Price, AvailableCopies) VALUES
('Atomic Habits', 1, 'Self Help', 550, 10),
('Clean Code', 2, 'Programming', 850, 5),
('Clean Architecture', 2, 'Programming', 950, 3),
('Wings of Fire', 3, 'Biography', 350, 12),
('Ignited Minds', 3, 'Motivation', 300, 8),
('Harry Potter 1', 4, 'Fiction', 650, 6),
('Harry Potter 2', 4, 'Fiction', 700, 4),
('Psychology of Money', 5, 'Finance', 450, 15),
('Five Point Someone', 6, 'Fiction', 250, 7),
('Two States', 6, 'Fiction', 300, 0),
('The Alchemist', 7, 'Fiction', 400, 9),
('The Pilgrimage', 7, 'Fiction', 500, 2);

INSERT INTO Members (MemberName, Email, City, JoiningDate) VALUES
('Rahul', 'rahul@example.com', 'Hyderabad', '2025-01-10'),
('Ayesha', 'ayesha@example.com', 'Chennai', '2025-02-15'),
('Vikram', 'vikram@example.com', 'Mumbai', '2025-03-20'),
('Sneha', 'sneha@example.com', 'Hyderabad', '2025-04-12'),
('Arjun', 'arjun@example.com', 'Bangalore', '2025-05-18'),
('Fatima', 'fatima@example.com', 'Pune', '2025-06-25'),
('Kiran', 'kiran@example.com', 'Hyderabad', '2025-07-14'),
('Divya', 'divya@example.com', 'Chennai', '2025-08-30'),
('Imran', 'imran@example.com', 'Mumbai', '2025-09-11'),
('Neha', 'neha@example.com', 'Delhi', '2025-10-22');

INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate, FineAmount)
VALUES
(1, 1, '2026-01-01', '2026-01-15', '2026-01-14', 0),
(2, 2, '2026-01-03', '2026-01-17', '2026-01-20', 30),
(3, 4, '2026-01-05', '2026-01-19', NULL, 0),
(4, 3, '2026-01-07', '2026-01-21', '2026-01-25', 40),
(1, 5, '2026-02-01', '2026-02-15', '2026-02-12', 0),
(5, 6, '2026-02-03', '2026-02-17', NULL, 0),
(6, 7, '2026-02-05', '2026-02-19', '2026-02-22', 30),
(7, 8, '2026-02-07', '2026-02-21', '2026-02-20', 0),
(2, 1, '2026-03-01', '2026-03-15', NULL, 0),
(3, 9, '2026-03-03', '2026-03-17', '2026-03-20', 30),
(4, 2, '2026-03-05', '2026-03-19', NULL, 0),
(8, 4, '2026-03-07', '2026-03-21', '2026-03-21', 0),
(1, 8, '2026-04-01', '2026-04-15', '2026-04-20', 50),
(5, 3, '2026-04-03', '2026-04-17', NULL, 0),
(6, 11, '2026-04-05', '2026-04-19', '2026-04-18', 0);

-- Select Queries

SELECT * FROM Authors;

SELECT BookTitle, Price FROM Books;

SELECT * FROM Books
WHERE Category = 'Fiction';

SELECT * FROM Books
WHERE Price > 500;

SELECT * FROM Books
WHERE Price BETWEEN 300 AND 700;

SELECT * FROM Members
WHERE City = 'Hyderabad';

SELECT * FROM Members
WHERE City IN ('Hyderabad', 'Chennai');

SELECT * FROM Members
WHERE MemberName LIKE 'A%';

SELECT * FROM Books
WHERE BookTitle LIKE '%Clean%';

SELECT * FROM Books
WHERE AvailableCopies < 5;

SELECT * FROM Books
WHERE AvailableCopies = 0;

SELECT TOP 5 * FROM Books
ORDER BY Price DESC;

SELECT DISTINCT Category FROM Books;

SELECT * FROM Books
ORDER BY Price DESC;

SELECT * FROM Members
WHERE JoiningDate > '2025-06-01';

SELECT * FROM Borrowings
WHERE ReturnDate IS NULL;

SELECT * FROM Borrowings
WHERE FineAmount > 0;

SELECT * FROM Books
WHERE BookId IN (
    SELECT BookId
    FROM Borrowings
    WHERE BorrowDate >= '2026-02-01' AND BorrowDate < '2026-03-01'
);

-- JOINS

-- INNER JOIN

SELECT B.BookTitle, A.AuthorName FROM Books B
INNER JOIN Authors A
ON B.AuthorId = A.AuthorId;

SELECT B.BookTitle, A.AuthorName, A.Country FROM Books B
INNER JOIN Authors A
ON B.AuthorId = A.AuthorId;

SELECT M.MemberName, B.BookTitle FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId;

SELECT M.MemberName, B.BookTitle, BR.BorrowDate FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId;

SELECT M.MemberName, B.BookTitle, BR.FineAmount FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId
WHERE BR.FineAmount > 0;

SELECT B.BookTitle, M.MemberName FROM Books B
INNER JOIN Borrowings BR
ON B.BookId = BR.BookId
INNER JOIN Members M
ON BR.MemberId = M.MemberId
WHERE M.City = 'Hyderabad';

SELECT B.BookTitle, M.MemberName FROM Books B
INNER JOIN Borrowings BR
ON B.BookId = BR.BookId
INNER JOIN Members M
ON BR.MemberId = M.MemberId
WHERE B.Category = 'Programming';

SELECT M.MemberName, B.BookTitle, A.AuthorName, BR.BorrowDate FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId
INNER JOIN Authors A
ON B.AuthorId = A.AuthorId;

-- LEFT JOIN

SELECT M.MemberName, BR.BorrowId, BR.BookId, BR.BorrowDate FROM Members M
LEFT JOIN Borrowings BR
ON M.MemberId = BR.MemberId;

SELECT M.* FROM Members M
LEFT JOIN Borrowings BR
ON M.MemberId = BR.MemberId
WHERE BR.BorrowId IS NULL;

SELECT B.BookTitle, BR.BorrowId, BR.MemberId, BR.BorrowDate FROM Books B
LEFT JOIN Borrowings BR
ON B.BookId = BR.BookId;

SELECT B.* FROM Books B
LEFT JOIN Borrowings BR
ON B.BookId = BR.BookId
WHERE BR.BorrowId IS NULL;

SELECT A.* FROM Authors A
LEFT JOIN Books B
ON A.AuthorId = B.AuthorId
WHERE B.BookId IS NULL;

-- RIGHT JOIN

SELECT A.AuthorName, B.BookTitle FROM Books B
RIGHT JOIN Authors A
ON B.AuthorId = A.AuthorId;

SELECT M.MemberName, BR.BorrowId, BR.BookId, BR.BorrowDate FROM Borrowings BR
RIGHT JOIN Members M
ON BR.MemberId = M.MemberId;

-- FULL OUTER JOIN

SELECT A.AuthorId, A.AuthorName, B.BookTitle FROM Authors A
FULL OUTER JOIN Books B
ON A.AuthorId = B.AuthorId;

SELECT A.AuthorId, A.AuthorName, B.BookTitle FROM Authors A
FULL OUTER JOIN Books B
ON A.AuthorId = B.AuthorId
WHERE A.AuthorId IS NULL OR B.BookId IS NULL;

-- SELF JOIN

SELECT M1.MemberName, M2.MemberName, M1.City FROM Members M1
INNER JOIN Members M2
ON M1.City = M2.City
AND M1.MemberId < M2.MemberId;

SELECT B1.BookTitle, B2.BookTitle, B1.AuthorId FROM Books B1
INNER JOIN Books B2
ON B1.AuthorId = B2.AuthorId
AND B1.BookId < B2.BookId;

-- CROSS JOIN

SELECT M.MemberName, B.BookTitle FROM Members M
CROSS JOIN Books B;


-- AGGREGATE FUNCTIONS

SELECT COUNT(*) AS TotalBooks FROM Books;

SELECT SUM(AvailableCopies) AS TotalAvailableCopies FROM Books;

SELECT MAX(Price) AS HighestPrice FROM Books;

SELECT MIN(Price) AS LowestPrice FROM Books;

SELECT AVG(Price) AS AveragePrice FROM Books;

SELECT SUM(FineAmount) AS TotalFines FROM Borrowings;

SELECT City, COUNT(*) AS TotalMembers FROM Members
GROUP BY City;

SELECT Category, COUNT(*) AS TotalBooks FROM Books
GROUP BY Category;

SELECT Category, AVG(Price) AS AveragePrice FROM Books
GROUP BY Category;

SELECT A.AuthorName, COUNT(B.BookId) AS TotalBooks FROM Authors A
LEFT JOIN Books B
ON A.AuthorId = B.AuthorId
GROUP BY A.AuthorName;

SELECT M.MemberName, COUNT(BR.BorrowId) AS TotalBorrowings FROM Members M
LEFT JOIN Borrowings BR
ON M.MemberId = BR.MemberId
GROUP BY M.MemberName;

SELECT M.MemberName, COUNT(BR.BorrowId) AS TotalBorrowings FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
GROUP BY M.MemberName
HAVING COUNT(BR.BorrowId) > 1;

SELECT Category, COUNT(*) AS TotalBooks FROM Books
GROUP BY Category
HAVING COUNT(*) > 2;

SELECT M.MemberName, SUM(BR.FineAmount) AS TotalFine FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
GROUP BY M.MemberName;

SELECT B.BookTitle, COUNT(BR.BorrowId) AS BorrowCount FROM Books B
INNER JOIN Borrowings BR
ON B.BookId = BR.BookId
GROUP BY B.BookId, B.BookTitle
HAVING COUNT(BR.BorrowId) = (
    SELECT MAX(BorrowCount) FROM (
        SELECT COUNT(*) AS BorrowCount FROM Borrowings
        GROUP BY BookId
    ) AS T
);

SELECT SUM(Price * AvailableCopies) AS TotalInventoryValue FROM Books;

-- CHALLENGE QUESTIONS

SELECT MAX(Price) AS SecondHighestPrice FROM Books
WHERE Price < (
    SELECT MAX(Price) FROM Books
);

SELECT * FROM Books
WHERE Price > (
    SELECT AVG(Price) FROM Books
);

SELECT * FROM Books B
WHERE Price = (
    SELECT MAX(Price) FROM Books
    WHERE Category = B.Category
);

SELECT M.MemberName, COUNT(DISTINCT B.Category) AS TotalCategories FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId
GROUP BY M.MemberId, M.MemberName
HAVING COUNT(DISTINCT B.Category) > 1;

SELECT M.MemberId, M.MemberName FROM Members M
INNER JOIN Borrowings BR
ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
HAVING SUM(BR.FineAmount) = 0;

SELECT B.BookTitle, BR.BorrowDate, BR.DueDate FROM Books B
INNER JOIN Borrowings BR
ON B.BookId = BR.BookId
WHERE BR.ReturnDate IS NULL
AND BR.DueDate < '2026-12-29';

SELECT
    B.BookTitle,
    BR.DueDate,
    DATEDIFF(DAY, BR.DueDate, '2026-12-29') AS OverdueDays,
    DATEDIFF(DAY, BR.DueDate, '2026-12-29') * 10 AS PendingFine
FROM Books B
INNER JOIN Borrowings BR
ON B.BookId = BR.BookId
WHERE BR.ReturnDate IS NULL
AND BR.DueDate < '2026-12-29';

SELECT A.AuthorName, COUNT(BR.BorrowId) AS TotalBorrowings FROM Authors A
INNER JOIN Books B
ON A.AuthorId = B.AuthorId
INNER JOIN Borrowings BR
ON B.BookId = BR.BookId
GROUP BY A.AuthorId, A.AuthorName
HAVING COUNT(BR.BorrowId) = (
    SELECT MAX(BorrowCount) FROM (
        SELECT COUNT(BR2.BorrowId) AS BorrowCount FROM Books B2
        INNER JOIN Borrowings BR2
        ON B2.BookId = BR2.BookId
        GROUP BY B2.AuthorId
    ) AS T
);

SELECT TOP 3
    M.MemberId,
    M.MemberName,
    COUNT(BR.BorrowId) AS BorrowCount
FROM Members M
LEFT JOIN Borrowings BR
ON M.MemberId = BR.MemberId
GROUP BY M.MemberId, M.MemberName
ORDER BY COUNT(BR.BorrowId) DESC, M.MemberId ASC;


SELECT
    M.MemberName,
    M.City,
    B.BookTitle,
    A.AuthorName,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate,
    BR.FineAmount,
    CASE
        WHEN BR.ReturnDate IS NULL
             AND BR.DueDate < '2026-12-29'
            THEN 'Overdue'
        WHEN BR.ReturnDate IS NULL
             AND BR.DueDate >= '2026-12-29'
            THEN 'Currently Borrowed'
        WHEN BR.ReturnDate <= BR.DueDate
            THEN 'Returned on Time'
        ELSE 'Returned Late'
    END AS BorrowStatus
FROM Borrowings BR
INNER JOIN Members M
ON BR.MemberId = M.MemberId
INNER JOIN Books B
ON BR.BookId = B.BookId
INNER JOIN Authors A
ON B.AuthorId = A.AuthorId;


-- INSERT 

INSERT INTO Authors (AuthorName, Country)
VALUES ('Robin Sharma', 'Canada');

INSERT INTO Books (BookTitle, AuthorId, Category, Price, AvailableCopies)
VALUES
('The 5 AM Club', SCOPE_IDENTITY(), 'Self Help', 600, 10),
('The Monk Who Sold His Ferrari', SCOPE_IDENTITY(), 'Self Help', 450, 8);

INSERT INTO Members (MemberName, Email, City)
VALUES
('Zaid', 'zaid@example.com', 'Hyderabad'),
('Kavya', 'kavya@example.com', 'Bangalore');

INSERT INTO Borrowings
(MemberId, BookId, BorrowDate, DueDate, ReturnDate)
VALUES
(
    (SELECT MemberId FROM Members WHERE Email = 'zaid@example.com'),
    (SELECT BookId FROM Books WHERE BookTitle = 'The 5 AM Club'),
    '2026-12-20',
    '2027-01-03',
    NULL
);

-- UPDATE

UPDATE Books 
SET Price = 650
WHERE BookTitle = 'Atomic Habits';

UPDATE Books
SET Price = Price * 1.10
WHERE Category = 'Programming';

UPDATE Books
SET Price = Price * 0.95
WHERE Category = 'Fiction';

UPDATE Members
SET City = 'Bangalore'
WHERE MemberName = 'Rahul';

UPDATE Members
SET IsActive = 0
WHERE MemberName = 'Neha';

UPDATE Books
SET AvailableCopies = AvailableCopies + 5
WHERE BookTitle = 'Clean Code';

UPDATE Books
SET AvailableCopies = 10
WHERE BookTitle = 'Two States';

UPDATE Books
SET AvailableCopies = AvailableCopies - 1
WHERE BookTitle = 'The 5 AM Club';

UPDATE Borrowings
SET ReturnDate = '2026-01-25'
WHERE BorrowId = 3;

UPDATE Borrowings
SET FineAmount = DATEDIFF(DAY, DueDate, ReturnDate) * 10
WHERE BorrowId = 3;

-- DELETE 

DELETE FROM Members
WHERE MemberName = 'Kavya';

DELETE FROM Members
WHERE IsActive = 0
AND MemberId NOT IN (
    SELECT MemberId
    FROM Borrowings
);

DELETE FROM Books
WHERE BookTitle = 'The Pilgrimage';

DELETE FROM Authors
WHERE AuthorId NOT IN (
    SELECT AuthorId
    FROM Books
);

DELETE FROM Borrowings
WHERE ReturnDate < '2026-02-01';

DELETE FROM Authors
WHERE AuthorName = 'Robin Sharma';







