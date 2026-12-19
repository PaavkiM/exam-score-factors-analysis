-- Data Cleaning --
-- Checking for blanks in dataset --
SELECT COUNT(*) AS blanks
FROM original_students
WHERE Exam_Score IS NULL OR Hours_Studied IS NULL OR Attendance IS NULL OR Motivation_Level IS NULL; 

-- Checking for impossible results --
SELECT Exam_Score
FROM original_students
WHERE Exam_Score > 100;

-- Creating new table by after cleaning --
CREATE TABLE cleaned_students_data
SELECT *
FROM original_students
WHERE Exam_Score <= 100;

-- Analysis --
-- Question 1: Does study time relate to exam scores? --
SELECT Hours_Studied, ROUND(AVG(Exam_Score), 1) AS avg_score
FROM cleaned_students_data
GROUP BY Hours_Studied
ORDER BY Hours_Studied;

-- Question 2: Does attendance relate to exam scores? --
SELECT Attendance, ROUND(AVG(Exam_Score), 1) AS avg_score
FROM cleaned_students_data
GROUP BY Attendance
ORDER BY Attendance;

-- Question 3: Does moivation level relate to exam scores? --
SELECT Motivation_Level, ROUND(AVG(Exam_Score), 1) AS avg_score
FROM cleaned_students_data
GROUP BY Motivation_Level;
