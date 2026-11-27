-- F3. Khách chi tiêu cao (xem đề). Viết MỘT câu SELECT bên dưới, kết thúc bằng dấu ;
SELECT c.full_name AS full_name,
    c.email AS email,
    COALESCE(SUM(b.quantity), 0) AS so_lan_dat,
    COALESCE(SUM(b.total_amount), 0) AS tong_chi_tieu
FROM customers c
    JOIN bookings b ON b.customer_id = c.id
WHERE b.status = 'CONFIRMED'
GROUP BY c.id, c.full_name, c.email
HAVING COALESCE(SUM(b.total_amount), 0) >= 500000
ORDER BY tong_chi_tieu DESC, c.email ASC;