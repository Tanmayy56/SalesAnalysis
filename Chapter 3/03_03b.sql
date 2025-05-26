-- Determine top customer state
SELECT 
State,
sum(Quantity) as TotalQuantity
FROM Orders o
LEFT JOIN OrderItem oi
on o.OrderID = oi.OrderID
LEFT JOIN Customer c
on o.CustomerID=c.CustomerID
GROUP BY State
ORDER BY TotalQuantity DESC
LIMIT 1