Create database LearningPurposeSQL;
use LearningPurposeSQL;

-- CRUD OPERATIONS

CREATE TABLE employee(            -- create table 
	id int primary Key auto_increment,
    first_name varchar(50) not Null,
    last_name varchar(50) not null,
    middle_name varchar(20),
    age int not null,
    current_status varchar(30) not null DEFAULT 'employee');
    
    insert into employee(first_name,last_name,middle_name,age,current_status) 
    values('Mohd','saqib','Ansari',21,'student');       -- add/insert values
    
    select * from employee;                 -- select all rows
    
--     
-- UPDATE employee            -- update employee 
-- SET middle_name = 'NULL'
-- WHERE middle_name = 'Ansari';

UPDATE employee
SET middle_name = NULL                 -- if u r in safe mode u r update using like this
WHERE middle_name = 'Ansari'
LIMIT 1;

-- UPDATE employee          -- if u r in safe mode u r update using id 
-- SET middle_name = NULL
-- WHERE id = 1; 

delete from employee               -- if u r in safe mode u r also delete using id 
where id = 1;

SET SQL_SAFE_UPDATES = 0;

-- DELETE FROM employee                   -- delete only which row which middlename = ansari where condition
-- WHERE middle_name = 'Ansari';

SET SQL_SAFE_UPDATES = 1;  -- enable it again after delete

delete from employee;  -- delete all rows

show databases;
show tables;


-- here i add a new database!

CREATE DATABASE shirt_db;          -- create db
use shirt_db;                      -- use this db

create table shirts(                        -- create a table 
	id int primary key auto_increment,      -- primary key is Not null always! 
    article varchar(20),                    -- these are table columns and its data types
    color varchar(25),
    shirt_size varchar(5),
    last_worn int
    );
    
    insert into shirts(article,color,shirt_size,last_worn)  -- insert some values in table
    VALUES 
	('t-shirt', 'white', 'S', 10),
	('t-shirt', 'green', 'S', 200),
	('polo shirt', 'black', 'M', 10),
	('tank top', 'blue', 'S', 50),
	('t-shirt', 'pink', 'S', 0),
	('polo shirt', 'red', 'M', 5),
	('tank top', 'white', 'S', 200),
	('tank top', 'blue', 'M', 15);
    
    -- 1. Get all the details
    Select * from shirts;
    
    -- 2. add a new shirt
    insert into shirts(article,color,shirt_size,last_worn)
    values('polo-shirt', 'purple', 'M', 50);
    
    -- 3 color and article only shows
    select color,article from shirts;
    
    -- 4. select all medium shirts
    select * from shirts 
    where shirt_size = 'M';
    
    -- 5. update all polo shirt size to L
    -- SET SQL_SAFE_UPDATES = 0; 
    update shirts
    set shirt_size = 'L'
    where article = 'polo shirt';
    -- SET SQL_SAFE_UPDATES = 1;
    
    -- 6.
    update shirts
    set last_worn = 0
    where last_worn = 15;
	
    -- 7.
    update shirts
    set color = 'off white',shirt_size='XS'
    where color = 'white';
    
    -- 8 delete all old shirts last worn 200 days
    delete from shirts
    where last_worn >= 200;
    
    -- 9. delete all shirts
    delete shirts from shirts; 
    -- truncate table shirts;
    
    -- 10 drop entire table
	drop table shirts;
    
    -- 3. new database 
    
    create database book_shop;
    use book_shop;
    
    CREATE TABLE books 
	(
		book_id INT NOT NULL AUTO_INCREMENT,
		title VARCHAR(100),
		author_fname VARCHAR(100),
		author_lname VARCHAR(100),
		released_year INT,
		stock_quantity INT,
		pages INT,
		PRIMARY KEY(book_id)
	);

INSERT INTO books (title, author_fname, author_lname, released_year, stock_quantity, pages)
VALUES
('The Namesake', 'Jhumpa', 'Lahiri', 2003, 32, 291),
('Norse Mythology', 'Neil', 'Gaiman',2016, 43, 304),
('American Gods', 'Neil', 'Gaiman', 2001, 12, 465),
('Interpreter of Maladies', 'Jhumpa', 'Lahiri', 1996, 97, 198),
('A Hologram for the King: A Novel', 'Dave', 'Eggers', 2012, 154, 352),
('The Circle', 'Dave', 'Eggers', 2013, 26, 504),
('The Amazing Adventures of Kavalier & Clay', 'Michael', 'Chabon', 2000, 68, 634),
('Just Kids', 'Patti', 'Smith', 2010, 55, 304),
('A Heartbreaking Work of Staggering Genius', 'Dave', 'Eggers', 2001, 104, 437),
('Coraline', 'Neil', 'Gaiman', 2003, 100, 208),
('What We Talk About When We Talk About Love: Stories', 'Raymond', 'Carver', 1981, 23, 176),
("Where I'm Calling From: Selected Stories", 'Raymond', 'Carver', 1989, 12, 526),
('White Noise', 'Don', 'DeLillo', 1985, 49, 320),
('Cannery Row', 'John', 'Steinbeck', 1945, 95, 181),
('Oblivion: Stories', 'David', 'Foster Wallace', 2004, 172, 329),
('Consider the Lobster', 'David', 'Foster Wallace', 2005, 92, 343);

	show databases;
    select * from books;
    
    -- 1 use of concat
Select concat(author_fname, ' ' ,author_lname) as full_name from books;

	-- 2 use of concat with separator   ---- concat_ws
select concat_ws('-',title,author_fname,author_lname) as full_details from books;

	-- 3. use of Substring    
SELECT SUBSTRING(title, 1, 10) AS 'short title' FROM books;
					-- substr == substring  -- no diffrence 
SELECT SUBSTR(title, 1, 10) AS 'short title' FROM books;

	-- 4. concat+substr
select concat( substr(title,1,10) ,'...') as short_title from books;

	-- 5. replace    
SELECT REPLACE(title, ' ', '-') FROM books;

	-- 6. reverse
SELECT REVERSE(author_fname) FROM books;

select concat(author_fname,reverse(author_fname)) from books;

	-- 7 char_length
SELECT CHAR_LENGTH(title) as length, title FROM books;
 
SELECT author_lname, CHAR_LENGTH(author_lname) AS 'length' FROM books;
 
SELECT CONCAT(author_lname, ' is ', CHAR_LENGTH(author_lname), ' characters long') FROM books;

	-- 8 Upper and Lower
select upper(title) from books;
select concat('my favorite book is ',upper(title)) from books;
select concat('MY FAVORITE BOOK IS ',lower(title)) from books;


-- exercise -- 

SELECT REVERSE(UPPER('Why does my cat look at me with such hatred?'));
 
SELECT REPLACE(title, ' ', '->') AS title FROM books;
 
SELECT author_lname AS forwards, REVERSE(author_lname) AS backwards FROM books;
    
SELECT UPPER(CONCAT(author_fname, ' ', author_lname)) AS 'full name in caps' FROM books;
 
SELECT CONCAT(title, ' was released in ', released_year) AS blurb FROM books;
 
SELECT title, CHAR_LENGTH(title) AS character_count FROM books;
 
SELECT 
    CONCAT(SUBSTR(title, 1, 10), '...') AS short_title,
    CONCAT(author_lname, ',', author_fname) AS author,
    CONCAT(stock_quantity, ' in stock') AS quantity
FROM books;


	-- here new part start  section-8
    INSERT INTO books
    (title, author_fname, author_lname, released_year, stock_quantity, pages)
    VALUES ('10% Happier', 'Dan', 'Harris', 2014, 29, 256), 
           ('fake_book', 'Freida', 'Harris', 2001, 287, 428),
           ('Lincoln In The Bardo', 'George', 'Saunders', 2017, 1000, 367);

SELECT author_lname FROM books;
 
	-- use distinct
SELECT DISTINCT author_lname FROM books;
 
SELECT author_fname, author_lname FROM books;
 
SELECT DISTINCT CONCAT(author_fname,' ', author_lname) FROM books;
 
SELECT DISTINCT author_fname, author_lname FROM books;

SELECT DISTINCT author_fname, author_lname,released_year FROM books;

	-- use oerder_by
SELECT book_id, author_fname, author_lname, pages
FROM books ORDER BY 2 desc;            -- here we use 2 because of we sort by author_fname 
 
SELECT book_id, author_fname, author_lname, pages
FROM books ORDER BY author_lname, author_fname;
    
    -- use LIMIT
select title,released_year from books
order by released_year Desc limit 5;             -- 5 we use because we want only 5 rows

select title,released_year from books
order by released_year Desc limit 0,5;           -- 0 is starting number where we start -- 5 is limit which rows!

select title,released_year from books
order by released_year Desc limit 1,5;

SELECT title, released_year FROM books 
ORDER BY released_year DESC LIMIT 10,1;

SELECT title FROM books LIMIT 5, 123219476457;   

SELECT * FROM books LIMIT 95,18446744073709551615;    -- empty becuase start at 95 and end a huge large number but in my data 20 rows only 

select * from books; 


    -- use LIKE
SELECT title, author_fname, author_lname, pages 
FROM books                                         -- % → matches zero or more characters
WHERE author_fname LIKE '%da%';                    -- %da%' means: any string that contains "da" anywhere.
 
SELECT title, author_fname, author_lname, pages    -- Looks for titles that contain a colon (:) anywhere.
FROM books                                           -- %:% means: anything before and after :
WHERE title LIKE '%:%';
 
SELECT * FROM books                                 -- _ (underscore) → matches exactly one character.
WHERE author_fname LIKE '____';                     -- '____' means: exactly 4 characters long.
 
SELECT * FROM books                                 -- First _ → any 1 character  ,, -- Last _ → any 1 character
WHERE author_fname LIKE '_a_';                      --  Then a → must be the second character 

SELECT * FROM books                                  -- % → any number of characters (0 or more)
WHERE author_fname LIKE '%a';                        -- a → must be the last character

SELECT * FROM books                                  -- % → any number of characters (0 or more)
WHERE author_fname LIKE 'a%';                        -- a → must be the first character

-- To select books with '%' in their title:
SELECT * FROM books
WHERE title LIKE '%\%%';
 
-- To select books with an underscore '_' in title:
SELECT * FROM books
WHERE title LIKE '%\_%';


	-- exercise -2
    
SELECT title FROM books WHERE title LIKE '%stories%';
 
SELECT title, pages FROM books ORDER BY pages DESC LIMIT 1;
 
SELECT 
    CONCAT(title, ' - ', released_year) AS summary 
FROM books ORDER BY released_year DESC LIMIT 3;
 
SELECT title, author_lname FROM books WHERE author_lname LIKE '% %';
 
SELECT title, released_year, stock_quantity 
FROM books ORDER BY stock_quantity LIMIT 3;
 
SELECT title, author_lname 
FROM books ORDER BY author_lname, title;
 
SELECT title, author_lname 
FROM books ORDER BY 2,1;
 
SELECT
    CONCAT(
        'MY FAVORITE AUTHOR IS ',
        UPPER(author_fname),
        ' ',
        UPPER(author_lname),
        '!'
    ) AS yell
FROM books ORDER BY author_lname;


	-- Aggregate function
    
    -- count 
select count(*) from books;
select count(author_fname) from books;
select count(distinct author_fname)as auth_name from books;
SELECT COUNT(*) FROM books WHERE title LIKE '%the%';

     -- group by
SELECT author_lname, COUNT(*) 
FROM books
GROUP BY author_lname;
 
SELECT author_lname, COUNT(*) AS books_written
FROM books
GROUP BY author_lname
ORDER BY books_written DESC;

	-- MIN MAX
    
select MIN(author_fname) as name from books;
select MAX(author_lname) as name from books;

select MIN(author_fname) as min_name , MAX(author_fname) as max_name from books;
select MAX(author_lname) as max_name , MIN(author_lname) from books;
select max(pages) from books;

-- select max(pages),title  from books;

	-- subqueries

SELECT title, pages 
FROM books
WHERE pages = (SELECT MAX(pages) FROM books);

-- SELECT title, pages
-- FROM books
-- ORDER BY pages DESC
-- LIMIT 1;	

SELECT MIN(released_year) FROM books;
 
SELECT title, released_year FROM books 
WHERE released_year = (SELECT MIN(released_year) FROM books);

	-- group by with count
SELECT author_fname, author_lname, COUNT(*) 
FROM books 
GROUP BY author_lname, author_fname;

 SELECT CONCAT(author_fname, ' ', author_lname) AS author,  COUNT(*)
FROM books
GROUP BY author;
 
	-- min max with group by
    
select author_fname , MAX(released_year),MAX(released_year) from books
group by author_fname;
 
select author_lname,count(*) as book_written,
	MIN(released_year) as earlist_realese,
    MAX(released_year) as latest_realese,
    MAX(pages) as longest_pages
    from books
    group by author_lname;
    
 
SELECT 
	author_lname, 
        author_fname,
	COUNT(*) as books_written, 
	MAX(released_year) AS latest_release,
	MIN(released_year)  AS earliest_release
FROM books GROUP BY author_lname, author_fname;

	-- sum
    
    SELECT SUM(pages) FROM books;
 
SELECT author_lname, COUNT(*), SUM(pages)
FROM books
GROUP BY author_lname;

	-- avg
SELECT AVG(pages) FROM books;
 
SELECT AVG(released_year) FROM books;
 
SELECT 
    released_year, 
    AVG(stock_quantity), 
    COUNT(*) FROM books
GROUP BY released_year;

		-- exercise -- 4

select sum(stock_quantity) from books;

select released_year, count(*) from books
group by released_year;

select count(stock_quantity)
from books;

SELECT AVG(released_year) 
FROM books GROUP BY author_lname, author_fname;

-- Find the full name of the  author who wrote the longest book
 SELECT CONCAT(author_fname, ' ', author_lname) AS full_name, MAX(pages) AS max_pages
FROM books
GROUP BY author_fname, author_lname;

 SELECT CONCAT(author_fname, ' ', author_lname) AS full_name, pages
FROM books 
where pages = (select max(pages) as max_pages);

SELECT CONCAT(author_fname, ' ', author_lname) AS author, pages FROM books
ORDER BY pages DESC LIMIT 1;
    
  SELECT 
    released_year AS year,
    COUNT(*) AS '# books',
    AVG(pages) AS 'avg pages'
FROM
    books
GROUP BY released_year
ORDER BY released_year;





		-- --- ---- ----  -   - --- - - - ---  -- -- - ----  - ---- - - - - -- -- - 
                      -- char vs varchar;
                      -- char length is fixed eg. use in pincode 
                      -- varchar length is dynamicaly see notes!  if we store abc the lenght of in varchar char+1 = always that mean 4 is the length of abc in varchar 
					
                    
                    -- INT ,TINYINT ,BIGINT , SMALLINT, MEDIUMINT
		-- byte     -- 4      1         8         2         3


					-- Decimal -  Declaration: DECIMAL(M, D) -- M = maximum total digits. --D = number of digits after the decimal point. --Behavior: Always returns the exact value you insert (no rounding errors).
                    -- float   - 4 byte   --  Precision: ~ 7 decimal digits (after that, rounding occurs).
                    -- double  - 8 byte   -- Precision: ~ 15–16 decimal digits -- Much more accurate than FLOAT, but still not exact. 

					-- date and time 
                select current_time();
				select current_date();
				select now();

use book_shop;

CREATE TABLE people (
	name VARCHAR(100),
    birthdate DATE,
    birthtime TIME,
    birthdt DATETIME
);
 
INSERT INTO people (name, birthdate, birthtime, birthdt)
VALUES ('Elton', '2000-12-25', '11:00:00', '2000-12-25 11:00:00');
 
INSERT INTO people (name, birthdate, birthtime, birthdt)
VALUES ('Lulu', '1985-04-11', '9:45:10', '1985-04-11 9:45:10');
 
INSERT INTO people (name, birthdate, birthtime, birthdt)
VALUES ('Juan', '2020-08-15', '23:59:00', '2020-08-15 23:59:00');

INSERT INTO people (name, birthdate, birthtime, birthdt)
VALUES ('Hazel', CURDATE(), CURTIME(), NOW());

select * from people;

SELECT 
    birthdate,
    DAY(birthdate),
    DAYOFWEEK(birthdate),
    DAYOFYEAR(birthdate)
FROM people;
 
SELECT 
    birthdate,
    MONTHNAME(birthdate),
    YEAR(birthdate)
FROM people;


SELECT 
    birthtime,
    HOUR(birthtime),
    MINUTE(birthtime)
FROM people;
 
SELECT 
    birthdt,
    MONTH(birthdt),
    DAY(birthdt),
    HOUR(birthdt),
    MINUTE(birthdt)
FROM people;

select birthdate ,date_format(birthdate,'%a %b %D') as formate from people;

SELECT birthdt, DATE_FORMAT(birthdt, '%H:%i') as date_formate FROM people;

-- SELECT birthtime, DATE_FORMAT(birthdt, '%H:%i') as date_formate FROM people;

SELECT birthdt, DATE_FORMAT(birthdt, 'BORN ON: %r') as born FROM people;

select birthdate ,YEAR (birthdate + INTERVAL 21 Year ) as will_be from people;

-- select birthdate,datediff(curdate() ,birthdate) as diff from people;

-- select birthdate,datediff(curdate() ,birthdt) as diff from people;

-- select birthdate,datediff(curdate() ,birthtime) as diff from people;

select date_add(current_date(), Interval 1 year );
select date_sub(current_date(), Interval 1 year );

select timediff(current_time() , '7:00:00');

select  now() - interval 18 year;

CREATE TABLE captions (
  text VARCHAR(150),
  created_at TIMESTAMP default CURRENT_TIMESTAMP
);
 
CREATE TABLE captions2 (
  text VARCHAR(150),
  created_at TIMESTAMP default CURRENT_TIMESTAMP,
  updated_at TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
select * from captions2;

		-- exerise -5 
        
-- 1. what is good use case of char
-- ans--> when we know the size/length of words like pincode,zipcode ETC! efficient fast as compare varchar

-- 2.
create table inventory(
item_name varchar(30),
price float,
quantity int
)

-- 3. what is the difference between datetime and timestamp
-- ans --> In datetime we set date and time manually eg use case like DOB
-- 1000 to 9,999 in datetime  
--         in Timestamp time and date set automatically eg when we are comment in any social media post or we are create a new account when we timestamp
-- 1970 to 2038 in timestamp

-- 4. print out the current time 
SELECT CURRENT_TIME();

-- 5. print out the current date (but not time )
SELECT CURRENT_DATE();

-- 6. print out the current day of the week(the number & tha name)
SELECT DAYNAME(NOW()) AS current_day;
SELECT DAYOFWEEK(NOW()) as current_day;

-- 7. print out current date and time formate is mm/dd/yyyy
select date_format(now(),'%m/%d/%y') as date_formater;

-- 8. print out current day and time using this formate --- january 2nd at 3:15 || aprail 1st at 10:18

SELECT DATE_FORMAT(NOW(), '%M %D at %k:%i');

-

-- 9. create a tweet table that stores a- the tweet content b- a username c-time it was created
CREATE TABLE tweet(
content varchar(100),
username varchar(20) not null,
created_at timestamp default current_timestamp
);


-- comparison and logical operators

	-- 1. -->  != not equal
SELECT * FROM books
WHERE released_year != 2017;

-- 2. -->  not like
SELECT * FROM books
WHERE title NOT LIKE '%e%';

-- 3. ---> greater then >

select 400 > 200;     -- return 1 true
select 200 > 400;         -- return 0 false

SELECT * FROM books
WHERE released_year > 2005;
 
SELECT * FROM books
WHERE pages > 500;

-- 4. less then and equal to <=
SELECT * FROM books
WHERE pages < 200;
 
SELECT * FROM books
WHERE released_year < 2000;
 
SELECT * FROM books
WHERE released_year <= 1985;

-- 5. AND (when both are condition we are expect true when  result is true otherwise false)
 select 4 < 5 AND 5 =5;    -- true when both are true 
 select 4 < 5 AND 5 = 4;   -- false if anyone is false 
 
SELECT title, author_lname, released_year FROM books
WHERE released_year > 2010
AND author_lname = 'Eggers';
 
SELECT title, author_lname, released_year FROM books
WHERE released_year > 2010
AND author_lname = 'Eggers'
AND title LIKE '%novel%';

-- 6. OR (any one is true is true )
select 4 < 5 OR  5=5;        -- true because one is true
select 4 < 5 OR  5 = 4;       -- same here 
select 5 < 4 OR 5 = 4;      -- false becuase both are false
SELECT title, pages FROM books 
WHERE CHAR_LENGTH(title) > 30
AND pages > 500;
 
SELECT title, author_lname FROM books
WHERE author_lname='Eggers' AND
released_year > 2010;
 
SELECT title, author_lname, released_year FROM books
WHERE author_lname='Eggers' OR
released_year > 2010;
 
 
SELECT title, pages FROM books
WHERE pages < 200 
OR title LIKE '%stories%';

-- 7. BETWEEN     -- NOT BETWEEN
SELECT title, released_year FROM books
WHERE released_year <= 2015
AND released_year >= 2004;
 
SELECT title, released_year FROM books
WHERE released_year BETWEEN 2004 AND 2014;

	-- comparing dates 
SELECT * FROM people WHERE birthtime 
BETWEEN CAST('12:00:00' AS TIME) 
AND CAST('16:00:00' AS TIME);
 
SELECT * FROM people WHERE HOUR(birthtime)
BETWEEN 12 AND 16;

	-- IN operator
select title,author_lname from books
where author_lname IN ('carver','Lahiri','smith');                   -- IN('A set/list')

select title,author_lname from books   -- give same resulllt but quary is big so that why we use IN 
where author_lname =  'carver'
OR author_lname = 'Lahiri'
OR author_lname = 'smith';

-- we also use NOT IN 

		-- modulo operator (%)    -- modulo always give reminder!
select title , released_year from books
where released_year >= 2000
AND released_year % 2 = 1;
-- AND releaased_year % 2 != 0;
	
SELECT VERSION();   -- 8.36

		-- CASE (LIKE IF ELSE ) WHEN THEN!
        -- syntax  -- CASE 
                   -- WHEN ....(condition)   THEN .....
                   -- ELSE
                   -- END
SELECT title, released_year,
CASE
	WHEN released_year >= 2000 THEN 'modern lit'
    ELSE '20th century lit' 
END AS genre
FROM books;
 
 
SELECT 
    title,
    stock_quantity,
    CASE
        WHEN stock_quantity BETWEEN 0 AND 40 THEN '*'
        WHEN stock_quantity BETWEEN 41 AND 70 THEN '**'
        WHEN stock_quantity BETWEEN 71 AND 100 THEN '***'
        WHEN stock_quantity BETWEEN 101 AND 140 THEN '****'
        ELSE '*****'
    END AS stock
FROM
    books;
 
 
SELECT 
    title,
    stock_quantity,
    CASE
        WHEN stock_quantity <= 40 THEN '*'
        WHEN stock_quantity <= 70 THEN '**'
        WHEN stock_quantity <= 100 THEN '***'
        WHEN stock_quantity <= 140 THEN '****'
        ELSE '*****'
    END AS stock
FROM
    books;

SELECT 
    title,
    stock_quantity,
    CASE
        WHEN stock_quantity < 50 THEN '*'
        WHEN stock_quantity < 100 THEN '**'
        WHEN stock_quantity < 150 THEN '***'
        WHEN stock_quantity < 200 THEN '****'
        WHEN stock_quantity < 250 THEN '*****'
    END AS stock
FROM
    books;
	
	-- NULL
select * from books 
where author_lname = NULL 
OR author_fname = NULL;

			-- Exercise -- 

select * from books;
-- 1.
select title from books
where released_year < 1980;

-- 2.
select title from books
where author_lname IN ('Eggers','Chabon');

-- 3.
select title from books
where author_lname='lahiri'
AND
released_year>= 2000;

-- 4.
select * from books
where pages between 100 AND 200;

-- 5.
select * from books
where author_lname LIKE 'C%'
OR author_lname LIKE 'S%';

-- 6.
select title,
CASE 
	WHEN title = 'stories' THEN 'Short Stories'
    WHEN title = 'Just Kids' OR title = 'A Heartbreakinng Work' THEN 'Memoir'
    ELSE 'Novel'
END AS new_title
from books;

SELECT title, author_lname,
CASE
    WHEN title LIKE '%stories%' THEN 'Short Stories'
    WHEN title = 'Just Kids' THEN 'Memoir' 
    WHEN title = 'A Heartbreaking Work of Staggering Genius' THEN 'Memior'
    ELSE 'Novel'
END AS type
FROM books;

-- bonus question--
SELECT author_fname, author_lname,
	CASE
        WHEN COUNT(*) = 1 THEN '1 book'
        ELSE CONCAT(COUNT(*), ' books')
	END AS count
FROM books
WHERE author_lname IS NOT NULL
GROUP BY author_fname, author_lname;

-- here start constraint & alter tabled

		-- 1. unique
CREATE TABLE contacts (
	name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE
);

INSERT INTO contacts (name, phone)
VALUES ('billybob', '8781213455');
 
-- This insert would result in an error:
INSERT INTO contacts (name, phone)
VALUES ('billybob', '8781213455');

		-- 2. CHECK
CREATE TABLE users (
	username VARCHAR(20) NOT NULL,
    age INT CHECK (age > 0)
);
 
CREATE TABLE palindromes (
  word VARCHAR(100) CHECK(REVERSE(word) = word)
);

		-- 3. named
 CREATE TABLE users2 (
    username VARCHAR(20) NOT NULL,
    age INT,
    CONSTRAINT age_not_negative CHECK (age >= 0)
);
 
CREATE TABLE palindromes2 (
  word VARCHAR(100),
  CONSTRAINT word_is_palindrome CHECK(REVERSE(word) = word)
);

	-- 4. Multiple column constraint
    CREATE TABLE companies (
    name VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    CONSTRAINT name_address UNIQUE (name , address)
);
 
CREATE TABLE houses (
  purchase_price INT NOT NULL,
  sale_price INT NOT NULL,
  CONSTRAINT sprice_gt_pprice CHECK(sale_price >= purchase_price)
);

		-- 5. alter table        
ALTER TABLE companies 
ADD COLUMN phone VARCHAR(15);
 
ALTER TABLE companies
ADD COLUMN employee_count INT NOT NULL DEFAULT 1;

insert into companies(name,address,phone,employee_count)
values('saqib','20 ',9045701111,1);

select * from companies;

		-- droping column!
alter table companies 
drop column employee_count;

		-- rename table
RENAME table companies to suppliers;
select * from suppliers;
alter table suppliers rename to companies;
select * from companies;

		-- rename column
alter table companies
rename COLUMN name TO username;
select * from companies;

		-- modify column 
alter table companies
modify username varchar(100);
desc companies;

		-- change name of column
alter table companies
change username name varchar(30);

		-- constraints
ALTER TABLE houses 
ADD CONSTRAINT positive_pprice CHECK (purchase_price >= 0);
select * from houses;
ALTER TABLE houses DROP CONSTRAINT positive_pprice;
desc houses;


-- Extra
-- select 123 as s;       -- check
-- select 1+4;


-- String Functions
 
select concat('h','e','l','l','o');

select concat_ws(' ! ','hye','bye','lol');

select substring('Hello world',1,4);                -- hello world is string & -- 1 is starting point & -- 4 is length

select substring('Hello world',7);                  -- start with 7 and end is till string is not finished

select substring('Hello world',-2);                 -- it is start at the end of string ! here -2 is length

select substring('Hello world',-2,4);              -- start with -2 and length is 4 but after ld no other chracter are present so output is dl only!

select replace('cheez coffe milk bread', ' ', ' and ');          -- sapces replce with and 

select replace('i am mohd ansari', 'mohd','saqib') as replace_function ;  --  change mohd to saqib

SELECT REVERSE('Hello World');                  -- rever word

SELECT CHAR_LENGTH('Hello World');

SELECT UPPER('Hello World');
 
SELECT LOWER('Hello World');

select INSERT('Hello saqib Here',6,0 ,' am i ') as checking;       -- 6 se start hua hai ,
-- if we chnge 0 to another number overrite ho jayega jitne number 0 ki jgh likhoge utna!

SELECT LEFT('omghahalol!', 3);
 
SELECT RIGHT('omghahalol!', 4);
 
SELECT REPEAT('ha', 4);

SELECT TRIM('  pickle  ');

SELECT TRIM(LEADING '.' from '.......pickle.......');

SELECT TRIM(TRAILING '.' from '.......pickle.......');

SELECT TRIM(BOTH'.' from '.......pickle.......');

select current_time();
select current_date();
select now();

