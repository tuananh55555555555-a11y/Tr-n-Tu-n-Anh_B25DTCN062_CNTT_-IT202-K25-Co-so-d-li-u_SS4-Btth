DROP DATABASE IF EXISTS OnlineLearning;
CREATE DATABASE OnlineLearning;
USE OnlineLearning;

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
    instructor_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT,
    instructor_id VARCHAR(10),
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    enroll_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id VARCHAR(10),
    course_id VARCHAR(10),
    mid_score DECIMAL(3,1),
    final_score DECIMAL(3,1),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id, course_id) REFERENCES Enrollment(student_id, course_id),
    CHECK (mid_score BETWEEN 0 AND 10),
    CHECK (final_score BETWEEN 0 AND 10)
);

INSERT INTO Student VALUES
('SV001','Nguyen Van A','2001-05-10','a@gmail.com'),
('SV002','Tran Thi B','2002-07-12','b@gmail.com'),
('SV003','Le Van C','2001-09-20','c@gmail.com'),
('SV004','Pham Thi D','2003-01-15','d@gmail.com'),
('SV005','Hoang Van E','2002-03-08','e@gmail.com');

INSERT INTO Instructor VALUES
('GV001','Nguyen Van X','x@gmail.com'),
('GV002','Tran Thi Y','y@gmail.com'),
('GV003','Le Van Z','z@gmail.com'),
('GV004','Pham Van K','k@gmail.com'),
('GV005','Hoang Thi M','m@gmail.com');

INSERT INTO Course VALUES
('C001','SQL Co Ban','Hoc SQL tu dau',20,'GV001'),
('C002','Lap Trinh C','C co ban',25,'GV002'),
('C003','Java','Java core',30,'GV003'),
('C004','Web','HTML CSS JS',20,'GV004'),
('C005','Python','Python co ban',22,'GV005');

INSERT INTO Enrollment VALUES
('SV001','C001','2024-01-01'),
('SV001','C002','2024-01-02'),
('SV002','C001','2024-01-03'),
('SV003','C003','2024-01-04'),
('SV004','C004','2024-01-05'),
('SV005','C005','2024-01-06');

INSERT INTO Result VALUES
('SV001','C001',7.5,8.0),
('SV001','C002',6.5,7.0),
('SV002','C001',8.0,9.0),
('SV003','C003',5.5,6.0),
('SV004','C004',9.0,9.5),
('SV005','C005',7.0,8.5);

UPDATE Student
SET email = 'new_a@gmail.com'
WHERE student_id = 'SV001';

UPDATE Course
SET description = 'SQL nang cao'
WHERE course_id = 'C001';

UPDATE Result
SET final_score = 9.5
WHERE student_id = 'SV002' AND course_id = 'C001';

DELETE FROM Result
WHERE student_id = 'SV003' AND course_id = 'C003';

DELETE FROM Enrollment
WHERE student_id = 'SV003' AND course_id = 'C003';

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;