create database lms_db;
drop database lms_db;
use lms_db;

create table Students(
student_id int primary key auto_increment,
first_name varchar(50),
last_name varchar(50),
email varchar(100),
registration_date date,
country varchar(50));


INSERT INTO Students(first_name,last_name,email,registration_date,country) VALUES
('Ramesh','Sharma','ramesh@gmail.com','2024-01-10','Nepal'),
('Sita','Karki','sita@gmail.com','2024-01-15','Nepal'),
('Amit','Singh','amit@gmail.com','2024-02-01','India'),
('Priya','Gupta','priya@gmail.com','2024-02-10','India'),
('John','Smith','john@gmail.com','2024-03-05','USA'),
('Emma','Brown','emma@gmail.com','2024-03-12','UK'),
('David','Wilson','david@gmail.com','2024-04-01','Canada'),
('Sophia','Taylor','sophia@gmail.com','2024-04-15','Australia'),
('Liam','Martin','liam@gmail.com','2024-05-01','France'),
('Olivia','Clark','olivia@gmail.com','2024-05-10','Germany');





create table Instructors(
instructor_id int primary key auto_increment,
instructor_name varchar(100),
  specialization varchar(100),
  joining_date date
  );


INSERT INTO Instructors(instructor_name,specialization,joining_date) VALUES
('Rajesh Adhikari','Java','2022-01-10'),
('Anita Sharma','Python','2022-02-15'),
('Michael Johnson','Web Development','2022-03-20'),
('Sarah Lee','Data Science','2022-04-10'),
('David Miller','Cyber Security','2022-05-01'),
('Emily Davis','AI','2022-06-05'),
('Chris Brown','Database','2022-07-12'),
('Jessica Wilson','Cloud Computing','2022-08-18'),
('Daniel Moore','Networking','2022-09-01'),
('Sophia Anderson','Machine Learning','2022-10-10');


create table Courses(
course_id int primary key auto_increment,
course_name varchar(100),
category varchar(50),
course_fee decimal(10,2),
instructor_id int,
foreign key (instructor_id)
references Instructors(instructor_id));


INSERT INTO Courses(course_name,category,course_fee,instructor_id) VALUES
('Java Programming','Programming',5000,1),
('Python Basics','Programming',4500,2),
('Full Stack Web Dev','Web',7000,3),
('Data Science Fundamentals','Data Science',8000,4),
('Cyber Security Essentials','Security',6500,5),
('Artificial Intelligence','AI',9000,6),
('MySQL Database','Database',4000,7),
('AWS Cloud','Cloud',7500,8),
('Computer Networking','Networking',5500,9),
('Machine Learning','AI',8500,10);


create table Enrollments(
enrollment_id int primary key auto_increment,
enrollment_date date,
completion_status varchar(20),
student_id int,
course_id int,
foreign key (student_id)
references Students(student_id),
foreign key (course_id )
references Courses (course_id ));


INSERT INTO Enrollments(enrollment_date,completion_status,student_id,course_id) VALUES
('2024-06-01','Completed',1,1),
('2024-06-02','In Progress',2,2),
('2024-06-03','Completed',3,3),
('2024-06-04','In Progress',4,4),
('2024-06-05','Completed',5,5),
('2024-06-06','In Progress',6,6),
('2024-06-07','Completed',7,7),
('2024-06-08','In Progress',8,8),
('2024-06-09','Completed',9,9),
('2024-06-10','In Progress',10,10);


create table Assignments(
assignment_id int primary key auto_increment,
course_id int,
assignment_tittle varchar(100),
max_marks int,
due_date date,
foreign key (course_id )
references Courses (course_id ));


INSERT INTO Assignments(course_id,assignment_tittle,max_marks,due_date) VALUES
(1,'Java OOP Assignment',100,'2024-07-01'),
(2,'Python Basics Project',100,'2024-07-02'),
(3,'Website Design Task',100,'2024-07-03'),
(4,'Data Analysis Report',100,'2024-07-04'),
(5,'Security Audit Task',100,'2024-07-05'),
(6,'AI Model Assignment',100,'2024-07-06'),
(7,'SQL Query Assignment',100,'2024-07-07'),
(8,'AWS Deployment Task',100,'2024-07-08'),
(9,'Network Design Project',100,'2024-07-09'),
(10,'ML Prediction Model',100,'2024-07-10');


create table Assignment_Submissions(
submission_id int primary key auto_increment,
assignment_id int,
student_id int,
marksobtained int,
submission_date date,
foreign key (student_id)
references Students(student_id),
foreign key (assignment_id)
references Assignments(assignment_id));


INSERT INTO Assignment_Submissions(assignment_id,student_id,marksobtained,submission_date) VALUES
(1,1,85,'2024-06-25'),
(2,2,78,'2024-06-26'),
(3,3,90,'2024-06-27'),
(4,4,88,'2024-06-28'),
(5,5,92,'2024-06-29'),
(6,6,80,'2024-06-30'),
(7,7,87,'2024-07-01'),
(8,8,91,'2024-07-02'),
(9,9,76,'2024-07-03'),
(10,10,95,'2024-07-04');


create table Payments(
payment_id int primary key auto_increment,
student_id int,
amount_paid decimal(10,2),
payment_date date,
payment_method varchar(20),
foreign key (student_id)
references Students(student_id));


INSERT INTO Payments(student_id,amount_paid,payment_date,payment_method) VALUES
(1,5000,'2024-06-01','Card'),
(2,4500,'2024-06-02','Cash'),
(3,7000,'2024-06-03','Online'),
(4,8000,'2024-06-04','Card'),
(5,6500,'2024-06-05','Cash'),
(6,9000,'2024-06-06','Online'),
(7,4000,'2024-06-07','Card'),
(8,7500,'2024-06-08','Online'),
(9,5500,'2024-06-09','Cash'),
(10,8500,'2024-06-10','Card');

select * from  Payments;



-- -------------------------------1)-------------------------------- 
SELECT s.first_name, s.last_name
FROM Students s
JOIN Payments p
ON s.student_id = p.student_id
WHERE p.amount_paid > (
    SELECT AVG(amount_paid)
    FROM Payments
);

-- --------------------------2)----------------------------

select course_name from Courses where course_fee > (select avg (course_fee)from courses);



-- -------------------------------3)--------------------------------
SELECT instructor_name
FROM Instructors
WHERE instructor_id = (
    SELECT instructor_id
    FROM Courses
    WHERE course_fee = (
        SELECT MAX(course_fee)
        FROM Courses
    )
);


-- 4------------------

SELECT first_name, last_name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Enrollments
    WHERE course_id = (
        SELECT course_id
        FROM Courses
        WHERE course_fee = (
            SELECT MAX(course_fee)
            FROM Courses
        )
    )
);


-- 5------------
SELECT assignment_tittle, max_marks
FROM Assignments
WHERE max_marks > (
    SELECT AVG(max_marks)
    FROM Assignments
);

-- 6------
SELECT first_name, last_name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Assignment_Submissions
);

-- 7--------
SELECT first_name, last_name
FROM Students
WHERE student_id NOT IN (
    SELECT student_id
    FROM Assignment_Submissions
);

-- 8----------
SELECT course_name
FROM Courses
WHERE course_id IN (
    SELECT course_id
    FROM Enrollments
);


-- 9---------------
SELECT course_name
FROM Courses
WHERE course_id NOT IN (
    SELECT course_id
    FROM Enrollments
);


-- 10---------
SELECT instructor_name
FROM Instructors
WHERE instructor_id NOT IN (
    SELECT instructor_id
    FROM Courses
);


-- 11------
SELECT s.student_id, s.first_name, s.last_name
FROM Students s
WHERE (
    SELECT SUM(p.amount_paid)
    FROM Payments p
    WHERE p.student_id = s.student_id
) > (
    SELECT AVG(amount_paid)
    FROM Payments
);




