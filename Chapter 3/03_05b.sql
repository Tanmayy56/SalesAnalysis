-- Calculate repeat customer rate
WITH RepeatCustomers AS
(
  SELECT
  CustomerID as Repeatcus
  FROM Orders
  GROUP BY CustomerID
  HAVING COUNT(OrderID) > 1
)
SELECT(
COUNT(Distinct Repeatcus)/
COUNT(Distinct CustomerID))*100 as CustomerRepeatRate
FROM Orders 
LEFT JOIN RepeatCustomers 
on Orders.CustomerID= RepeatCustomers.Repeatcus

