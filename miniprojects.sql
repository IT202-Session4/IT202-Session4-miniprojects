CREATE DATABASE miniprojects;
USE miniprojects;

CREATE TABLE instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    dob DATE,
    email VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(200) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT NOT NULL,
    CONSTRAINT course_instructor FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE enrollment (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (student_id, course_id),
    CONSTRAINT enroll_student FOREIGN KEY (student_id) REFERENCES student(student_id),
    CONSTRAINT enroll_course FOREIGN KEY (course_id) REFERENCES course(course_id)
);

CREATE TABLE result (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm_score DECIMAL(4, 2) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4, 2) CHECK (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, course_id),
    CONSTRAINT result_student FOREIGN KEY (student_id) REFERENCES student(student_id),
    CONSTRAINT result_course FOREIGN KEY (course_id) REFERENCES course(course_id)
);

INSERT INTO instructor (full_name, email) VALUES 
('Nguyễn Văn An', 'an.nguyen@edu.vn'),
('Trần Thị Bình', 'binh.tran@edu.vn'),
('Lê Công Cường', 'cuong.le@edu.vn'),
('Phạm Quang Dũng', 'dung.pham@edu.vn'),
('Vũ Lan Anh', 'anh.vu@edu.vn');

INSERT INTO student (full_name, dob, email) VALUES 
('Phạm Tuấn Anh', '2005-08-15', 'tuananh@gmail.com'),
('Lê Hoàng Nam', '2005-11-20', 'nam.le@gmail.com'),
('Vũ Thị Hoa', '2006-01-10', 'hoa.vu@gmail.com'),
('Trần Minh Đức', '2005-05-05', 'duc.tran@gmail.com'),
('Ngô Ngọc Mai', '2006-03-12', 'mai.ngo@gmail.com');

INSERT INTO course (course_name, description, total_sessions, instructor_id) VALUES 
('Lập trình HTML/CSS', 'Kiến thức cơ bản Frontend', 12, 1),
('Lập trình JavaScript', 'Xử lý logic giao diện', 15, 1),
('Cơ sở dữ liệu MySQL', 'Thiết kế CSDL quan hệ', 10, 2),
('Thuật toán cơ bản', 'Cấu trúc dữ liệu', 20, 3),
('Thiết kế UI/UX', 'Figma cho người mới', 8, 5);

INSERT INTO enrollment (student_id, course_id) VALUES 
(1, 1),
(1, 3),
(2, 2),
(3, 1),
(4, 4),
(5, 5);

INSERT INTO eesult (student_id, course_id, midterm_score, final_score) VALUES 
(1, 1, 8.5, 9.0),
(1, 3, 7.0, 8.5),
(2, 2, 6.5, 7.0),
(3, 1, 9.0, 9.5),
(4, 4, 5.0, 6.0),
(5, 5, 8.0, 8.5);

UPDATE student
SET email = 'tuananh.new@gmail.com'
WHERE student_id = 1;

UPDATE course
SET description = 'Kiến thức Frontend từ Zero đến Hero'
WHERE course_id = 1;

UPDATE result
SET final_score = 7.5
WHERE student_id = 4 AND course_id = 4;

DELETE FROM result
WHERE student_id = 1 AND course_id = 3;

DELETE FROM enrollment
WHERE student_id = 1 AND course_id = 3;

SELECT * FROM student;

SELECT * FROM instructor;

SELECT * FROM course;

SELECT * FROM enrollment;

SELECT * FROM result;