SELECT 
	s.store_location,
	COUNT(t.transaction_id) totalOrders,
	SUM(t.transaction_qty) totalQty,
	ROUND(SUM(p.unit_price*t.transaction_qty),2) totalSales,
	ROUND(SUM(p.unit_price*t.transaction_qty)/COUNT(t.transaction_id),2) AOV
FROM stores s
JOIN transactions t ON s.store_id = t.store_id
JOIN products p ON t.product_id = p.product_id
GROUP BY 1
ORDER BY totalSales DESC
