-- Revenue by channel
SELECT sales_channel, SUM(amount) total_revenue
FROM clinic_sales
WHERE YEAR(datetime)=2021
GROUP BY sales_channel;

-- Top customers
SELECT uid, SUM(amount) total_spent
FROM clinic_sales
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;