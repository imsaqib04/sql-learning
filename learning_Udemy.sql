create database shop;
use shop;
create database tvdb;
use tvdb;

create table customer(
	id int primary key auto_increment,
    first_name varchar(10),
    last_name varchar(10),
    email varchar(50)
);

create table orders(
	id int primary key auto_increment,
    order_date date,
    amount Decimal(8,2),
    customer_id int,
    foreign key (customer_id) references customer(id)
);

INSERT INTO customer (first_name, last_name, email) 
VALUES ('Boy', 'George', 'george@gmail.com'),
       ('George', 'Michael', 'gm@gmail.com'),
       ('David', 'Bowie', 'david@gmail.com'),
       ('Blue', 'Steele', 'blue@gmail.com'),
       ('Bette', 'Davis', 'bette@aol.com');
       
       
INSERT INTO orders (order_date, amount, customer_id)
VALUES ('2016-02-10', 99.99, 1),
       ('2017-11-11', 35.50, 1),
       ('2014-12-12', 800.67, 2),
       ('2015-01-03', 12.50, 2),
       ('1999-04-11', 450.25, 5);
       
select * from customer;
select * from orders;

SELECT id FROM customer WHERE last_name = 'George';
SELECT * FROM orders WHERE customer_id = 1;
		-- also write like this
select * from orders where customer_id = (select id  from customer where last_name = 'George'); 
-- To perform a (kind of useless) cross join:
SELECT * FROM customer, orders;

		-- inner join
select * from customer
JOIN orders ON orders.customer_id = customer.id;

SELECT first_name, last_name, order_date, amount FROM customer
JOIN orders ON orders.customer_id = customer.id;
 
-- The order doesn't matter here:
SELECT * FROM orders
JOIN customer ON customer.id = orders.customer_id;

		-- inner join with group by
        
select first_name,last_name, count(orders.id) as countProduct,sum(amount) as total from customer
JOIN orders ON orders.customer_id = customer.id
group by first_name,last_name
order by total;

-- left join

select first_name,last_name,amount from customer            -- customer is left
left join orders on orders.customer_id = customer.id;
 
SELECT order_date, amount, first_name, last_name FROM orders  -- behaves like inner join 
LEFT JOIN customer ON orders.customer_id = customer.id;

		 -- group by && IFNULL
select first_name,last_name, IFNULL(SUM(amount),0) from customer    -- if value mount null insert null---> 0
left join orders on orders.customer_id = customer.id
group by first_name , last_name;

		-- right join
SELECT 
    first_name, last_name, order_date, amount
FROM
    customer
        RIGHT JOIN
    orders ON customer.id = orders.customer_id;


-- on cascade

drop table orders;
drop table customer;
show tables;
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50)
);
 
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE,
    amount DECIMAL(8 , 2 ),
    customer_id INT,
    FOREIGN KEY (customer_id)
        REFERENCES customers (id)
        ON DELETE CASCADE
);

INSERT INTO customers (first_name, last_name, email) 
VALUES ('Boy', 'George', 'george@gmail.com'),
       ('George', 'Michael', 'gm@gmail.com'),
       ('David', 'Bowie', 'david@gmail.com'),
       ('Blue', 'Steele', 'blue@gmail.com'),
       ('Bette', 'Davis', 'bette@aol.com');
       
       
INSERT INTO orders (order_date, amount, customer_id)
VALUES ('2016-02-10', 99.99, 1),
       ('2017-11-11', 35.50, 1),
       ('2014-12-12', 800.67, 2),
       ('2015-01-03', 12.50, 2),
       ('1999-04-11', 450.25, 5);
       
select * from customers;
select * from orders;

 SET SQL_SAFE_UPDATES = 0;      -- safe mode remove change 0 to 1 again safe mode active 
delete from customers 
where first_name = 'George';

			-- exercise 
            
create table students(
id int primary key auto_increment,
first_name varchar(20)
);

create table papers(
title varchar(50),
grade char(2),
student_id int, 
foreign key(student_id)
references students(id)
On delete cascade
);

INSERT INTO students (first_name) VALUES 
('Caleb'), ('Samantha'), ('Raj'), ('Carlos'), ('Lisa');
 
INSERT INTO papers (student_id, title, grade ) VALUES
(1, 'My First Book Report', 60),
(1, 'My Second Book Report', 75),
(2, 'Russian Lit Through The Ages', 94),
(2, 'De Montaigne and The Art of The Essay', 98),
(4, 'Borges and Magical Realism', 89);

select * from students;
select * from papers;


select first_name ,title,grade from students
inner join papers ON papers.student_id = students.id
order by grade DESC;

select first_name ,title,grade from students
left join papers ON papers.student_id = students.id;


select first_name ,IFNULL(title,'MISSING'),IFNULL(grade,0) from students
left join papers ON papers.student_id = students.id;

select first_name, IFNULL(AVG(grade),0) as average from students
left join papers on papers.student_id = students.id
group by first_name
order by average DESC;


select first_name, IFNULL(AVG(grade),0) as average,
CASE 
	WHEN IFNULL(AVG(grade),0) > 50 THEN  'PASSING'
    ELSE 'FAILING'
END as passing_status
from students
left join papers on papers.student_id = students.id
group by first_name
order by average DESC;

		-- use tvdb 
        
CREATE TABLE reviewers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

 
CREATE TABLE series (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    released_year YEAR,
    genre VARCHAR(100)
);
 
CREATE TABLE reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    rating DECIMAL(2 , 1 ),
    series_id INT,
    reviewer_id INT,
    FOREIGN KEY (series_id)
        REFERENCES series (id),
    FOREIGN KEY (reviewer_id)
        REFERENCES reviewers (id)
);
 
INSERT INTO series (title, released_year, genre) VALUES
    ('Archer', 2009, 'Animation'),
    ('Arrested Development', 2003, 'Comedy'),
    ("Bob's Burgers", 2011, 'Animation'),
    ('Bojack Horseman', 2014, 'Animation'),
    ("Breaking Bad", 2008, 'Drama'),
    ('Curb Your Enthusiasm', 2000, 'Comedy'),
    ("Fargo", 2014, 'Drama'),
    ('Freaks and Geeks', 1999, 'Comedy'),
    ('General Hospital', 1963, 'Drama'),
    ('Halt and Catch Fire', 2014, 'Drama'),
    ('Malcolm In The Middle', 2000, 'Comedy'),
    ('Pushing Daisies', 2007, 'Comedy'),
    ('Seinfeld', 1989, 'Comedy'),
    ('Stranger Things', 2016, 'Drama');
 
 
INSERT INTO reviewers (first_name, last_name) VALUES
    ('Thomas', 'Stoneman'),
    ('Wyatt', 'Skaggs'),
    ('Kimbra', 'Masters'),
    ('Domingo', 'Cortes'),
    ('Colt', 'Steele'),
    ('Pinkie', 'Petit'),
    ('Marlon', 'Crafford');
    
 
INSERT INTO reviews(series_id, reviewer_id, rating) VALUES
    (1,1,8.0),(1,2,7.5),(1,3,8.5),(1,4,7.7),(1,5,8.9),
    (2,1,8.1),(2,4,6.0),(2,3,8.0),(2,6,8.4),(2,5,9.9),
    (3,1,7.0),(3,6,7.5),(3,4,8.0),(3,3,7.1),(3,5,8.0),
    (4,1,7.5),(4,3,7.8),(4,4,8.3),(4,2,7.6),(4,5,8.5),
    (5,1,9.5),(5,3,9.0),(5,4,9.1),(5,2,9.3),(5,5,9.9),
    (6,2,6.5),(6,3,7.8),(6,4,8.8),(6,2,8.4),(6,5,9.1),
    (7,2,9.1),(7,5,9.7),
    (8,4,8.5),(8,2,7.8),(8,6,8.8),(8,5,9.3),
    (9,2,5.5),(9,3,6.8),(9,4,5.8),(9,6,4.3),(9,5,4.5),
    (10,5,9.9),
    (13,3,8.0),(13,4,7.2),
    (14,2,8.5),(14,3,8.9),(14,4,8.9);
       
select * from reviewers;
select * from series;
select * from reviews;

SELECT title, rating FROM series 
JOIN reviews ON series.id = reviews.series_id;

SELECT 
    title, ROUND(AVG(rating), 2) AS avg_rating
FROM
    series
        JOIN
    reviews ON series.id = reviews.series_id
GROUP BY title
ORDER BY avg_rating;

select first_name,last_name,rating from reviewers
join reviews on reviews.reviewer_id = reviewers.id; 

select title from series
left join reviews on reviews.series_id = series.id
where rating is NULL; 

select title from reviews
right join series on reviews.series_id = series.id
where rating is NULL; 

select genre,avg(rating) as avg_rating  from series
join reviews on reviews.series_id = series.id 
group by genre ;


select first_name,last_name,count(rating) as count ,IFNULL(MAX(rating),0) as max,IFNULL(MIN(rating),0) as min,ROUND(IFNULL(AVG(rating),0),2) as avgrage,
CASE
	WHEN COUNT(rating) >= 10 THEN 'POWERHOUSE'
    WHEN COUNT(rating) > 0 THEN 'ACTIVE'       -- inactive exclude join
    ELSE 'INACTIVE'
END AS statuss
from reviewers
join reviews on reviews.reviewer_id = reviewers.id
group by first_name,last_name;

-- USING CASE           -- inactive include left join 
SELECT 
    first_name,
    last_name,
    COUNT(rating) AS count,
    IFNULL(MIN(rating), 0) AS min,
    IFNULL(MAX(rating), 0) AS max,
    ROUND(IFNULL(AVG(rating), 0), 2) AS average,
    CASE
        WHEN COUNT(rating) >= 10 THEN 'POWERUSER'
        WHEN COUNT(rating) > 0 THEN 'ACTIVE'
        ELSE 'INACTIVE'
    END AS status
FROM
    reviewers
        LEFT JOIN
    reviews ON reviewers.id = reviews.reviewer_id
GROUP BY first_name , last_name;

-- USING IF 
SELECT 
    first_name,
    last_name,
    COUNT(rating) AS count,
    IFNULL(MIN(rating), 0) AS min,
    IFNULL(MAX(rating), 0) AS max,
    ROUND(IFNULL(AVG(rating), 0), 2) AS average,
    IF(COUNT(rating) > 0,
        'ACTIVE',
        'INACTIVE') AS status
FROM
    reviewers
        LEFT JOIN
    reviews ON reviewers.id = reviews.reviewer_id
GROUP BY first_name , last_name;

select title,rating, CONCAT(first_name, ' ' ,last_name) as reviewer from series
join reviews on reviews.series_id = series.id
inner join reviewers on series.id = reviewers.id;

select * from reviewers;

		-- views

-- INSTEAD OF TYPING THIS QUERY ALL THE TIME...
SELECT 
    title, released_year, genre, rating, first_name, last_name
FROM
    reviews
        JOIN
    series ON series.id = reviews.series_id
        JOIN
    reviewers ON reviewers.id = reviews.reviewer_id;
 
-- WE CAN CREATE A VIEW:
CREATE VIEW full_reviews AS
SELECT title, released_year, genre, rating, first_name, last_name FROM reviews
JOIN series ON series.id = reviews.series_id
JOIN reviewers ON reviewers.id = reviews.reviewer_id;
 
-- NOW WE CAN TREAT THAT VIEW AS A VIRTUAL TABLE 
-- (AT LEAST WHEN IT COMES TO SELECTING)
SELECT * FROM full_reviews;

-- all the view are not changebale, except simple quary!
-- In MySQL (and SQL in general), not all views are updatable (changeable).
-- ✅ Updatable Views (can do INSERT, UPDATE, DELETE)
-- If the view is based on a single table without aggregates or grouping.
-- If it doesn’t use DISTINCT, GROUP BY, HAVING, UNION, LIMIT, JOIN, etc.
-- If the view includes all the NOT NULL columns (that don’t have default values).

		-- update/alter views
CREATE VIEW ordered_series AS
SELECT * FROM series ORDER BY released_year;
select * from ordered_series;
 
CREATE OR REPLACE VIEW ordered_series AS
SELECT * FROM series ORDER BY released_year DESC;
 
ALTER VIEW ordered_series AS
SELECT * FROM series ORDER BY released_year;
 
DROP VIEW ordered_series;

					-- use of having clause!
SELECT 
    title, 
    AVG(rating),
    COUNT(rating) AS review_count
FROM full_reviews 
GROUP BY title HAVING COUNT(rating) > 1;


			-- roll up   -- this works only with group by
SELECT 
    title, AVG(rating)
FROM
    full_reviews
GROUP BY title WITH ROLLUP;
 
 
SELECT 
    title, COUNT(rating)
FROM
    full_reviews
GROUP BY title WITH ROLLUP;
 
 
SELECT 
    first_name, released_year, genre, AVG(rating)
FROM
    full_reviews
GROUP BY released_year , genre , first_name WITH ROLLUP;            
            
            
-- 1. ROLLUP is an extension of GROUP BY that allows you to create subtotals and grand totals.
-- 2. It is used when you want hierarchical aggregations (totals at multiple levels).
-- 3. Syntax:
--      SELECT column1, column2, AGG_FUNCTION(column3)
--      FROM table_name
--      GROUP BY ROLLUP(column1, column2);

-- Example:
-- Suppose we have a sales table with (region, product, amount).
-- We want total sales per region and product, plus a subtotal per region, and a grand total.

SELECT region, product, SUM(amount) AS total_sales
FROM sales
GROUP BY ROLLUP(region, product);

-- Output will include:
-- - Sales per (region, product)
-- - Subtotal per region (product = NULL)
-- - Grand total (region = NULL, product = NULL)

-- Notes:
-- - ROLLUP must always be used with GROUP BY.
-- - It helps generate summary reports efficiently.
show DATABASES;

use windowfunctions;
        -- new 

















            
            