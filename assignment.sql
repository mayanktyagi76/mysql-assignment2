-- Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    marks INT
);

-- Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students VALUES
(1, 'Amit', 20, 85),
(2, 'Priya', 22, 70),
(3, 'Rahul', 21, 55),
(4, 'Sneha', 23, 90);

INSERT INTO Courses VALUES
(101, 'Math', 1),
(102, 'Science', 2),
(103, 'History', 3),
(104, 'Math', 4);

-- AND: Students older than 20 AND marks above 80
SELECT * FROM Students
WHERE age > 20 AND marks > 80;

-- OR: Students younger than 21 OR marks below 60
SELECT * FROM Students
WHERE age < 21 OR marks < 60;

-- NOT: Students NOT enrolled in Math
SELECT s.name, c.course_name
FROM Students s
JOIN Courses c ON s.student_id = c.student_id
WHERE NOT c.course_name = 'Math';

-- SUM of all student marks
SELECT SUM(marks) AS Total_Marks FROM Students;

-- AVG of student marks
SELECT AVG(marks) AS Average_Marks FROM Students;

-- COUNT of students enrolled in Science
SELECT COUNT(*) AS Science_Students
FROM Courses
WHERE course_name = 'Science';

-- Order students by marks (descending)
SELECT * FROM Students
ORDER BY marks DESC;

-- Order courses by course_name (ascending)
SELECT * FROM Courses
ORDER BY course_name ASC;

INSERT INTO Students VALUES
(16, 'Neha', 20, 78),
(17, 'Arjun', 22, 82),
(18, 'Kavita', 21, 69),
(19, 'Deepak', 23, 91),
(20, 'Simran', 19, 58),
(21, 'Rakesh', 24, 73),
(22, 'Jyoti', 20, 87),
(23, 'Farhan', 22, 65),
(24, 'Sana', 21, 92),
(25, 'Gaurav', 23, 55),
(26, 'Isha', 19, 80),
(27, 'Nitin', 20, 76),
(28, 'Payal', 22, 89),
(29, 'Sahil', 21, 63),
(30, 'Ritu', 23, 94),
(31, 'Aditya', 24, 72),
(32, 'Monika', 20, 84),
(33, 'Tarun', 22, 59),
(34, 'Aisha', 21, 88),
(35, 'Kunal', 23, 67),
(36, 'Pallavi', 19, 90),
(37, 'Yash', 20, 53),
(38, 'Shruti', 22, 79),
(39, 'Vivek', 21, 61),
(40, 'Ankita', 23, 96),
(41, 'Rohan', 24, 74),
(42, 'Zoya', 20, 83),
(43, 'Kabir', 22, 57),
(44, 'Lavanya', 21, 85),
(45, 'Pranav', 23, 68);

INSERT INTO Courses VALUES
(116, 'Math', 16),
(117, 'Science', 17),
(118, 'English', 18),
(119, 'Computer', 19),
(120, 'History', 20),
(121, 'Math', 21),
(122, 'Science', 22),
(123, 'English', 23),
(124, 'Computer', 24),
(125, 'History', 25),
(126, 'Math', 26),
(127, 'Science', 27),
(128, 'English', 28),
(129, 'Computer', 29),
(130, 'History', 30),
(131, 'Math', 31),
(132, 'Science', 32),
(133, 'English', 33),
(134, 'Computer', 34),
(135, 'History', 35),
(136, 'Math', 36),
(137, 'Science', 37),
(138, 'English', 38),
(139, 'Computer', 39),
(140, 'History', 40),
(141, 'Math', 41),
(142, 'Science', 42),
(143, 'English', 43),
(144, 'Computer', 44),
(145, 'History', 45);

-- Students with marks greater than 60
SELECT * FROM Students
WHERE marks > 60;

/* BETWEEN */
SELECT * FROM Students
WHERE age BETWEEN 20 AND 22;


/* IN */
SELECT s.name, c.course_name
FROM Students s
JOIN Courses c ON s.student_id = c.student_id
WHERE c.course_name IN ('Math', 'Science');


/* NOT IN */
SELECT s.name, c.course_name
FROM Students s
JOIN Courses c ON s.student_id = c.student_id
WHERE c.course_name NOT IN ('Math', 'Science');


/* GROUP BY */
SELECT course_name, COUNT(*) AS total_students
FROM Courses
GROUP BY course_name;


/* HAVING */
SELECT course_name, COUNT(*) AS total_students
FROM Courses
GROUP BY course_name
HAVING COUNT(*) > 5;