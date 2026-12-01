-- Run free in browser: https://nerdit.in/playground?lang=sql
-- Cheatsheet: https://nerdit.in/cheatsheet

-- 1. Average score by city
SELECT s.city, COUNT(*) AS enrolments, ROUND(AVG(e.score), 1) AS avg_score
FROM students s
JOIN enrolments e ON e.student_id = s.id
GROUP BY s.city
ORDER BY avg_score DESC;

-- 2. Courses with 2 or more learners
SELECT course, COUNT(*) AS learners, AVG(score) AS avg_score
FROM enrolments
GROUP BY course
HAVING COUNT(*) >= 2;
