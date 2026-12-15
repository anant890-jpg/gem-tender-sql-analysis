-- =====================================================================
-- GeM-style Tender Analysis | SQL queries (SQLite; works in MySQL/Postgres with minor changes)
-- Data is SYNTHETIC. Skills shown: JOIN, GROUP BY, CASE, CTE, window functions, subqueries.
-- =====================================================================

-- Q1. Overall tender health: total, awarded, cancelled, cancellation rate
SELECT COUNT(*) AS total_tenders,
       SUM(status = 'Awarded')  AS awarded,
       SUM(status = 'Cancelled') AS cancelled,
       ROUND(100.0 * SUM(status = 'Cancelled') / COUNT(*), 1) AS cancellation_rate_pct
FROM tenders;

-- Q2. Demand by category: tender count and total estimated value (INR lakh)
SELECT c.category_name,
       COUNT(*) AS tenders,
       ROUND(SUM(t.estimated_value) / 100000.0, 1) AS est_value_lakh
FROM tenders t
JOIN categories c ON c.category_id = t.category_id
GROUP BY c.category_name
ORDER BY est_value_lakh DESC;

-- Q3. Average bids per tender by category (vendor participation / competition)
SELECT c.category_name,
       ROUND(1.0 * COUNT(b.bid_id) / COUNT(DISTINCT t.tender_id), 2) AS avg_bids_per_tender
FROM tenders t
JOIN categories c ON c.category_id = t.category_id
LEFT JOIN bids b ON b.tender_id = t.tender_id
GROUP BY c.category_name
ORDER BY avg_bids_per_tender DESC;

-- Q4. Tenders that received zero bids (data-quality / risk flag)
SELECT t.tender_id, c.category_name, t.department, t.estimated_value
FROM tenders t
JOIN categories c ON c.category_id = t.category_id
LEFT JOIN bids b ON b.tender_id = t.tender_id
WHERE b.bid_id IS NULL
ORDER BY t.estimated_value DESC
LIMIT 10;

-- Q5. Savings achieved: winning price vs estimated value, by category
SELECT c.category_name,
       ROUND(100.0 * (SUM(t.estimated_value) - SUM(b.quoted_price)) / SUM(t.estimated_value), 2) AS savings_pct
FROM bids b
JOIN tenders t    ON t.tender_id = b.tender_id
JOIN categories c ON c.category_id = t.category_id
WHERE b.is_winner = 1
GROUP BY c.category_name
ORDER BY savings_pct DESC;

-- Q6. Top 5 vendors by wins, with win rate (CTE)
WITH vendor_stats AS (
    SELECT vendor_id, COUNT(*) AS bids_placed, SUM(is_winner) AS wins
    FROM bids
    GROUP BY vendor_id
)
SELECT v.vendor_name, v.city, s.bids_placed, s.wins,
       ROUND(100.0 * s.wins / s.bids_placed, 1) AS win_rate_pct
FROM vendor_stats s
JOIN vendors v ON v.vendor_id = s.vendor_id
ORDER BY s.wins DESC, win_rate_pct DESC
LIMIT 5;

-- Q7. MSME vs non-MSME participation and win share
SELECT CASE v.is_msme WHEN 1 THEN 'MSME' ELSE 'Non-MSME' END AS vendor_type,
       COUNT(*) AS bids,
       SUM(b.is_winner) AS wins,
       ROUND(100.0 * SUM(b.is_winner) / COUNT(*), 1) AS win_rate_pct
FROM bids b
JOIN vendors v ON v.vendor_id = b.vendor_id
GROUP BY vendor_type;

-- Q8. Monthly tender volume with month-over-month change (window function)
WITH monthly AS (
    SELECT strftime('%Y-%m', publish_date) AS month, COUNT(*) AS tenders
    FROM tenders
    GROUP BY month
)
SELECT month, tenders,
       LAG(tenders) OVER (ORDER BY month) AS prev_month,
       tenders - LAG(tenders) OVER (ORDER BY month) AS change
FROM monthly
ORDER BY month
LIMIT 12;

-- Q9. Seasonality: tenders published per calendar quarter
SELECT strftime('%Y', publish_date) AS year,
       'Q' || ((CAST(strftime('%m', publish_date) AS INTEGER) + 2) / 3) AS quarter,
       COUNT(*) AS tenders
FROM tenders
GROUP BY year, quarter
ORDER BY year, quarter;

-- Q10. Rank vendors within each category by wins (RANK window function), keep top 1
WITH cat_wins AS (
    SELECT c.category_name, v.vendor_name, COUNT(*) AS wins
    FROM bids b
    JOIN tenders t    ON t.tender_id = b.tender_id
    JOIN categories c ON c.category_id = t.category_id
    JOIN vendors v    ON v.vendor_id = b.vendor_id
    WHERE b.is_winner = 1
    GROUP BY c.category_name, v.vendor_name
),
ranked AS (
    SELECT *, RANK() OVER (PARTITION BY category_name ORDER BY wins DESC) AS rnk
    FROM cat_wins
)
SELECT category_name, vendor_name, wins
FROM ranked
WHERE rnk = 1
ORDER BY category_name;
