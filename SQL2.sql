CREATE DATABASE iiits;
USE iiits;
SHOW DATABASES;

CREATE TABLE students5(
  rollno int PRIMARY KEY,
  name VARCHAR(50),
  age int NOT NULL,
  phno int
);

INSERT INTO students5
(rollno,name,age,phno)
VALUES
(1201,"varun",20,98743),
(1202,"charan",21,97321),
(1203,"vishal",19,94632),
(1204,"ritheesh",18,92343),
(1205,"yuvan",20,94534);

CREATE TABLE city(
id int PRIMARY KEY,
city VARCHAR(50),
age INT,
CONSTRAINT age_check CHECK (age>=18	AND city="delhi")
);

CREATE TABLE newtab(
age INT CHECK(age>=18)
);

SELECT * FROM students5;
SELECT name FROM students5;

SELECT * FROM students5 WHERE age>20;
SELECT * FROM students5 WHERE name="varun";
SELECT * FROM students5 WHERE age>19 AND age<21;
SELECT * FROM students5 WHERE age=18 OR rollno=1203;
SELECT * FROM students5 WHERE age BETWEEN 18 AND 20;
SELECT * FROM students5 WHERE name IN ("charan","varun");
SELECT * FROM students5 WHERE name NOT IN ("charan","varun");

SELECT * FROM students5 LIMIT 3;

SELECT * FROM students5
ORDER BY age ASC;

SELECT * FROM students5
ORDER BY age DESC;

SELECT max(age),min(age),count(age),avg(age),sum(age)
FROM students5;

SELECT name,count(name)
FROM students5
GROUP BY name;

SELECT age,count(name)
FROM students5
GROUP BY age
HAVING age>19;
SELECT * FROM students5;

UPDATE students5
SET name="tarun"
WHERE name="yuvan";
SELECT * FROM students5;

DELETE FROM students5
WHERE rollno=1205;
SELECT * FROM students5;

ALTER TABLE students5
ADD  COLUMN marks int;
SELECT * FROM students5;

ALTER TABLE students5
ADD  COLUMN marks2 int;
SELECT * FROM students5;

ALTER TABLE students5
DROP COLUMN marks2;
SELECT * FROM students5;

-- comment
/* comment
comment */

ALTER TABLE students5
RENAME TO students3;
SELECT * FROM students3;

ALTER TABLE students3
CHANGE COLUMN marks marks1 int;

ALTER TABLE students3
MODIFY marks1 varchar(2);

SELECT * FROM newtab;
TRUNCATE TABLE newtab; -- deletes table data

SELECT name,rollno
FROM students3
WHERE rollno%2=0;

SELECT name,rollno
FROM students3
WHERE rollno IN (SELECT rollno
                FROM students3
                WHERE rollno%2=0);
                
SELECT name,age
FROM students3  
WHERE age> (SELECT AVG(age)
			FROM students3);
            
SELECT name,rollno
FROM students3
WHERE rollno IN (SELECT rollno 
				 FROM students3
			     WHERE rollno%2!=0);
                 
SELECT * FROM students3;

SELECT * 
FROM students3
WHERE name="charan";

-- from FROM statement
SELECT MAX(age)
FROM (SELECT * FROM students3 WHERE name="charan") AS temp; -- AS it seens to compalsoury to run

-- from SELECT statement
SELECT name,(SELECT MAX(age) FROM students3)
FROM students3;  -- it is not much useful but to tell it is also usefull
-- it may show so sort of answers

