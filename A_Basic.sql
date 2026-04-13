-- ========== A. BASIC QUERY ==========

-- Câu 1
SELECT *
FROM student
ORDER BY id, gender, birthday, scholarship DESC;

-- Câu 2
SELECT *
FROM subject
WHERE name LIKE 'T%';

-- Câu 3
SELECT *
FROM student
WHERE RIGHT(name, 1) = 'i';

-- Câu 4
SELECT *
FROM faculty
WHERE SUBSTRING(name FROM 2 FOR 1) = 'n';

-- Câu 5
SELECT *
FROM student
WHERE name LIKE '%Thị%';

-- Câu 6
SELECT *
FROM student
WHERE LOWER(LEFT(name,1)) BETWEEN 'a' AND 'm'
ORDER BY name;

-- Câu 7
SELECT *
FROM student
WHERE scholarship > 100000
ORDER BY faculty_id DESC;

-- Câu 8
SELECT *
FROM student
WHERE scholarship >= 150000
AND hometown = 'Hà Nội';

-- Câu 9
SELECT *
FROM student
WHERE birthday BETWEEN '1991-01-01' AND '1992-06-05';

-- Câu 10
SELECT *
FROM student
WHERE scholarship BETWEEN 80000 AND 150000;

-- Câu 11
SELECT *
FROM subject
WHERE lesson_quantity > 30 AND lesson_quantity < 45;