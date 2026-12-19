WITH ranked_products AS(
	SELECT 
		s.store_location,
		p.product_type,
		SUM(t.transaction_qty) totalQTY,
		ROUND(SUM(p.unit_price*t.transaction_qty),2) totalSales,
		ROW_NUMBER() OVER( 
			PARTITION BY s.store_location
			ORDER BY SUM(p.unit_price*t.transaction_qty) DESC) rn
	FROM stores s 
	JOIN transactions t USING(store_id)
	JOIN products p USING(product_id)
	GROUP BY 1,2)
SELECT	
	store_location,
	product_type,
	totalQTY,
	totalSales,
	rn rank
FROM ranked_products
WHERE rn <= 3
ORDER BY 1,5 ;
		