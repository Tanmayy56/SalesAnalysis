-- Find top product size sold
SELECT Size,
sum(Quantity) as Totalquantity
From OrderItem OI
LEFT JOIN Product P
ON OI.ProductID=P.ProductID
GROUP BY Size
ORDER BY Totalquantity DESC
