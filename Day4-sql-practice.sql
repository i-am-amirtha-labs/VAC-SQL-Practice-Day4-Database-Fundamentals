-- Value Added Course: DAY 4 – Database Fundamentals
-- SQL Commands – Practice Questions

-- 1. Create a table named Faculty with Faculty_ID, Faculty_Name, Department and Salary. (CREATE)
CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10, 2)
);

-- 2. Insert a student record by giving values only for Student_ID and Student_Name. (INSERT)
INSERT INTO Student (Student_ID, Student_Name) 
VALUES (101, 'Arun');

-- 3. Display only the Student_Name and Department of all students. (SELECT)
SELECT Student_Name, Department 
FROM Student;

-- 4. Display the names of students whose age is greater than 20 and who belong to the IT department. (WHERE / AND)
SELECT Student_Name 
FROM Student 
WHERE Age > 20 AND Department = 'IT';

-- 5. Display the student records sorted by Student_Name in ascending order. (ORDER BY)
SELECT * 
FROM Student 
ORDER BY Student_Name ASC;

-- 6. Display the names of students that start with the letter "A". (LIKE)
SELECT Student_Name 
FROM Student 
WHERE Student_Name LIKE 'A%';

-- 7. Display the list of departments without repeating any department name. (DISTINCT)
SELECT DISTINCT Department 
FROM Student;

-- 8. Change the department of student 102 to "AIDS" and the age to 22. (UPDATE)
UPDATE Student 
SET Department = 'AIDS', Age = 22 
WHERE Student_ID = 102;

-- 9. Change the data type of the Age column in the Student table. (ALTER - MODIFY)
-- Note: MySQL / Oracle syntax (Use ALTER COLUMN for SQL Server / PostgreSQL)
ALTER TABLE Student 
MODIFY Age VARCHAR(5);

-- 10. Delete the Mobile_Number column from the Student table. (ALTER - DROP)
ALTER TABLE Student 
DROP COLUMN Mobile_Number;

-- 11. Delete the Faculty table completely from the database. (DROP)
DROP TABLE Faculty;

-- 12. Take back the SELECT permission on the Student table from user1. (REVOKE)
REVOKE SELECT ON Student FROM user1;

-- 13. Undo the last delete operation before it is saved. (ROLLBACK)
ROLLBACK;

-- 14. Count the total number of students in the Student table. (COUNT)
SELECT COUNT(*) AS Total_Students 
FROM Student;

-- 15. Find the average age of the students. (AVG)
SELECT AVG(Age) AS Average_Age 
FROM Student;
