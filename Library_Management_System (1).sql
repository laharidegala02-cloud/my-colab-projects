-- Library Management System

CREATE TABLE Books (
    BookID INTEGER PRIMARY KEY,
    Title TEXT,
    Author TEXT,
    Category TEXT,
    Copies INTEGER
);

CREATE TABLE Members (
    MemberID INTEGER PRIMARY KEY,
    Name TEXT,
    Phone TEXT,
    Email TEXT
);

CREATE TABLE Borrowing (
    BorrowID INTEGER PRIMARY KEY,
    BookID INTEGER,
    MemberID INTEGER,
    BorrowDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

INSERT INTO Books VALUES
(1,'Python Basics','John Smith','Programming',5),
(2,'Database Systems','Korth','Education',3),
(3,'Java Programming','James Gosling','Programming',4),
(4,'Data Structures','Mark Allen','Computer Science',6),
(5,'Operating Systems','Abraham Silberschatz','Computer Science',2);

INSERT INTO Members VALUES
(101,'Rahul','9876543210','rahul@gmail.com'),
(102,'Anjali','9123456780','anjali@gmail.com'),
(103,'Ramesh','9988776655','ramesh@gmail.com'),
(104,'Priya','9871234567','priya@gmail.com'),
(105,'Kiran','9012345678','kiran@gmail.com');

INSERT INTO Borrowing VALUES
(1,1,101,'2026-07-20','2026-07-30'),
(2,2,102,'2026-07-21','2026-07-31'),
(3,3,103,'2026-07-22','2026-08-01'),
(4,4,104,'2026-07-23','2026-08-02'),
(5,5,105,'2026-07-24','2026-08-03');

SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Borrowing;

SELECT Members.Name, Books.Title, Borrowing.BorrowDate, Borrowing.ReturnDate
FROM Borrowing
JOIN Members ON Borrowing.MemberID = Members.MemberID
JOIN Books ON Borrowing.BookID = Books.BookID;

UPDATE Borrowing
SET ReturnDate='2026-08-05'
WHERE BorrowID=1;

DELETE FROM Members
WHERE MemberID=105;

SELECT COUNT(*) AS TotalBooks FROM Books;
