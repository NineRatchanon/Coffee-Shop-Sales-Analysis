SELECT	
	s.store_location,
	REPLACE(SUBSTR(t.transaction_time,1,2),':','') hour,
	COUNT(t.transaction_id) totalOrders,
	SUM(t.transaction_qty) totalQty
FROM stores s
JOIN transactions t USING(store_id)
GROUP BY 1,2
ORDER BY 1,3 DESC