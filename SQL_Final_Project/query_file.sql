-- ==============================================
-- University Course Management System
-- Final SQL Project
-- Database: MYSQL 
-- ==============================================

create database if not exists univesity_db;
use univesity_db;

-- part 1 : tables 

-- 1. Department Table
create table Departments (
	DepartmentID int primary key,
    DepartmentName varchar(100) not null
);

-- 2. Student Table 
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

-- 3. Courses table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 4. Instructors table
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    DepartmentID INT,
    Salary INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- 5. Enrollments table
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);


-- Part 2 - Inserting sample data
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');


INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Rahul', 'Sharma', 'rahul.sharma@email.com', '2001-03-10', '2023-08-01'),
(4, 'Priya', 'Patel', 'priya.patel@email.com', '2002-07-21', '2024-08-01'),
(5, 'Amit', 'Shah', 'amit.shah@email.com', '1998-11-30', '2020-08-01'),
(6, 'Neha', 'Mehta', 'neha.mehta@email.com', '2003-02-14', '2025-08-01'),
(7, 'Karan', 'Verma', 'karan.verma@email.com', '2000-09-09', '2022-09-01'),
(8, 'Sara', 'Khan', 'sara.khan@email.com', '2004-04-04', '2026-01-10');


INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Calculus', 2, 3),
(104, 'Linear Algebra', 2, 4),
(105, 'Database Design', 1, 3);


INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 80000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 70000),
(3, 'Carol', 'Dsouza', 'carol.dsouza@univ.com', 1, 90000);


INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 2, 101, '2021-08-15'),
(4, 3, 101, '2023-08-01'),
(5, 4, 101, '2024-08-01'),
(6, 5, 101, '2020-08-01'),
(7, 6, 101, '2025-08-01'),
(8, 7, 101, '2022-09-01'),
(9, 3, 102, '2023-08-05'),
(10, 4, 103, '2024-08-05'),
(11, 5, 104, '2020-08-05');

-- Part 3 : Queries

-- query 1: CRUD operation on all tables

-- Create 
insert into Departments values (99, 'Physics');
insert into Courses values (999, 'Basic Physics', 99, 2);
insert into Instructors values (99, 'Test', 'Teacher', 'test.teacher@email.com', 99, 50000);
insert into Students values (99, 'Test', 'Student', 'test.student@email.com', '2003-01-01', '2026-06-01');
insert into Enrollments values (99, 99, 999, '2026-06-01');

-- Read 
select * from Departments;
select * from Courses;
select * from Instructors;
select * from Students;
select * from Enrollments;

-- update 
update Departments set DepartmentName = 'Applied Physics' where DepartmentID = 99;
update Courses set Credits = 3 where CourseID = 999;
update Instructors set Salary = 55000 where InstructorID = 99;
update Students set Email = 'new.email@email.com' where StudentID = 99;
update Enrollments set EnrollmentDate = '2026-06-15' where EnrollmentID = 99;

-- delete
delete from Enrollments where EnrollmentID = 99;
delete from Students where StudentID = 99;
delete from Instructors where InstructorID = 99;
delete from Courses where CourseID = 999;
delete from Departments where DepartmentID = 99;

-- query 2 : Sretrieve students who enrolled after 2022
select * from Students
where year(EnrollmentDate) > 2022;

-- query 3: retrive courses offered by the mathematics department with a limit of 5 courses
select c.CourseID, c.CourseName, c.Credits
from Courses c
join  Departments d on c.DepartmentID = d.DepartmentID
where d.DepartmentName = 'Mathematics'
limit 5;

-- query 4: Get the number of students enrolled in each course, filtering for courses with more than 5 students.
select c.CourseName, COUNT(e.StudentID) AS TotalStudents
from Courses c
join Enrollments e on c.CourseID = e.CourseID
group by c.CourseName
having COUNT(e.StudentID) > 5;

-- query 5: Find students who are enrolled in both Introduction to SQL and Data Structures.

select StudentID, FirstName, LastName
from Students
where StudentID in (
        select e.StudentID
        from Enrollments e
        join Courses c on e.CourseID = c.CourseID
        where c.CourseName = 'Introduction to SQL'
    )
  and StudentID in (
        select e.StudentID
        from Enrollments e
        join Courses c on e.CourseID = c.CourseID
        where c.CourseName = 'Data Structures'
    );
    
-- 6 : Find students who are either enrolled in Introduction to SQL or Data Structures.

select distinct s.StudentID, s.FirstName, s.LastName
from Students s
join Enrollments e on s.StudentID = e.StudentID
join Courses c on e.CourseID = c.CourseID
where c.CourseName = 'Introduction to SQL'
   or c.CourseName = 'Data Structures';
   
-- 7 : Calculate the average number of credits for all courses.

select avg(Credits) as AverageCredits
from Courses;

-- 8 : Find the maximum salary of instructors in the Computer Science department.
select max(i.salary) as MaxSalary
from Instructors i 
join Departments d on i.DepartmentID = i.DepartmentID
where d.DepartmentName = 'Computer Science';

-- 9 : Count the number of students enrolled in each department.

select d.DepartmentName, count(distinct e.StudentID) as TotalStudents
from Departments d
left join Courses c on d.DepartmentID = c.DepartmentID
left join Enrollments e on c.CourseID = e.CourseID
group by d.DepartmentName;

-- 10 : INNER JOIN
select s.FirstName, s.LastName, c.CourseName
from Students s
inner join Enrollments e on s.StudentID = e.StudentID
inner join Courses c on e.CourseID = c.CourseID;

-- 11: left join
select s.FirstName, s.LastName, c.CourseName
from Students s
left join Enrollments e on s.StudentID = e.StudentID
left join Courses c on e.CourseID = c.CourseID;

-- 12: Subquery

select distinct s.StudentID, s.FirstName, s.LastName
from Students s
join Enrollments e on s.StudentID = e.StudentID
where e.CourseID in (
    select CourseID
    from Enrollments
    group by CourseID
    having COUNT(StudentID) > 10
);



