
-- /* https://drawsql.app/teams/yarmouk-university-1/diagrams/library#*/

CREATE DATABASE library_system;
CREATE TABLE Books(
    Book_id BIGINT  NOT NULL  PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255) NOT NULL,
    Genre BIGINT NOT NULL,
    Puplication_Year DATE NOT NULL,
    Availability_Status VARCHAR(255) NOT NULL
);
CREATE TABLE Members(
    Member_id BIGINT NOT NULL  PRIMARY KEY,
    Name VARCHAR(255) NOT NULL,
    Contaqct_information VARCHAR(255) NOT NULL,
    Membership_type VARCHAR(255) NOT NULL,
    Registration_date DATE NOT NULL
);
CREATE TABLE Member_book(
    Member_id BIGINT NOT NULL,
    Book_id  BIGINT NOT NULL,
    Borrowing_Date DATE NOT NULL,
    Due_date DATE NOT NULL,
    Return_date DATE NOT NULL,
    PRIMARY KEY(Member_id, Book_id)
);

CREATE TABLE Library_staff(
    employee_id BIGINT  NOT NULL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    contact_information VARCHAR(255) NOT NULL,
    assigned_section VARCHAR(255) NOT NULL,
    Employment_date DATE NOT NULL
);
CREATE TABLE Categorise(
    category_id BIGINT  NOT NULL  PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    Description VARCHAR(255) NOT NULL
);
CREATE TABLE Reservation(
    Book_id BIGINT NOT NULL,
    Member_id BIGINT NOT NULL,
    reservation_date DATE NOT NULL,
    status VARCHAR(255) NOT NULL,
    PRIMARY KEY(Book_id, Member_id)
);

-- Books
ALTER TABLE Books
ADD CONSTRAINT fk_books_category
FOREIGN KEY (Genre) REFERENCES Categorise(category_id);

-- Member_book
ALTER TABLE Member_book
ADD CONSTRAINT fk_mb_member
FOREIGN KEY (Member_id) REFERENCES Members(Member_id);

ALTER TABLE Member_book
ADD CONSTRAINT fk_mb_book
FOREIGN KEY (Book_id) REFERENCES Books(Book_id);

-- Reservation
ALTER TABLE Reservation
ADD CONSTRAINT fk_res_member
FOREIGN KEY (Member_id) REFERENCES Members(Member_id);

ALTER TABLE Reservation
ADD CONSTRAINT fk_res_book
FOREIGN KEY (Book_id) REFERENCES Books(Book_id);


INSERT INTO Categorise VALUES
(1, 'Science', 'Scientific books'),
(2, 'Technology', 'Technology books'),
(3, 'History', 'Historical books'),
(4, 'Programming', 'Programming books'),
(5, 'Literature', 'Literature books');


INSERT INTO Books VALUES
(101, 'Physics Basics', 'John Smith', 1, '2020-01-15', 'Available'),
(102, 'Computer Networks', 'James Brown', 2, '2021-05-20', 'Borrowed'),
(103, 'World History', 'David Lee', 3, '2019-03-10', 'Available'),
(104, 'Python Programming', 'Mark Wilson', 4, '2022-07-12', 'Borrowed'),
(105, 'English Stories', 'Sarah White', 5, '2018-11-25', 'Available');


INSERT INTO Library_staff VALUES
(1, 'Mona', '0781111111', 'Science', '2020-01-10'),
(2, 'Hani', '0782222222', 'Technology', '2021-02-15'),
(3, 'Rami', '0783333333', 'History', '2019-03-20'),
(4, 'Noor', '0784444444', 'Programming', '2022-04-05'),
(5, 'Yara', '0785555555', 'Literature', '2023-05-12');

INSERT INTO Member_book VALUES
(1, 101, '2026-01-01', '2026-01-15', '2026-01-12'),
(2, 102, '2026-01-02', '2026-01-16', '2026-01-14'),
(3, 103, '2026-01-03', '2026-01-17', '2026-01-15'),
(4, 104, '2026-01-04', '2026-01-18', '2026-01-16'),
(5, 105, '2026-01-05', '2026-01-19', '2026-01-17');

INSERT INTO Reservation VALUES
(101, 2, '2026-01-10', 'Pending'),
(102, 3, '2026-01-11', 'Approved'),
(103, 1, '2026-01-12', 'Cancelled'),
(104, 5, '2026-01-13', 'Pending'),
(105, 4, '2026-01-14', 'Approved');

INSERT INTO Members VALUES
(1, 'Ahmad Ali', '0791111111', 'Gold', '2024-01-10'),
(2, 'Sara Mohammad', '0792222222', 'Silver', '2024-02-15'),
(3, 'Omar Khaled', '0793333333', 'Regular', '2024-03-20'),
(4, 'Lina Ahmad', '0794444444', 'Gold', '2024-04-05'),
(5, 'Khaled Sami', '0795555555', 'Silver', '2024-05-12'),
(6, 'Noor Hassan', '0796666666', 'Regular', '2024-06-18'),
(7, 'Maya Adel', '0797777777', 'Gold', '2024-07-22'),
(8, 'Yazan Omar', '0798888888', 'Silver', '2024-08-30'),
(9, 'Rana Tareq', '0799999999', 'Regular', '2024-09-14'),
(10, 'Hani Mahmoud', '0781111111', 'Gold', '2024-10-25');

SELECT * FROM Books;
SELECT * FROM Member_book;
SELECT * FROM Reservation;
SELECT * FROM Members;
SELECT * FROM Library_staff;
SELECT * FROM Categorise;


-- members who registered on a specific date 
SELECT Name ,reservation_date
FROM Members M
INNER JOIN Reservation R
on M.Member_id =  R.Member_id
WHERE reservation_date = '2026-01-10';

--all details of the book titled "Python Programming"
SELECT *
FROM  Books B
WHERE Title = 'Python Programming';

--Add a new column called Email to the Members table

ALTER TABLE Members
ADD Email VARCHAR(100);
SELECT * FROM Members;

-- Insert a new member 
INSERT INTO Members VALUES
(11, 'Omar', ' 9876543210', 'Student', '2024-01-10','Omar@gmail.com');


-- all members who have made reservations
SELECT Name ,reservation_date
FROM Members M
right JOIN Reservation R
on M.Member_id =  R.Member_id;


-- members who borrowed the book titled "SQL for Beginners".
SELECT Name ,Title
FROM Members M

JOIN Member_book R
on M.Member_id =  R.Member_id

JOIN Books B 
on B.Book_id =  R.Book_id
WHERE Title = 'Computer Networks';


--members who borrowed and returned the book titled "C# Programming"

SELECT Name 
FROM Members M

JOIN Member_book R
on M.Member_id =  R.Member_id

INNER JOIN Books B
on B.Book_id = R.Book_id

WHERE Title = 'Python Programming' AND R.Return_date IS NOT NULL;


--members who returned books after their due date
SELECT Name 
FROM Members M

JOIN Member_book MB
on M.Member_id =  MB.Member_id

WHERE MB.Return_date > MB.Due_date ;

--Identify books that were borrowed more than 3 times
SELECT  Title 
FROM Books B
JOIN Member_book MB
on B.Book_id=MB.Book_id
GROUP BY B.Book_id, B.Title
HAVING COUNT(MB.Book_id) > 3;

-- members who borrowed books between 01-01-2024 and 10-01-2024.

SELECT Name ,Title ,Borrowing_Date
FROM Members M

JOIN Member_book MB
on M.Member_id =  MB.Member_id

INNER JOIN Books B
on B.Book_id = MB.Book_id
WHERE Borrowing_Date Between ('2024-01-01') AND ('2026-01-03');


--Count the total number of books in the library
SELECT  Title ,COUNT(B.Title) as numberOfBooks
FROM Books B
GROUP BY B.Book_id, B.Title;

SELECT  COUNT(Book_id) as numberOfBooks
FROM Books B;


