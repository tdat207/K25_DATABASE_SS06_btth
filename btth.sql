SELECT u.user_name AS Tên_Khách_Hàng, h.hotel_rating AS Hạng_Khách_Sạn,SUM(b.total_price) AS Tổng_chi_tiêu
FROM Users u
JOIN Bookings b ON u.user_id = b.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED'AND b.total_price > 0           
GROUP BY 
    u.user_name, 
    u.user_id,                      
    h.hotel_rating
HAVING SUM(b.total_price) > 50000000   
ORDER BY 
    h.hotel_rating DESC,            
    Tổng_chi_tiêu DESC;      