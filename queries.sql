-- Create table
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

-- Insert data
INSERT INTO Students VALUES (1, 'Ram', 85);
INSERT INTO Students VALUES (2, 'Sita', 90);
INSERT INTO Students VALUES (3, 'John', 75);

-- Select all
SELECT * FROM Students;

-- Filter
SELECT * FROM Students WHERE marks > 80;

-- Aggregate
SELECT AVG(marks) FROM Students;

-- Order
SELECT * FROM Students ORDER BY marks DESC;
