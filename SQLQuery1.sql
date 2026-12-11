USE EcommerceCustomerAnalytics;
DROP TABLE IF EXISTS dbo.RetailCleaned;

WITH Deduped AS(
      SELECT *,
           ROW_Number() OVER(
                 PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
                 ORDER BY (SELECT Null)
               )AS RowNum
            FROM dbo.RetailCombined
        )
        SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
        INTO dbo.RetailCleaned
        FROM Deduped
        WHERE RowNum = 1;


SELECT * FROM dbo.RetailCleaned;