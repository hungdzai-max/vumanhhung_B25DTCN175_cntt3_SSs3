CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(255) UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(255) NOT NULL,
    description TEXT,
    sessions INT,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enroll_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT,
    course_id INT,
    midterm_score FLOAT CHECK (midterm_score BETWEEN 0 AND 10),
    final_score FLOAT CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'Nguyen Van A', '2004-05-10', 'a@gmail.com'),
(2, 'Tran Thi B', '2003-08-12', 'b@gmail.com'),
(3, 'Le Van C', '2004-01-20', 'c@gmail.com'),
(4, 'Pham Thi D', '2003-11-11', 'd@gmail.com'),
(5, 'Hoang Van E', '2004-07-07', 'e@gmail.com');

INSERT INTO Teacher VALUES
(1, 'Teacher One', 't1@gmail.com'),
(2, 'Teacher Two', 't2@gmail.com'),
(3, 'Teacher Three', 't3@gmail.com'),
(4, 'Teacher Four', 't4@gmail.com'),
(5, 'Teacher Five', 't5@gmail.com');

INSERT INTO Course VALUES
(1, 'SQL Basic', 'Learn SQL', 10, 1),
(2, 'Java Basic', 'Learn Java', 12, 2),
(3, 'Web Dev', 'HTML CSS JS', 15, 3),
(4, 'Python', 'Python for beginner', 8, 4),
(5, 'Data Structure', 'DSA', 20, 5);

INSERT INTO Enrollment VALUES
(1,1,'2026-01-01'),
(1,2,'2026-01-02'),
(2,1,'2026-01-03'),
(3,3,'2026-01-04'),
(4,4,'2026-01-05');

INSERT INTO Result VALUES
(1,1,8,9),
(1,2,7,8),
(2,1,6,7),
(3,3,9,9),
(4,4,5,6);

UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Course
SET description = 'Updated SQL course'
WHERE course_id = 1;

UPDATE Result
SET final_score = 10
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 4 AND course_id = 4;

DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;

