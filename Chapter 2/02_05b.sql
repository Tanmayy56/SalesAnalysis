-- Find top 3 items sold
SELECT Variety,
Size,
sum(Quantity)as Totalquantity
FROM OrderItem oi
LEFT JOIN Product P
on oi.ProductID=P.ProductID
GROUP BY P.ProductID
ORDER BY Totalquantity DESC
LIMIT 3