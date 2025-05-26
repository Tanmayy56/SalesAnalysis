-- Find how many products sold
SELECT 
count(DISTINCT ProductID) AS TotalUniqueProducts,
sum(Quantity) as Totalquantity
FROM OrderItem