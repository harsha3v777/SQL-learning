CREATE DATABASE joinkey;
USE joinkey;

CREATE TABLE student4(
student_id int PRIMARY KEY,
name varchar(50)
);

INSERT INTO student4
(student_id,name)
VALUES
(101,"adam"),
(102,"bob"),
(103,"casey");

CREATE TABLE course4(
student_id int PRIMARY KEY,
course varchar(50)
);

INSERT INTO course4
(student_id,course)
VALUES
(102,"english"),
(105,"math"),
(103,"science"),
(107,"computer science");

-- inner join
SELECT student4.student_id,name,course
FROM student4
INNER JOIN course4
ON student4.student_id=course4.student_id;

-- left join
SELECT s.student_id, s.name, c.course	
FROM student4 as s
LEFT JOIN course4 as c
ON s.student_id=c.student_id;

-- right join
SELECT course4.student_id, student4.name, course4.course	
FROM student4
RIGHT JOIN course4
ON student4.student_id=course4.student_id;


-- full join

SELECT * 
FROM student4 as s
LEFT JOIN course4 as c
ON s.student_id=c.student_id
UNION
SELECT * 
FROM student4 as s
RIGHT JOIN course4 as c
ON s.student_id=c.student_id;


-- full outer join
/*
SELECT *
FROM student4 as s
FULL OUTER JOIN course4 as c
ON s.student_id=c.student_id;  
mysql doesnot support full outer join
*/

-- left exclusive join
SELECT *
FROM student4 as s
LEFT JOIN course4 as c
ON s.student_id=c.student_id
WHERE c.student_id IS NULL;

CREATE VIEW view1 AS
SELECT name,student_id FROM student4;

SELECT * FROM view1;

SELECT * FROM view1
WHERE student_id>101;

/* 
SELF JOIN
It is a regular join but the table is joined with itself.
Syntax
SELECT column(s)
FROM table as a
JOIN table as b
ON a.col_name = b.col_name;
 
 example:
 SELECT a.name AS manager_id,b.name
 FROM employee AS a
 JOIN employee AS b
 ON a.id=b.manager_id;
 
 UNION:
 It is used to combine the result-set of two or more SELECT statements.
Gives UNIQUE records.

To use it :
every SELECT should have same no. of columns
columns must have similar data types
columns in every SELECT should be in same order

Syntax
SELECT column(s) FROM tableA
UNION
SELECT column(s) FROM tableB
*/
