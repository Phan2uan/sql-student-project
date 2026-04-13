/* D. JOIN QUERY */
-- D1. Sinh viên thuộc khoa Anh - Văn và Vật lý
SELECT s.*
FROM student s
JOIN faculty f ON s.faculty_id = f.id
WHERE f.name IN ('Anh - Văn', 'Vật lý');


-- D2. Sinh viên nam thuộc khoa Anh - Văn và Tin học
SELECT s.*
FROM student s
JOIN faculty f ON s.faculty_id = f.id
WHERE s.gender = 'Nam'
AND f.name IN ('Anh - Văn', 'Tin học');


-- D3. Sinh viên có điểm thi lần 1 môn CSDL cao nhất
SELECT s.name, e.mark
FROM student s
JOIN exam_management e ON s.id = e.student_id
JOIN subject sub ON e.subject_id = sub.id
WHERE sub.name = 'Cơ sở dữ liệu'
AND e.number_of_exam_taking = 1
AND e.mark = (
    SELECT MAX(e2.mark)
    FROM exam_management e2
    JOIN subject sub2 ON e2.subject_id = sub2.id
    WHERE sub2.name = 'Cơ sở dữ liệu'
    AND e2.number_of_exam_taking = 1
);


-- D4. Sinh viên khoa Anh - Văn có tuổi lớn nhất
SELECT s.*
FROM student s
JOIN faculty f ON s.faculty_id = f.id
WHERE f.name = 'Anh - Văn'
AND s.birthday = (
    SELECT MIN(s2.birthday)
    FROM student s2
    JOIN faculty f2 ON s2.faculty_id = f2.id
    WHERE f2.name = 'Anh - Văn'
);


-- D5. Khoa có nhiều sinh viên nhất
SELECT f.name, COUNT(*) AS so_sv
FROM student s
JOIN faculty f ON s.faculty_id = f.id
GROUP BY f.name
ORDER BY so_sv DESC
LIMIT 1;


-- D6. Khoa có nhiều sinh viên nữ nhất
SELECT f.name, COUNT(*) AS so_nu
FROM student s
JOIN faculty f ON s.faculty_id = f.id
WHERE s.gender = 'Nữ'
GROUP BY f.name
ORDER BY so_nu DESC
LIMIT 1;


-- D7. Sinh viên có điểm cao nhất trong từng môn
SELECT s.name, sub.name AS subject_name, e.mark
FROM exam_management e
JOIN student s ON e.student_id = s.id
JOIN subject sub ON e.subject_id = sub.id
WHERE e.mark = (
    SELECT MAX(e2.mark)
    FROM exam_management e2
    WHERE e2.subject_id = e.subject_id
);


-- D8. Những khoa không có sinh viên
SELECT f.*
FROM faculty f
LEFT JOIN student s ON f.id = s.faculty_id
WHERE s.id IS NULL;


-- D9. Sinh viên chưa thi môn Cơ sở dữ liệu
SELECT s.*
FROM student s
WHERE s.id NOT IN (
    SELECT e.student_id
    FROM exam_management e
    JOIN subject sub ON e.subject_id = sub.id
    WHERE sub.name = 'Cơ sở dữ liệu'
);


-- D10. Sinh viên không thi lần 1 nhưng có thi lần 2
SELECT DISTINCT s.*
FROM student s
JOIN exam_management e ON s.id = e.student_id
WHERE e.number_of_exam_taking = 2
AND s.id NOT IN (
    SELECT student_id
    FROM exam_management
    WHERE number_of_exam_taking = 1
);