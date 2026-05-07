-- Bảng dẫn xuất là một bảng ảo được tạo ra từ kết quả của một câu lệnh SELECT lồng bên trong mệnh đề FROM

-- 1. Định danh thực thể trong bộ nhớ
-- 2. Tránh xung đột tên cột (Ambiguity)
-- 3. Tuân thủ mô hình Quan hệ (Relational Model)

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS students; 