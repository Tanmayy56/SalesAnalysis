-- Determine new customers
SELECT FirstName,LastName,
count(DISTINCT OrderID) as TotalOrders
FROM Customer c
LEFT JOIN Orders o
ON c.CustomerID=o.CustomerID
GROUP BY c.CustomerID
HAVING TotalOrders < 1