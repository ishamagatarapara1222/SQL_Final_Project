# 🎓 Final Project – University Course Management System

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:1A365D,50:2563EB,100:93C5FD&height=220&section=header&text=FINAL%20PROJECT&fontSize=55&fontColor=FFFFFF&fontAlignY=38&desc=University%20Course%20Management%20System&descAlignY=58&descSize=18&animation=fadeIn" width="100%" />
</p>

<p align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&pause=1000&color=2563EB&center=true&vCenter=true&width=650&lines=Welcome+to+My+SQL+Final+Project!;Managing+University+Course+Data;Learning+SQL+Through+Real+Projects;Built+with+MySQL+%F0%9F%92%99" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Project-Final%20Project-1A365D?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/Language-SQL-blue?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge"/>
</p>

---

## 📌 About the Project

The **University Course Management System** is a SQL-based database project designed to manage university-related information in an organized way.

This project includes different tables for departments, students, courses, instructors, and enrollments.

The main purpose of this project is to understand how relational databases work and practice SQL operations such as CRUD, JOINs, subqueries, aggregate functions, and filtering.

## 🎯 Project Objectives

- Create and manage a university database.
- Store student and instructor information.
- Manage departments and courses.
- Maintain student enrollment records.
- Retrieve useful information using SQL queries.
- Practice relationships between multiple tables.
- Understand real-world database management.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database Management |
| SQL | Query Language |
| MySQL Workbench | Writing and Executing Queries |
| GitHub | Project Storage and Version Control |

## 🗂️ Database Structure

This project contains **5 main tables**:

| Table Name | Description |
|---|---|
| Departments | Stores department details |
| Students | Stores student information |
| Courses | Stores available courses |
| Instructors | Stores instructor details |
| Enrollments | Stores student course enrollment records |

### 🔗 Table Relationships

- Departments → Courses
- Departments → Instructors
- Students → Enrollments
- Courses → Enrollments

Foreign keys are used to maintain relationships between related tables.

## 💻 SQL Operations & Queries

### 1. Database Creation
- Create database.
- Select database.
- Create five relational tables.

### 2. CRUD Operations
- **Create:** Insert new records.
- **Read:** Retrieve existing records.
- **Update:** Modify existing records.
- **Delete:** Remove records.

### 3. Filtering & Sorting
- WHERE clause
- YEAR() function
- LIMIT clause

### 4. Aggregate Functions
- COUNT()
- AVG()
- MAX()

### 5. JOIN Operations
- INNER JOIN
- LEFT JOIN

### 6. Subqueries
- Find students enrolled in multiple courses.
- Find students enrolled in courses with specific conditions.

### 7. GROUP BY & HAVING
- Count students enrolled in each course.
- Filter courses based on enrollment count.

## 📊 Important Queries Covered

| Query No. | Query Description |
|---|---|
| 1 | CRUD Operations on All Tables |
| 2 | Students Enrolled After 2022 |
| 3 | Mathematics Department Courses |
| 4 | Courses Having More Than 5 Students |
| 5 | Students Enrolled in Both SQL and Data Structures |
| 6 | Students Enrolled in Either SQL or Data Structures |
| 7 | Average Credits of All Courses |
| 8 | Maximum Instructor Salary |
| 9 | Students Enrolled in Each Department |
| 10 | INNER JOIN |
| 11 | LEFT JOIN |
| 12 | Subquery Using GROUP BY and HAVING |

## 📁 Project Files

```text
Final-Project/
│
├── Final_Project.sql
│
└── README.md
```

## 🚀 How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Open the `Final_Project.sql` file.
4. Execute the SQL script.
5. Select the `univesity_db` database.
6. Run individual queries to see the results.

## 📚 Learning Outcomes

Through this project, I practiced:

- Database creation and management.
- Creating tables with primary and foreign keys.
- Inserting, updating, and deleting records.
- Retrieving data using SELECT statements.
- Working with multiple tables using JOINs.
- Using aggregate functions.
- Writing nested queries and subqueries.
- Understanding relational database concepts.

## 👩‍💻 Project Information

**Project Name:** Final Project

**Project Title:** University Course Management System

**Database:** MySQL

**Project Type:** SQL Database Project

**Status:** Completed

---

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:93C5FD,50:2563EB,100:1A365D&height=120&section=footer&animation=fadeIn" width="100%"/>
</p>

<p align="center">
  <b>✨ Learning Today, Building Tomorrow! ✨</b>
</p>

<p align="center">
  Made with 💙 and SQL
</p>
