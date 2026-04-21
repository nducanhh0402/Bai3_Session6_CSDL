-- Ý tưởng Logic:
-- Thay vì chỉ đếm mọi dòng bằng COUNT(*), chúng ta sẽ tạo ra một cột ảo tạm thời bằng CASE WHEN:
-- Nếu dòng đó có status = 'CANCELLED', ta gán cho nó giá trị 1.
-- Nếu dòng đó có trạng thái khác, ta gán cho nó giá trị 0 (hoặc để trống - NULL).
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10 AND SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;