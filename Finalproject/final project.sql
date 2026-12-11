CREATE DATABASE FinalProject;

USE FinalProject;


--- 1. Students table ---

CREATE TABLE  Students (
    Students_id INT PRIMARY KEY,
    Firstname VARCHAR(50),
    Lastname VARCHAR(50),
    Email VARCHAR(100),
    Birthdate DATE,
    Enrollmentdate DATE
);

INSERT INTO Students
(Students_id, Firstname, Lastname, Email, Birthdate, Enrollmentdate)
VALUES
(101, 'John', 'Doe', 'johndoe@email.com', '2000-01-15', '2022-08-01'),
(201, 'Jane', 'Smith', 'janesmith@email.com', '1999-05-25', '2021-08-01'),
(301, 'Jon', 'Dark', 'jondark@email.com', '1985-01-26', '2026-04-09'),
(401, 'Shown', 'Light', 'shownlight@email.com', '1990-09-09', '2022-02-24'),
(501, 'Penther', 'Chhota', 'pentherchhota@email.com', '1999-04-25', '2020-10-10'),
(601, 'Raju', 'Mayti', 'rajumayti@email.com', '1919-09-09', '2019-09-09'),
(701, 'Shiva', 'Smith', 'shivasmith@email.com', '1990-03-02', '2022-08-09'),
(801, 'Ninaja', 'Hathodi', 'ninajahathodi@email.com', '1999-05-25', '2021-08-01');

SELECT * FROM Students;






--- 2. Courses table ---

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Python Programming', 1, 4),
(104, 'Web Development', 2, 3),
(105, 'Database Management', 1, 4),
(106, 'Computer Networks', 3, 3),
(107, 'Java Programming', 2, 4),
(108, 'Machine Learning', 4, 5);

SELECT * FROM Courses;



--- 3. Instructors table ---

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(101, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(201, 'Bob', 'Lee', 'bob.lee@univ.com', 2),
(301, 'John', 'Smith', 'john.smith@univ.com', 1),
(401, 'Emma', 'Brown', 'emma.brown@univ.com', 2),
(501, 'David', 'Wilson', 'david.wilson@univ.com', 3),
(601, 'Sophia', 'Taylor', 'sophia.taylor@univ.com', 4),
(701, 'Michael', 'Davis', 'michael.davis@univ.com', 1),
(801, 'Olivia', 'Martin', 'olivia.martin@univ.com', 3);

select * from Instructors;



--- 4. Enrollments table ---

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);


INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(901, 101, 101, '2022-08-01'),
(902, 201, 102, '2021-08-01'),
(903, 301, 103, '2023-01-15'),
(904, 401, 104, '2023-02-10'),
(905, 501, 105, '2023-03-05'),
(906, 601, 106, '2023-04-12'),
(907, 701, 107, '2023-05-20'),
(908, 801, 108, '2023-06-18');

select * from Enrollments;



--- 5. Departments table  ---
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Information Technology'),
(4, 'Data Science'),
(5, 'Computer Engineering'),
(6, 'Mechanical Engineering'),
(7, 'Civil Engineering'),
(8, 'Electrical Engineering');

select * from Departments;




------------  Quarry ------------

-- 1.

 -- create
 insert into Students
 values(910,'Rahul','Patel','rahul@gmail.com','2002-05-15', '2023-08-01');
 
 -- READ
SELECT * FROM Departments;


-- UPDATE
UPDATE Departments
SET DepartmentName = 'AI Department'
WHERE DepartmentID = 1;

-- DELETE
DELETE FROM Departments
WHERE DepartmentID = 101;

 
-- 2. Students who enrolled after 2022
SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31'
ORDER BY EnrollmentDate;
 
-- 3. Courses offered by Mathematics (limit 5)
SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID
LIMIT 5;
 
-- 4. Number of students per course, only courses with more than 5
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;
 
-- 5. Students enrolled in BOTH Introduction to SQL and Data Structures
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;
 
-- 6. Students enrolled in EITHER of the two courses
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;
 
-- 7. Average credits of all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;
 
-- 8. Maximum instructor salary in Computer Science
SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';
 
-- 9. Number of students enrolled in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c     ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;
 
-- 10. INNER JOIN: students and their courses
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID = c.CourseID
ORDER BY s.StudentID;
 
-- 11. LEFT JOIN: all students and their courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c     ON e.CourseID = c.CourseID
ORDER BY s.StudentID;
 
-- 12. Subquery: students in courses that have more than 10 students
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
)
ORDER BY s.StudentID;
 
-- 13. Year of each student's enrollment
SELECT StudentID, FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;
 
-- 14. Instructor full name
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;
 
-- 15. Running total of course enrollments over time
SELECT EnrollmentID, StudentID, CourseID, EnrollmentDate,
       COUNT(*) OVER (ORDER BY EnrollmentDate, EnrollmentID) AS RunningTotal
FROM Enrollments;
 
-- 16. Label students Senior (enrolled more than 4 years ago) or Junior
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;
 
