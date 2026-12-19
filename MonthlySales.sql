WITH monthly_sales AS (
    SELECT 
        CAST(
            SUBSTR(
                SUBSTR(t.transaction_date, INSTR(t.transaction_date, '/') + 1),
                1,
                INSTR(SUBSTR(t.transaction_date, INSTR(t.transaction_date, '/') + 1), '/') - 1
            ) AS INTEGER
        ) AS sales_month,
        ROUND(SUM(p.unit_price * t.transaction_qty), 2) AS totalSales
    FROM transactions t 
    JOIN products p USING(product_id)
    GROUP BY 1
)
SELECT 
    sales_month,
    totalSales,
    LAG(totalSales) OVER (ORDER BY sales_month) AS previous_month_sales,
    ROUND(
        (totalSales - LAG(totalSales) OVER (ORDER BY sales_month)) * 100.0 / 
        LAG(totalSales) OVER (ORDER BY sales_month), 
    2) AS MoM_Growth
FROM monthly_sales
ORDER BY sales_month;
