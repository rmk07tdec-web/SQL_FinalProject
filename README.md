Project Overview:-
The Student Management System is a database management project developed using SQL. It is designed to store, manage, and retrieve student-related information, including student details, courses, instructors, departments, and enrollments.This project demonstrates the use of SQL queries to perform different database operations and retrieve meaningful information from multiple related tables.

SQL Queries and Their Explanations:-

1. CRUD Operations
Demonstrates Create, Read, Update, and Delete operations to insert new student records, retrieve department information, update department names, and delete records.

2. Students Enrolled After 2022
Retrieves all students whose enrollment date is after December 2022 and displays their records in enrollment-date order.

3. Courses Offered by Mathematics Department
Displays course IDs, course names, and credits offered by the Mathematics department using INNER JOIN, with a maximum limit of five records.

4. Number of Students Per Course
Counts the number of students enrolled in each course and displays only those courses having more than five students using GROUP BY and HAVING.

5. Students Enrolled in Both Courses
Finds students who are enrolled in both Introduction to SQL and Data Structures using JOIN, GROUP BY, and HAVING.

6. Students Enrolled in Either Course
Retrieves students enrolled in either Introduction to SQL or Data Structures using the IN operator and DISTINCT keyword.

7. Average Credits of All Courses
Calculates the average credit value of all available courses using the AVG() aggregate function.

8. Maximum Instructor Salary
Finds the highest instructor salary in the Computer Science department using the MAX() function and JOIN.

9. Students Enrolled in Each Department
Calculates the total number of students enrolled in courses belonging to each department using LEFT JOIN and COUNT().

10. INNER JOIN – Students and Courses
Displays student IDs, student names, and their corresponding course names by combining Students, Enrollments, and Courses tables.

11. LEFT JOIN – All Students and Courses
Displays all students along with their course information, including students who are not enrolled in any course.

12. Subquery – Students in Courses with More Than 10 Enrollments
Finds students enrolled in courses having more than ten students by using a nested SELECT query.

13. Year of Student Enrollment
Extracts the enrollment year of every student using the YEAR() function.

14. Instructor Full Name
Combines the first name and last name of instructors into a single full-name column using the CONCAT() function.

15. Running Total of Course Enrollments
Calculates a running count of student enrollments in chronological order using the COUNT() window function.

16. Senior and Junior Student Classification
Classifies students as Senior or Junior based on whether their enrollment date is more than four years old using CASE and DATE_SUB().

