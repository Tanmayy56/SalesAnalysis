-- Find sales by month and year
SELECT 
MONTHNAME(CreationDate) AS MONTHNAME,
YEAR(CreationDate) AS OrderYear,
count(DISTINCT O.OrderID) AS TotalOrders,
sum(Quantity)as Totalquantity,
sum(TotalDue)AS TotalAmount
FROM Orders O
LEFT JOIN OrderItem oi
On O.OrderID=oi.OrderID
Group BY OrderYear, MONTHNAME
ORDER BY OrderYear, count(CreationDate)
