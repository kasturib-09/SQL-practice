CREATE DATABASE bookstore;
USE bookstore; 

CREATE TABLE books(
book_id INT PRIMARY KEY,
title VARCHAR(50),
author VARCHAR(50),
price DECIMAL(10,2),
publication_date DATE,
category VARCHAR(50),
in_stock int
);

INSERT INTO books VALUES
(1, 'The MySQL Guide', 'John Smith', 29.99, '2023-01-15', 'Technology', 50),
(2, 'Data Science Basics', 'Sarah Johnson', 34.99, '2023-03-20', 'Technology', 30),
(3, 'Mystery at Midnight', 'Michael Brown', 19.99, '2023-02-10', 'Mystery', 100),
(4, 'Cooking Essentials', 'Lisa Anderson', 24.99, '2023-04-05', 'Cooking', 75);

INSERT INTO books VALUES
(5, 'Cook Book', null, 24.99, '2023-04-05', 'Cooking', 75);

INSERT INTO books VALUES
(6, 'Mini Cook Book', 'Gohn Smith', 24.99, '2023-04-05', 'Cooking', 75);

SELECT * FROM books;

select * from books WHERE category='Technology';
SELECT title, price FROM books WHERE price < 30.00; 
SELECT title, publication_date FROM books WHERE publication_date >= '2023-03-01';

-- logical operator
select * from books WHERE category='Technology' and price<30;
select * from books WHERE category='Technology' or price<30;
SELECT * FROM books WHERE  (category='Technology' or category='Mystery') and price<30;

select * from books WHERE NOT category = 'Technology' ;


-- FINDING NULL VALUES
SELECT * FROM books WHERE author IS NULL;
SELECT * FROM books WHERE NOT author IS NULL;

-- PATTERN MATCHING
SELECT * FROM books WHERE title LIKE '%Sql%';
SELECT * FROM books WHERE title LIKE '%the%';
SELECT * FROM books WHERE title LIKE BINARY '%Sql%';

SELECT * FROM books WHERE price BETWEEN 20 AND 30;

SELECT * FROM books WHERE category in ('Technology', 'Mystery', 'Science');

SELECT * FROM books WHERE price BETWEEN 20 AND 40 AND publication_date >= '2023-01-01';

SELECT * FROM books WHERE price > (SELECT avg(price) FROM books);

SELECT * FROM books WHERE category in (select category from books where in_stock >20);







