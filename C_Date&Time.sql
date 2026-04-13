-- C1. Sinh viên ở Hà Nội và sinh tháng 02
SELECT *
FROM student
WHERE hometown = 'Hà Nội'
AND EXTRACT(MONTH FROM birthday) = 2;


-- C2. Sinh viên có tuổi > 20
SELECT *
FROM student
WHERE EXTRACT(YEAR FROM AGE(birthday)) > 20;


-- C3. Sinh viên sinh mùa xuân năm 1990 (tháng 1–3)
SELECT *
FROM student
WHERE EXTRACT(YEAR FROM birthday) = 1990
AND EXTRACT(MONTH FROM birthday) BETWEEN 1 AND 3;