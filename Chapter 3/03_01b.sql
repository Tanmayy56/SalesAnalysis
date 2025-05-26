-- Find top customers
SELECT FirstName,
LastName,
sum(Quantity) as TotalQuantity,
count(DISTINCT o.OrderID) as TotalOrders,
sum(TotalDue) as TotalAmount
FROM Orders o
LEFT JOIN Customer C
on o.CustomerID= C.CustomerID
LEFT JOIN OrderItem oi
on o.OrderID=oi.OrderID
GROUP BY C.CustomerID
ORDER BY TotalDue DESC