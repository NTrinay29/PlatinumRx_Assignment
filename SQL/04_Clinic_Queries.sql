SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;


SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


WITH revenue AS (
    SELECT 
        strftime('%m', datetime) AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY month
),
expense AS (
    SELECT 
        strftime('%m', datetime) AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE strftime('%Y', datetime) = '2021'
    GROUP BY month
)
SELECT 
    r.month,
    r.total_revenue,
    e.total_expense,
    (r.total_revenue - e.total_expense) AS profit,
    CASE 
        WHEN (r.total_revenue - e.total_expense) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
JOIN expense e ON r.month = e.month;


WITH profit_data AS (
    SELECT 
        c.city,
        c.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit,
        RANK() OVER (
            PARTITION BY c.city 
            ORDER BY (SUM(cs.amount) - COALESCE(SUM(e.amount),0)) DESC
        ) AS rnk
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE strftime('%m', cs.datetime) = '10'
      AND strftime('%Y', cs.datetime) = '2021'
    GROUP BY c.city, c.cid
)
SELECT *
FROM profit_data
WHERE rnk = 1;


WITH profit_data AS (
    SELECT 
        c.state,
        c.cid,
        SUM(cs.amount) - COALESCE(SUM(e.amount),0) AS profit,
        RANK() OVER (
            PARTITION BY c.state 
            ORDER BY (SUM(cs.amount) - COALESCE(SUM(e.amount),0)) ASC
        ) AS rnk
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid = cs.cid
    LEFT JOIN expenses e ON c.cid = e.cid
    WHERE strftime('%m', cs.datetime) = '10'
      AND strftime('%Y', cs.datetime) = '2021'
    GROUP BY c.state, c.cid
)
SELECT *
FROM profit_data
WHERE rnk = 2;