/* ============================= */
/* B. CALCULATION QUERY */
/* ============================= */

-- B1. Phân loại học bổng
SELECT 
    id,
    gender,
    faculty_id,
    scholarship,
    CASE 
        WHEN scholarship > 500000 THEN 'Học bổng cao'
        ELSE 'Mức trung bình'
    END AS muc_hoc_bong
FROM student;


-- B2. Tổng số sinh viên
SELECT COUNT(*) AS tong_sv
FROM student;


-- B3. Số lượng nam / nữ
SELECT gender, COUNT(*) AS so_luong
FROM student
GROUP BY gender;


-- B4. Số sinh viên từng khoa
SELECT faculty_id, COUNT(*) AS so_sv
FROM student
GROUP BY faculty_id;


-- B5. Số sinh viên từng môn học
SELECT subject_id, COUNT(DISTINCT student_id) AS so_sv
FROM exam_management
GROUP BY subject_id;


-- B6. Số môn mỗi sinh viên học
SELECT student_id, COUNT(DISTINCT subject_id) AS so_mon
FROM exam_management
GROUP BY student_id;


-- B7. Tổng học bổng mỗi khoa
SELECT faculty_id, SUM(scholarship) AS tong_hb
FROM student
GROUP BY faculty_id;


-- B8. Học bổng cao nhất mỗi khoa
SELECT faculty_id, MAX(scholarship) AS max_hb
FROM student
GROUP BY faculty_id;


-- B9. Số nam / nữ từng khoa
SELECT faculty_id, gender, COUNT(*) AS so_luong
FROM student
GROUP BY faculty_id, gender;


-- B10. Số lượng sinh viên theo độ tuổi
SELECT 
    EXTRACT(YEAR FROM AGE(birthday)) AS tuoi,
    COUNT(*) AS so_luong
FROM student
GROUP BY tuoi;


-- B11. Nơi có ít nhất 2 sinh viên
SELECT hometown, COUNT(*) AS so_sv
FROM student
GROUP BY hometown
HAVING COUNT(*) >= 2;


-- B12. Sinh viên thi lại ít nhất 2 lần
SELECT student_id
FROM exam_management
WHERE number_of_exam_taking >= 2
GROUP BY student_id;


-- B13. Sinh viên nam có điểm TB lần 1 > 7
SELECT s.id, AVG(e.mark) AS diem_tb
FROM student s
JOIN exam_management e ON s.id = e.student_id
WHERE s.gender = 'Nam'
AND e.number_of_exam_taking = 1
GROUP BY s.id
HAVING AVG(e.mark) > 7;


-- B14. Sinh viên rớt ít nhất 2 môn (lần 1)
SELECT student_id
FROM exam_management
WHERE number_of_exam_taking = 1 AND mark <= 4
GROUP BY student_id
HAVING COUNT(subject_id) >= 2;


-- B15. Khoa có hơn 2 sinh viên nam
SELECT faculty_id
FROM student
WHERE gender = 'Nam'
GROUP BY faculty_id
HAVING COUNT(*) > 2;


-- B16. Khoa có đúng 2 sinh viên HB từ 200k–300k
SELECT faculty_id
FROM student
WHERE scholarship BETWEEN 200000 AND 300000
GROUP BY faculty_id
HAVING COUNT(*) = 2;


-- B17. Sinh viên có học bổng cao nhất
SELECT *
FROM student
WHERE scholarship = (SELECT MAX(scholarship) FROM student);