
CREATE TABLE employees1 (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
);

INSERT INTO employees1 (id, name, department, salary, city) VALUES
(1, 'Alice', 'HR', 60000, 'New York'),
(2, 'Bob', 'IT', 75000, 'Los Angeles'),
(3, 'Charlie', 'Finance', 55000, 'Chicago'),
(4, 'David', 'IT', 80000, 'New York'),
(5, 'Eve', 'HR', 65000, 'Los Angeles');


select * from employees1;

select name from employees1;

select * from employees1 where name regexp '^A';

select * from employees1 where name regexp 'e$';

select * from employees1 where name regexp '[ebc]';
[ebc] — e OR b OR c

select * from employees1 where name regexp '[^ev]';

[^ev] means e and v thavira vera character irukkanum.


select * from employees1 where name regexp '[A-Z]';

select * from employees1 where name regexp '[a-z]';

select * from employees1 where name regexp '\\bc';

select * from employees1 where name regexp 'd\\b';

select * from employees1 where name regexp 'ev|ar|av';

select * from employees1 where name regexp '[:alpha:]';

select * from employees1 where name regexp '^[AC]';

'^[AC]' — Name starts with A or C

select * from employees1 where city regexp '[A-Z]';

select * from employees1 where regexp_like (department,'[a-z]','c');


CREATE TABLE Pattern_Practice (
    id INT PRIMARY KEY,
    value VARCHAR(20)
);


INSERT INTO Pattern_Practice VALUES
(1, 'b'),
(2, 'ba'),
(3, 'baa'),
(4, 'baaa'),
(5, 'c'),
(6, 'ca'),
(7, 'caa'),
(8, 'bc'),
(9, 'abc'),
(10, 'ab');


select * from Pattern_Practice;

SELECT * FROM employees1 WHERE name REGEXP 'a*';

SELECT * FROM employees1 WHERE name REGEXP 'a+';

select * from employees1 where name regexp 'a ?';

| Symbol | Meaning |

 `*`  0, 1, 2, 3... times 
 `+`  1, 2, 3... times 
 `?`  0 or 1 time 


CREATE TABLE Regexp_Practice (
    id INT PRIMARY KEY,
    value VARCHAR(30)
);

INSERT INTO Regexp_Practice VALUES
(1, 'ARUN'),
(2, 'arun'),
(3, 'Arun'),
(4, '12345'),
(5, 'A1b2'),
(6, 'xyz'),
(7, 'PowerBI2026'),
(8, 'SQL123'),
(9, 'hello'),
(10, 'DATA2025');

select * from Regexp_practice;


SELECT *
FROM Regexp_Practice
WHERE REGEXP_LIKE(value, '[A-Z]','c');

SELECT *
FROM Regexp_Practice
WHERE REGEXP_LIKE(value, '[a-z]', 'c');

SELECT *
FROM Regexp_Practice
WHERE REGEXP_LIKE(value, '[0-9]');


select * from Regexp_Practice where value regexp '[:alpha:]';



CREATE TABLE Contact_Details (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);

INSERT INTO Contact_Details VALUES
(1, 'Arun', '9876543210', 'arun@gmail.com'),
(2, 'Ravi', '8123456789', 'ravi@yahoo.in'),
(3, 'Bala', '5123456789', 'bala@gmail.com'),
(4, 'Kumar', '987654321', 'kumar@gmail.com'),
(5, 'Priya', '6789012345', 'priya123@gmail.com'),
(6, 'John', '9876543210', 'john@company.co');



select * from contact_Details;

SELECT *
FROM Contact_Details
WHERE phone REGEXP '^[6-9][0-9]{9}$';


SELECT *
FROM Contact_Details
WHERE email REGEXP '^[A-Za-z0-9]+@[A-Za-z]+[.][A-Za-z]{2,3}$';


CREATE DATABASE regex_practice;
USE regex_practice;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50)
);

drop table employees;

INSERT INTO employees (emp_id, emp_name, email, phone, city)
VALUES
(1, 'Arun', 'arun@gmail.com', '9876543210', 'Coimbatore'),
(2, 'Priya', 'priya@yahoo.com', '9123456780', 'Chennai'),
(3, 'Karthik', 'karthik@gmail.com', '8765432109', 'Bangalore'),
(4, 'Anu', 'anu@gmail.com', '9988776655', 'Madurai'),
(5, 'Rahul', 'rahul@yahoo.com', '9345678901', 'Chennai'),
(6, 'Meena', 'meena@gmail.com', '8877665544', 'Coimbatore'),
(7, 'Vijay', 'vijay@outlook.com', '9654321098', 'Salem'),
(8, 'Divya', 'divya@gmail.com', '8899001122', 'Chennai'),
(9, 'Ajay', 'ajay@yahoo.com', '9012345678', 'Bangalore'),
(10, 'Sneha', 'sneha@outlook.com', '9789456123', 'Salem'),
(11, 'Ravi', 'ravi@gmail.com', '9988123456', 'Coimbatore'),
(12, 'Deepa', 'deepa@yahoo.com', '8877123456', 'Madurai');


select * from employees;

Basic REGEXP questions
1. * — Find employees whose names start with A followed by zero or more r characters.
2. + — Find employees whose names contain one or more consecutive a characters.
3. ? — Find employees whose names contain ar or a.
4. ^ — Find employees whose names start with A.
5. $ — Find employees whose names end with a.
6. [abc] — Find employees whose names contain a, b, or c.
7. [^abc] — Find employees whose names contain at least one character other than a, b, or c.
8. [A-Z] — Find employees whose names contain an uppercase letter. Use case-sensitive matching.
9. [a-z] — Find employees whose names contain a lowercase letter. Use case-sensitive matching.
10. [0-9] — Find employees whose phone numbers contain a digit from 5 to 9.
11. \\b — Find the city name Chennai as a complete word.
12. [:alpha:] — Find employees whose names contain only alphabetic characters.
13. [:digit:] — Find employees whose phone numbers contain only digits.
14. | — Find employees who live in Chennai, Salem, or Madurai.
15. Combined REGEXP — Find employees whose names start with A and whose emails end with gmail.com.

SELECT *
FROM employees
WHERE emp_name REGEXP '^Ar*';


SELECT *
FROM employees
WHERE emp_name REGEXP 'a+';

SELECT *
FROM employees
WHERE emp_name REGEXP 'ar?';



select * from employees where emp_name regexp "^A";

select * from employees where emp_name regexp "a$";

select * from employees where emp_name regexp "[abc]";

SELECT *
FROM employees
WHERE emp_name REGEXP '[^abc]';


SELECT *
FROM employees
WHERE REGEXP_LIKE(emp_name, '[A-Z]', 'c');

SELECT *
FROM employees
WHERE REGEXP_LIKE(emp_name, '[a-z]', 'c');

select * from employees where REGEXP_LIKE(phone,'[5-9]');


SELECT *
FROM employees
WHERE city REGEXP '\\bChennai\\b';

SELECT *
FROM employees
WHERE emp_name REGEXP '^[[:alpha:]]+$';

SELECT *
FROM employees
WHERE phone REGEXP '^[[:digit:]]+$';


SELECT *
FROM employees
WHERE city REGEXP 'Chennai|Salem|Madurai';

SELECT *
FROM employees
WHERE emp_name REGEXP '^A'
AND email REGEXP 'gmail\\.com$';

1. Name A-la start aaganum. Adhukku aduthu r kandippa irukkanum.
2. Name a-la start aaganum. Adhukku aduthu r irundhaalum sari, illa naalum sari.
3. Name-la ee exactly consecutive-ah varra employees-a find pannunga.
4. Name A illa R-la start aaganum.
5. Name a illa i-la mudiyanum.
6. Phone number-oda first digit 9-ah irukkanum; last digit 0-ah irukkanum.
7. Email-la gmail.com exact-ah end-la irukkanum. Dot-a wildcard-ah treat panna koodadhu.
8. Name-la uppercase letter first-la mattum irukkanum; remaining letters ellam lowercase-ah irukkanum.
9. Phone number-la exactly 10 digits mattum irukkanum. Letters, spaces, symbols irukka koodadhu.
10. Name A-la start aaganum, email yahoo.com-la mudiyanum. Rendu conditions-um match aaganum.

select * from employees where emp_name regexp "^Ar";

SELECT *
FROM employees
WHERE emp_name REGEXP '^Ar?';



select * from employees where emp_name regexp "^r";


select * from employees where emp_name regexp "i$";

SELECT *
FROM employees
WHERE REGEXP_LIKE(phone, '^9.*0$');


select * from employees where email regexp 'gmail.com$';

SELECT phone
FROM employees
WHERE phone REGEXP '^[0-9]{10}$';


select * from employees where emp_name regexp "^A" and email regexp 'yahoo.com$';









CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

drop table customers;

INSERT INTO customers (id, name) VALUES
(1, 'Amit'),
(2, 'Aamit'),
(3, 'Amittt'),
(4, 'amit'),
(5, 'Anu'),
(6, 'Bala'),
(7, 'Ravi'),
(8, 'Amit Kumar'),
(9, 'Kumar Amit'),
(10, 'Amit123'),
(11, 'Raja_7');

select * from customers;


SELECT * FROM customers
WHERE name REGEXP '^Ami?t*$';


SELECT * FROM customers
WHERE name REGEXP '^Ami[t]+$';

SELECT * FROM customers
WHERE name REGEXP '^A[a]?mit$';


SELECT * FROM customers
WHERE name REGEXP '^A';


SELECT * FROM customers
WHERE name REGEXP 'mit$';


SELECT * FROM customers
WHERE name REGEXP '^[AB]';

SELECT * FROM customers
WHERE name REGEXP '^[^AB]';


SELECT * FROM customers
WHERE REGEXP_LIKE(name, '^[A-Z]', 'c');


SELECT * FROM customers
WHERE REGEXP_LIKE(name, '^[a-z]', 'c');



SELECT * FROM customers
WHERE name REGEXP '[0-9]';



SELECT * FROM customers
WHERE REGEXP_LIKE(name, '\\bAmit', 'c');


SELECT * FROM customers
WHERE REGEXP_LIKE(name, 'Amit\\b', 'c');


SELECT * FROM customers
WHERE name REGEXP 'Amit|Ravi|Bala';



CREATE TABLE hospitals (
    hospital_id INT PRIMARY KEY,
    hospital_name VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(20),
    emergency_phone VARCHAR(20)
);

INSERT INTO hospitals
(hospital_id, hospital_name, city, phone, emergency_phone)
VALUES
(1, 'Apex Hospital', 'Coimbatore', '9000010001', '8000010001'),
(2, 'Apollo Care', 'Chennai', '9000020002', '8000020002'),
(3, 'City Hospital', 'Bangalore', '9000030003', '8000030003'),
(4, 'Life Care', 'Hyderabad', '9000040004', '8000040004'),
(5, 'Metro Hospital', 'Chennai', '+919000050005', '8000050005'),
(6, 'Sun Hospital', 'Coimbatore', '90000-60006', '8000060006'),
(7, 'Amit Care', 'Madurai', '9000070007', '8000070007'),
(8, 'Care Plus', 'Salem', '9000080008', '8000080008'),
(9, 'City Clinic', 'Chennai', '9000090009', '8000090009'),
(10, 'Nova Hospital', 'Coimbatore', '9000100010', '8000100010'),
(11, 'apollo care', 'Madurai', '9000110011', '8000110011'),
(12, 'Aarogya Hospital', 'Salem', '9000120012', '8000120012'),
(13, 'Medi Life', 'Bangalore', '9000130013', '8000130013'),
(14, 'Ravi Hospital', 'Chennai', '9000140014', '8000140014'),
(15, 'City_Health', 'Hyderabad', '9000150015', '8000150015'),
(16, 'Wellness Care', 'Coimbatore', '9000160016', '8000160016'),
(17, 'Ami Hospital', 'Madurai', '9000170017', '8000170017'),
(18, 'Amittt Hospital', 'Salem', '9000180018', '8000180018'),
(19, 'Health 24', 'Chennai', '9000190019', '8000190019'),
(20, 'Prime Hospital', 'Coimbatore', '9000200020', '8000200020');



select* from hospitals;

SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '^Amit*([[:space:]]|$)', 'c');

SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '^Amit+([[:space:]]|$)', 'c');

SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '^Aa?mit([[:space:]]|$)', 'c');


select * from hospitals
where hospital_name regexp '^A';

select * from hospitals
where hospital_name regexp 'Hospital$';


select * from hospitals
where hospital_name regexp '^[ACM]';

select * from hospitals
where hospital_name regexp '^[^Ac]';

SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '^[A-Z]', 'c');

SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '^[a-z]', 'c');


select * from hospitals
where hospital_name regexp '[0-9]';


SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '\\bCity', 'c');

SELECT * FROM hospitals
WHERE REGEXP_LIKE(hospital_name, '\\bCare\\b', 'c');



SELECT * FROM hospitals
WHERE hospital_name REGEXP 'City|Metro|Nova';


SELECT * FROM hospitals
WHERE phone REGEXP '^[0-9]{10}$';


select * from hospitals
where phone regexp '^[+]91';


select * from hospitals
where phone regexp '-';

SELECT * FROM hospitals
WHERE phone REGEXP '^90000.*7$';


SELECT * FROM hospitals
WHERE REGEXP_LIKE(city, '^C.*i$', 'c');


SELECT * FROM hospitals
WHERE hospital_name REGEXP '_';


SELECT * FROM hospitals
WHERE hospital_name REGEXP '^[[:alpha:] ]+$';




