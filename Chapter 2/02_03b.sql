-- Determine which sales people made no sales
SELECT 
s.SalespersonID,
FirstName,
LastName
FROM Salesperson s
LEFT JOIN Orders o
on s.SalespersonID=o.SalespersonID
WHERE o.SalespersonID IS NULL