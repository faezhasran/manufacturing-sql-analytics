-- ============================
-- PROJECT 02: KPI'S DASHBOARD
-- ============================

-- Daily Yield Trend + Ranking (DESC)
SELECT
    production_date,
    ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) AS daily_yield,
    RANK() OVER (ORDER BY ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) ASC) AS yield_rank
FROM production_output
GROUP BY production_date
ORDER BY production_date;

-- Month-To-Date (MTD) Yield by Product + Ranking
SELECT
    product_code,
    ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) AS mtd_yield,
    RANK() OVER (ORDER BY ROUND(SUM(good_qty)/SUM(total_qty)*100, 2) ASC) AS product_yield_rank
FROM production_output
WHERE DATE_FORMAT(production_date, '%Y-%m') = 
      (SELECT DATE_FORMAT(MAX(production_date), '%Y-%m') FROM production_output)
GROUP BY product_code
ORDER BY product_yield_rank;

-- Daily Contribution % within Latest Month
SELECT
    production_date,
    SUM(total_qty) AS total_output,
    ROUND(SUM(total_qty) * 100.0 / SUM(SUM(total_qty)) OVER (), 2) AS daily_contribution_pct
FROM production_output
WHERE DATE_FORMAT(production_date, '%Y-%m') = 
      (SELECT DATE_FORMAT(MAX(production_date), '%Y-%m') FROM production_output)
GROUP BY production_date
ORDER BY production_date;