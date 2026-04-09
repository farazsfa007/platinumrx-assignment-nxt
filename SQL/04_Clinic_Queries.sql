SELECT 
    sales_channel,
    SUM(amount) AS revenue
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY sales_channel;

-- question2: Top 10 customers

SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- ques3
WITH revenue AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    GROUP BY month
),
expense AS (
    SELECT 
        DATE_TRUNC('month', datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    GROUP BY month
)
SELECT 
    r.month,
    r.total_revenue,
    e.total_expense,
    (r.total_revenue - e.total_expense) AS profit,
    CASE 
        WHEN (r.total_revenue - e.total_expense) > 0 THEN 'Profitable'
        ELSE 'Loss'
    END AS status
FROM revenue r
JOIN expense e ON r.month = e.month;

-- quests4

WITH profit_data AS (
    SELECT 
        c.city,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.city, cs.cid
)
SELECT *
FROM (
    SELECT *,
    RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM profit_data
) t
WHERE rnk = 1;

-- ques 5
SELECT *
FROM (
    SELECT 
        c.state,
        cs.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit,
        RANK() OVER (PARTITION BY c.state ORDER BY SUM(cs.amount) - COALESCE(SUM(e.amount),0)) AS rnk
    FROM clinic_sales cs
    JOIN clinics c ON cs.cid = c.cid
    LEFT JOIN expenses e ON cs.cid = e.cid
    GROUP BY c.state, cs.cid
) t
WHERE rnk = 2;

