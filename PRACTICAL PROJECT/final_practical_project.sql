CREATE DATABASE final;
USE final;


CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);
INSERT INTO Authors VALUES
(1, 'J.K. Rowling', 'jkrowling@gmail.com'),
(2, 'Robert Kiyosaki', 'robert@gmail.com'),
(3, 'Chetan Bhagat', 'chetan@gmail.com'),
(4, 'R.K. Narayan', 'rknarayan@gmail.com'),
(5, 'George Orwell', 'george@gmail.com'),
(6, 'Paulo Coelho', 'paulo@gmail.com');

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(150),
    author_id INT,
    category VARCHAR(50),
    isbn VARCHAR(20),
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

INSERT INTO Books VALUES
(101, 'Harry Potter', 1, 'Fantasy', '9780747532699', '1997-06-26', 500.00, 10),
(102, 'Rich Dad Poor Dad', 2, 'Finance', '9781612680194', '1997-04-08', 350.00, 8),
(103, 'Five Point Someone', 3, 'Fiction', '9788129104595', '2004-05-01', 250.00, 12),
(104, 'Malgudi Days', 4, 'Fiction', '9788185986173', '1943-01-01', 300.00, 6),
(105, '1984', 5, 'Dystopian', '9780451524935', '1949-06-08', 400.00, 9),
(106, 'The Alchemist', 6, 'Adventure', '9780061122415', '1988-01-01', 450.00, 7);



CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE
);

INSERT INTO Members VALUES
(201, 'Rahul Sharma', 'rahul@gmail.com', '9876543210', '2025-01-10'),
(202, 'Priya Patel', 'priya@gmail.com', '9876543211', '2025-02-15'),
(203, 'Amit Shah', 'amit@gmail.com', '9876543212', '2025-03-20'),
(204, 'Neha Verma', 'neha@gmail.com', '9876543213', '2025-04-05'),
(205, 'Rohan Mehta', 'rohan@gmail.com', '9876543214', '2025-05-12'),
(206, 'Sneha Joshi', 'sneha@gmail.com', '9876543215', '2025-06-18');

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10,2),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

INSERT INTO Transactions VALUES
(301, 201, 101, '2025-07-01', '2025-07-10', 0.00),
(302, 202, 102, '2025-07-03', '2025-07-15', 20.00),
(303, 203, 103, '2025-07-05', '2025-07-12', 0.00),
(304, 204, 104, '2025-07-08', NULL, 0.00),
(305, 205, 105, '2025-07-10', '2025-07-25', 50.00),
(306, 206, 106, '2025-07-12', NULL, 0.00);



SELECT * from authors;

SELECT * from books;

SELECT * from members;

SELECT * from transactions;


--
INSERT INTO Authors
VALUES (7, 'Dan Brown', 'dan@gmail.com');

INSERT INTO Books
VALUES (107, 'The Da Vinci Code', 7, 'Mystery',
'9780307474278', '2003-03-18', 550.00, 5);

INSERT INTO Members
VALUES (207, 'Arjun Patel', 'arjun@gmail.com',
'9876543216', '2025-07-01');


UPDATE Books
SET available_copies = available_copies - 1
WHERE book_id = 101
AND available_copies > 0;


UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 101;


SELECT *
FROM Members m
WHERE NOT EXISTS (SELECT 1
FROM Transactions t
WHERE t.member_id = m.member_id
AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR))
AND NOT EXISTS (SELECT 1
FROM Transactions t
WHERE t.member_id = m.member_id
);


DELETE FROM Members
WHERE member_id NOT IN (
SELECT DISTINCT member_id
FROM Transactions
);


SELECT * FROM Books
WHERE available_copies > 0;


--

SELECT * FROM Books
WHERE published_date > '2015-12-31';


SELECT * FROM Books
ORDER BY price DESC
LIMIT 5;


SELECT * FROM Members
WHERE membership_date < '2022-01-01';

--


SELECT *
FROM Books
WHERE category = 'Fiction'
AND price < 500;

SELECT *
FROM Books
WHERE NOT available_copies > 0;


SELECT m.*
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
GROUP BY m.member_id
HAVING m.membership_date > '2020-12-31'
OR COUNT(t.transaction_id) > 3;


--

SELECT *
FROM Books
ORDER BY title ASC;


SELECT m.member_id, m.name, COUNT(t.transaction_id) AS total_books_borrowed 
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
GROUP BY m.member_id, m.name;


SELECT category, COUNT(book_id) AS total_books
FROM Books GROUP BY category;


--

SELECT category,
COUNT(*) AS total_books
FROM Books
GROUP BY category;

SELECT AVG(price) AS average_price
FROM Books;


SELECT b.book_id, b.title,
COUNT(t.transaction_id) AS borrow_count
FROM Books b
INNER JOIN Transactions t
ON b.book_id = t.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC
LIMIT 1;


SELECT SUM(fine_amount) AS total_fines
FROM Transactions;


--

SELECT b.book_id, b.title, a.name AS author_name
FROM Books b
INNER JOIN Authors a
ON b.author_id = a.author_id;


SELECT m.member_id, m.name,
t.book_id, t.borrow_date, t.return_date
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id;


SELECT b.book_id, b.title
FROM Transactions t
RIGHT JOIN Books b
ON t.book_id = b.book_id
WHERE t.transaction_id IS NULL;



SELECT m.member_id, m.name,
t.transaction_id
FROM Members m
LEFT JOIN Transactions t
ON m.member_id = t.member_id
WHERE t.transaction_id IS NULL

UNION

SELECT m.member_id, m.name,
t.transaction_id
FROM Transactions t
LEFT JOIN Members m
ON m.member_id = t.member_id
WHERE m.member_id IS NULL;



--

SELECT *
FROM Books
WHERE book_id IN (
SELECT book_id
FROM Transactions
WHERE member_id IN (
SELECT member_id
FROM Members
WHERE membership_date > '2022-12-31')
);


SELECT b.book_id, b.title
FROM Books b
WHERE b.book_id IN (SELECT book_id
FROM Transactions
GROUP BY book_id
HAVING COUNT(*) = (
SELECT MAX(borrow_count)
FROM (
SELECT COUNT(*) AS borrow_count
FROM Transactions
GROUP BY book_id) AS book_counts)
);


SELECT *
FROM Members
WHERE member_id NOT IN (SELECT member_id
FROM Transactions);


--
SELECT YEAR(published_date) AS publication_year,
COUNT(*) AS total_books
FROM Books
GROUP BY YEAR(published_date)
ORDER BY publication_year;


SELECT transaction_id, member_id, book_id,
DATEDIFF(return_date, borrow_date) AS days_borrowed
FROM Transactions
WHERE return_date IS NOT NULL;


SELECT transaction_id,
DATE_FORMAT(borrow_date, '%d-%m-%Y') AS formatted_borrow_date
FROM Transactions;



--

UPDATE Books
SET title = UPPER(title);


UPDATE Authors
SET name = TRIM(name);

UPDATE Authors
SET email = 'Not Provided'
WHERE email IS NULL OR TRIM(email) = '';



--

SELECT m.member_id, m.name,
CASE WHEN EXISTS ( SELECT 1
FROM Transactions t
WHERE t.member_id = m.member_id
AND t.borrow_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH))
THEN 'Active'
ELSE 'Inactive'
END AS Membership_Status
FROM Members m;


SELECT book_id, title, published_date,
CASE WHEN YEAR(published_date) > 2020
THEN 'New Arrival'
WHEN YEAR(published_date) < 2000
THEN 'Classic'
ELSE 'Regular'
END AS book_category
FROM Books;






