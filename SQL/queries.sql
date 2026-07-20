-- ============================================
-- Student Performance Analytics System
-- SQL Queries
-- ============================================

-- 1. Database Setup
CREATE DATABASE student_analytics;
USE student_analytics;

-- 2. Table Creation
CREATE TABLE students (
    Hours_Studied INT,
    Attendance INT,
    Parental_Involvement VARCHAR(20),
    Access_to_Resources VARCHAR(20),
    Extracurricular_Activities VARCHAR(10),
    Sleep_Hours INT,
    Previous_Scores INT,
    Motivation_Level VARCHAR(20),
    Internet_Access VARCHAR(10),
    Tutoring_Sessions INT,
    Family_Income VARCHAR(20),
    Teacher_Quality VARCHAR(20),
    School_Type VARCHAR(20),
    Peer_Influence VARCHAR(20),
    Physical_Activity INT,
    Learning_Disabilities VARCHAR(10),
    Parental_Education_Level VARCHAR(20),
    Distance_from_Home VARCHAR(20),
    Gender VARCHAR(10),
    Exam_Score INT
);

-- Data imported via MySQL Workbench Table Data Import Wizard from StudentPerformanceFactors.csv

-- 3. Confirm row count
SELECT COUNT(*) FROM students;
-- Result: 6607

-- ============================================
-- Insight Queries
-- ============================================

-- 4. Attendance below 75% vs Exam Score
SELECT AVG(Exam_Score) as Avg_Score_Low_Attendance
FROM students
WHERE Attendance < 75;
-- Result: 64.7596

-- 5. Attendance 75% and above vs Exam Score
SELECT AVG(Exam_Score) as Avg_Score_High_Attendance
FROM students
WHERE Attendance >= 75;
-- Result: 68.6445

-- 6. School Type comparison
SELECT School_Type, AVG(Exam_Score)
FROM students
GROUP BY School_Type;
-- Result: Public 67.2129 | Private 67.2877

-- 7. Gender comparison
SELECT Gender, AVG(Exam_Score)
FROM students
GROUP BY Gender;
-- Result: Male 67.2289 | Female 67.2449

-- 8. Family Income comparison
SELECT Family_Income, AVG(Exam_Score)
FROM students
GROUP BY Family_Income;
-- Result: Low 66.8484 | Medium 67.3350 | High 67.8424

-- 9. Parental Involvement comparison
SELECT Parental_Involvement, AVG(Exam_Score)
FROM students
GROUP BY Parental_Involvement;
-- Result: Low 66.3583 | Medium 67.0982 | High 68.0928

-- 10. Top 10 highest scoring students
SELECT * FROM students
ORDER BY Exam_Score DESC
LIMIT 10;
-- Observation: Top scorers show consistently high attendance (83-99%)
