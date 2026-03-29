/*
================================================
Question 9: Who are the top 3 customers by 
            transaction volume within each city?

Business Context:
    Identifies the highest-value customers 
    in each city to support regional 
    relationship banking, targeted retention 
    campaigns, and local branch performance 
    management.

Skills Demonstrated:
    DENSE_RANK() Window Function,
    PARTITION BY, INNER JOIN (3 tables),
    CTE, GROUP BY, COUNT, SUM,
    WHERE filter on window function result

Key Findings:
    [fill in after running]

Business Recommendations:
    [fill in after running]

Author: Amaka Ibeh
Date:   March 2026
================================================
*/

WITH CustomerSpend AS (
    SELECT 
        c.CustomerID,
        CONCAT(c.FirstName, ' ', c.LastName)    AS CustomerName,
        c.City,
        c.Segment,
        COUNT(t.TransactionID)                  AS TransactionCount,
        ROUND(SUM(ABS(t.Amount)), 2)            AS TotalSpend,
        ROUND(AVG(ABS(t.Amount)), 2)            AS AvgSpend
    FROM Customers AS c
    INNER JOIN Accounts AS a 
        ON c.CustomerID = a.CustomerID
    INNER JOIN Transactions AS t 
        ON a.AccountID = t.AccountID
    GROUP BY 
        c.CustomerID,
        c.FirstName,
        c.LastName,
        c.City,
        c.Segment
),
RankedCustomers AS (
    SELECT 
        CustomerName,
        City,
        Segment,
        TransactionCount,
        TotalSpend,
        AvgSpend,
        DENSE_RANK() OVER (
            PARTITION BY City 
            ORDER BY TransactionCount DESC
        )                                       AS CityRank
    FROM CustomerSpend
)
SELECT 
    City,
    CityRank,
    CustomerName,
    Segment,
    TransactionCount,
    TotalSpend,
    AvgSpend
FROM RankedCustomers
WHERE CityRank <= 3
ORDER BY City, CityRank;
