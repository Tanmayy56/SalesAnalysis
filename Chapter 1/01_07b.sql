-- Create new month columns
SELECT *,
month(CreationDate) AS MonthNumber,
MONTHNAME(CreationDate) as MonthName
FROM Orders