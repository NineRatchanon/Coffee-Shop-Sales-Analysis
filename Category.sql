SELECT 
	p.product_category,
	SUM(p.unit_price*t.transaction_qty) totalSales,
	ROUND(SUM(p.unit_price*t.transaction_qty)*100/(SELECT 
			SUM(p2.unit_price*t2.transaction_qty)
			FROM products p2 
			JOIN transactions t2 USING(product_id)
			),2) sales_percentile
FROM products p 
JOIN transactions t USING(product_id)
GROUP BY 1
ORDER BY 3 DESC
		
	