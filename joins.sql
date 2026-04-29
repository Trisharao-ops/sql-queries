-- Create tables
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Insert data
INSERT INTO Students VALUES (1, 'Ram', 101);
INSERT INTO Students VALUES (2, 'Sita', 102);
INSERT INTO Students VALUES (3, 'John', 101);

INSERT INTO Departments VALUES (101, 'CSE');
INSERT INTO Departments VALUES (102, 'ECE');
INSERT INTO Departments VALUES (103, 'EEE');

--------------------------------------------------

-- INNER JOIN
SELECT s.name, d.dept_name
FROM Students s
INNER JOIN Departments d
ON s.dept_id = d.dept_id;

--------------------------------------------------

-- LEFT JOIN
SELECT s.name, d.dept_name
FROM Students s
LEFT JOIN Departments d
ON s.dept_id = d.dept_id;

--------------------------------------------------

-- RIGHT JOIN
SELECT s.name, d.dept_name
FROM Students s
RIGHT JOIN Departments d
ON s.dept_id = d.dept_id;

--------------------------------------------------

-- GROUP BY + COUNT
SELECT dept_id, COUNT(*) AS total_students
FROM Students
GROUP BY dept_id;

--------------------------------------------------

-- HAVING
SELECT dept_id, COUNT(*) AS total_students
FROM Students
GROUP BY dept_id
HAVING COUNT(*) > 1;
