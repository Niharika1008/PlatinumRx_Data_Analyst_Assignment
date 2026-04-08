-- Last booked room per user
SELECT user_id, room_no
FROM (
    SELECT user_id, room_no,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) rn
    FROM bookings
) t
WHERE rn = 1;

-- Total billing for Nov 2021
SELECT bc.booking_id,
SUM(bc.item_quantity * i.item_rate) total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE DATE_FORMAT(bc.bill_date,'%Y-%m')='2021-11'
GROUP BY bc.booking_id;