-- Bài 5
-- Giải pháp kiến trúc: Nếu sử dụng Scalar Subquery thì nó sẽ trả về 1 giá trị duy nhất
--                      và có thể đặt vào bất kì đâu như 1 biến
-- Thực thi:
SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM Courses
    ) AS Price_Difference
FROM Courses;