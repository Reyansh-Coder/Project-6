-- Create Books table
CREATE TABLE IF NOT EXISTS Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT,
    author TEXT,
    genre TEXT,
    rating REAL,
    price INTEGER,
    stock INTEGER,
    publisher TEXT
);

-- Insert data
INSERT INTO Books
(book_id, title, author, genre, rating, price, stock, publisher)

VALUES
(1, 'The Silent Patient', 'Alex Michaelides', 'Thriller', 4.6, 499, 34, 'Celadon'),
(2, 'Atomic Habits', 'James Clear', 'Self Help', 4.9, 699, 20, 'Penguin'),
(3, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 4.8, 899, 12, 'HarperCollins'),
(4, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 4.7, 799, 18, 'Bloomsbury'),
(5, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 4.4, 450, 25, 'Plata'),
(6, 'The Psychology of Money', 'Morgan Housel', 'Finance', 4.8, 550, 30, 'Jaico'),
(7, 'Deep Work', 'Cal Newport', 'Productivity', 4.5, 620, 14, 'Grand Central'),
(8, 'Dune', 'Frank Herbert', 'Science Fiction', 4.6, 990, 8, 'Ace'),
(9, 'The Alchemist', 'Paulo Coelho', 'Fiction', 4.3, 399, 40, 'HarperOne'),
(10, 'Sherlock Holmes', 'Arthur Conan Doyle', 'Mystery', 4.7, 720, 16, 'Vintage');

-- 1) Distinct genres
SELECT DISTINCT genre
FROM Books;

-- 2) Distinct publishers
SELECT DISTINCT publisher
FROM Books;

-- 3) Fantasy books
SELECT *
FROM Books
WHERE genre = 'Fantasy';

-- 4) Books with rating above 4.7
SELECT *
FROM Books
WHERE rating > 4.7;

-- 5) Books priced between 500 and 800
SELECT *
FROM Books
WHERE price BETWEEN 500 AND 800;

-- 6) Books with stock less than 15
SELECT *
FROM Books
WHERE stock < 15;

-- 7) Book titles starting with "The"
SELECT *
FROM Books
WHERE title LIKE 'The%';

-- 8) Author name contains "James"
SELECT *
FROM Books
WHERE author LIKE '%James%';

-- 9) Book titles ending with "Money"
SELECT *
FROM Books
WHERE title LIKE '%Money';

-- 10) Publishers starting with "H"
SELECT *
FROM Books
WHERE publisher LIKE 'H%';

-- 11) Sort books by highest rating
SELECT *
FROM Books
ORDER BY rating DESC;

-- 12) Sort books by lowest price
SELECT *
FROM Books
ORDER BY price ASC;

-- 13) Top 5 highest rated books
SELECT *
FROM Books
ORDER BY rating DESC
LIMIT 5;

-- 14) Finance books costing above 500
SELECT *
FROM Books
WHERE genre = 'Finance'
AND price > 500;

-- 15) Fantasy or Mystery books
SELECT *
FROM Books
WHERE genre IN ('Fantasy', 'Mystery');

-- 16) Books with rating between 4.5 and 5
SELECT *
FROM Books
WHERE rating BETWEEN 4.5 AND 5.0;

-- 17) Books not published by Penguin
SELECT *
FROM Books
WHERE publisher != 'Penguin';

-- 18) Total number of books
SELECT COUNT(*) AS total_books
FROM Books;

-- 19) Average price of books
SELECT AVG(price) AS average_price
FROM Books;

-- 20) Most expensive book
SELECT *
FROM Books
ORDER BY price DESC
LIMIT 1;