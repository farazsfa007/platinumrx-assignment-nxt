-- question 1
SELECT DISTINCT ON (b.user_id)
    b.user_id,
    b.room_no
FROM bookings b
ORDER BY b.user_id, b.booking_date DESC;
-- ques 2

SELECT 
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE EXTRACT(MONTH FROM b.booking_date) = 11
AND EXTRACT(YEAR FROM b.booking_date) = 2021
GROUP BY bc.booking_id;

-- question 3
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE EXTRACT(MONTH FROM bc.bill_date) = 10
AND EXTRACT(YEAR FROM bc.bill_date) = 2021
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- question 4
WITH item_counts AS (
    SELECT 
        DATE_TRUNC('month', bill_date) AS month,
        item_id,
        SUM(item_quantity) AS total_qty,
        RANK() OVER (PARTITION BY DATE_TRUNC('month', bill_date) ORDER BY SUM(item_quantity) DESC) AS max_rank,
        RANK() OVER (PARTITION BY DATE_TRUNC('month', bill_date) ORDER BY SUM(item_quantity) ASC) AS min_rank
    FROM booking_commercials
    GROUP BY month, item_id
)
SELECT * 
FROM item_counts
WHERE max_rank = 1 OR min_rank = 1;

-- question 5

WITH bill_totals AS (
    SELECT 
        bc.bill_id,
        DATE_TRUNC('month', bc.bill_date) AS month,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY bc.bill_id, month
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
    FROM bill_totals
)
SELECT * FROM ranked WHERE rnk = 2;

