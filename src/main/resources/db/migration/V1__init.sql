-- 1. Студенты
CREATE TABLE Students (
    id_students INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(255) NOT NULL,
    groupname VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

-- 2. Занятия
CREATE TABLE Lessons (
    id_lessons INT AUTO_INCREMENT PRIMARY KEY,
    subject_name VARCHAR(255) NOT NULL,
    lesson_date DATE NOT NULL
) ENGINE=InnoDB;

-- 3. Посещаемость
CREATE TABLE Attendance (
    student_id INT NOT NULL,
    lesson_id INT NOT NULL,
    status VARCHAR(20),
    PRIMARY KEY (student_id, lesson_id),
    FOREIGN KEY (student_id) REFERENCES Students(id_students) ON DELETE CASCADE,
    FOREIGN KEY (lesson_id) REFERENCES Lessons(id_lessons) ON DELETE CASCADE
) ENGINE=InnoDB;



