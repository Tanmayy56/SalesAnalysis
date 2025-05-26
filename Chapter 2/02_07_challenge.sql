-- Find average daily sales
SELECT
sum(Quantity)/
count(Distinct CreationDate)as AverageDailySales
FROM Orders o
LEFT JOIN OrderItem oi
ON o.OrderID=oi.OrderID

