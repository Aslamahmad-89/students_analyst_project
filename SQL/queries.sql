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

-- 11. Performance Category Analysis
SELECT
    CASE
        WHEN Exam_Score < 60 THEN 'Low'
        WHEN Exam_Score < 70 THEN 'Average'
        WHEN Exam_Score < 80 THEN 'Good'
        ELSE 'Excellent'
    END AS Performance_Category,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Performance_Category
ORDER BY Avg_Score; 

-- 12. Attendance Category Analysis
SELECT
    CASE
        WHEN Attendance < 75 THEN 'Low'
        WHEN Attendance < 90 THEN 'Moderate'
        ELSE 'High'
    END AS Attendance_Category,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Attendance_Category
ORDER BY Avg_Score; 

-- 13. Study Hours Analysis
SELECT
    CASE
        WHEN Hours_Studied <= 10 THEN 'Low'
        WHEN Hours_Studied <= 20 THEN 'Moderate'
        WHEN Hours_Studied <= 30 THEN 'High'
        ELSE 'Very High'
    END AS Study_Hours_Category,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Study_Hours_Category
ORDER BY Avg_Score; 

-- 14. Motivation Level Analysis
SELECT
    Motivation_Level,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Motivation_Level
ORDER BY Avg_Score DESC; 

-- 15. Tutoring Sessions Analysis
SELECT
    Tutoring_Sessions,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Tutoring_Sessions
ORDER BY Tutoring_Sessions; 

-- 16. Groups with Above-Average Performance
SELECT
    Parental_Involvement,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Parental_Involvement
HAVING AVG(Exam_Score) > 67; 

-- 17. Students Scoring Above Overall Average
SELECT
    Hours_Studied,
    Attendance,
    Previous_Scores,
    Exam_Score
FROM students
WHERE Exam_Score > (
    SELECT AVG(Exam_Score)
    FROM students
)
ORDER BY Exam_Score DESC; 

-- 18. Average Score by Motivation using CTE
WITH motivation_summary AS (
    SELECT
        Motivation_Level,
        COUNT(*) AS Student_Count,
        AVG(Exam_Score) AS Avg_Score
    FROM students
    GROUP BY Motivation_Level
)
SELECT
    Motivation_Level,
    Student_Count,
    ROUND(Avg_Score, 2) AS Avg_Score
FROM motivation_summary
ORDER BY Avg_Score DESC; 

-- 19. Rank Students by Exam Score
SELECT
    Exam_Score,
    Attendance,
    Hours_Studied,
    RANK() OVER (ORDER BY Exam_Score DESC) AS Score_Rank
FROM students
ORDER BY Score_Rank
LIMIT 20; 

-- 20. Rank Students within Score Groups
WITH student_groups AS (
    SELECT
        Hours_Studied,
        Attendance,
        Exam_Score,
        CASE
            WHEN Exam_Score < 60 THEN 'Low'
            WHEN Exam_Score < 70 THEN 'Average'
            WHEN Exam_Score < 80 THEN 'Good'
            ELSE 'Excellent'
        END AS Performance_Category
    FROM students
)
SELECT
    Performance_Category,
    Exam_Score,
    Attendance,
    Hours_Studied,
    RANK() OVER (
        PARTITION BY Performance_Category
        ORDER BY Exam_Score DESC
    ) AS Category_Rank
FROM student_groups
ORDER BY Performance_Category, Category_Rank
LIMIT 50; 

-- 21. High-Risk Students
SELECT
    COUNT(*) AS High_Risk_Students
FROM students
WHERE Exam_Score < 60
   OR Attendance < 75;  


   -- 22. Risk Level Distribution
SELECT
    CASE
        WHEN Exam_Score < 60 OR Attendance < 75 THEN 'High Risk'
        WHEN Exam_Score < 70 OR Attendance < 80 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS Risk_Level,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Risk_Level
ORDER BY Student_Count DESC; 

-- 23. Attendance and Study Hours Impact
SELECT
    CASE
        WHEN Attendance < 75 THEN 'Low Attendance'
        ELSE 'High Attendance'
    END AS Attendance_Group,
    CASE
        WHEN Hours_Studied < 15 THEN 'Low Study Hours'
        ELSE 'High Study Hours'
    END AS Study_Group,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Attendance_Group, Study_Group
ORDER BY Avg_Score DESC; 

-- 23. Attendance and Study Hours Impact
SELECT
    CASE
        WHEN Attendance < 75 THEN 'Low Attendance'
        ELSE 'High Attendance'
    END AS Attendance_Group,
    CASE
        WHEN Hours_Studied < 15 THEN 'Low Study Hours'
        ELSE 'High Study Hours'
    END AS Study_Group,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Attendance_Group, Study_Group
ORDER BY Avg_Score DESC; 

-- 24. Top 10 Students - Key Performance Factors
SELECT
    Hours_Studied,
    Attendance,
    Previous_Scores,
    Motivation_Level,
    Tutoring_Sessions,
    Exam_Score
FROM students
ORDER BY Exam_Score DESC
LIMIT 10; 

-- 25. Performance by Motivation and Parental Involvement
SELECT
    Motivation_Level,
    Parental_Involvement,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Motivation_Level, Parental_Involvement
HAVING COUNT(*) >= 20
ORDER BY Avg_Score DESC; 

-- 26. Performance by Teacher Quality
SELECT
    Teacher_Quality,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Teacher_Quality
ORDER BY Avg_Score DESC; 

-- 27. Performance by Resources and Teacher Quality
SELECT
    Access_to_Resources,
    Teacher_Quality,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Score
FROM students
GROUP BY Access_to_Resources, Teacher_Quality
HAVING COUNT(*) >= 20
ORDER BY Avg_Score DESC; 

-- 28. Previous Score and Current Exam Score
SELECT
    CASE
        WHEN Previous_Scores < 60 THEN 'Low Previous Score'
        WHEN Previous_Scores < 80 THEN 'Medium Previous Score'
        ELSE 'High Previous Score'
    END AS Previous_Score_Group,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Exam_Score), 2) AS Avg_Current_Score
FROM students
GROUP BY Previous_Score_Group
ORDER BY Avg_Current_Score DESC; 

-- 29. Top Students within Each Performance Category
WITH ranked_students AS (
    SELECT
        Exam_Score,
        Attendance,
        Hours_Studied,
        CASE
            WHEN Exam_Score < 60 THEN 'Low'
            WHEN Exam_Score < 70 THEN 'Average'
            WHEN Exam_Score < 80 THEN 'Good'
            ELSE 'Excellent'
        END AS Performance_Category,
        ROW_NUMBER() OVER (
            PARTITION BY
                CASE
                    WHEN Exam_Score < 60 THEN 'Low'
                    WHEN Exam_Score < 70 THEN 'Average'
                    WHEN Exam_Score < 80 THEN 'Good'
                    ELSE 'Excellent'
                END
            ORDER BY Exam_Score DESC
        ) AS Category_Rank
    FROM students
)
SELECT
    Performance_Category,
    Exam_Score,
    Attendance,
    Hours_Studied,
    Category_Rank
FROM ranked_students
WHERE Category_Rank <= 5
ORDER BY Performance_Category, Category_Rank; 

-- 30. Overall Dashboard Summary
SELECT
    COUNT(*) AS Total_Students,
    ROUND(AVG(Exam_Score), 2) AS Avg_Exam_Score,
    ROUND(AVG(Attendance), 2) AS Avg_Attendance,
    ROUND(AVG(Hours_Studied), 2) AS Avg_Study_Hours,
    ROUND(
        SUM(CASE WHEN Exam_Score >= 70 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Pass_Rate
FROM students;
