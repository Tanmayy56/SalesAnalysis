-- Find infrequent customers
SELECT
c.CustomerID,
FirstName,
LastName,
count(DISTINCT OrderID) as TotalOrders
FROM Orders o
LEFT JOIN Customer c
on o.CustomerID = c.CustomerID
GROUP BY c.CustomerID
HAVING count(DISTINCT TotalOrders)=1