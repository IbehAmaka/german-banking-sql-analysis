/*
Question 1: Which customer segment generates 
            the highest average account balance?

Business Context: 
    Identifies which customer segments to 
    prioritise for premium product offerings 
    and relationship banking investment.

Skills Demonstrated: 
    INNER JOIN, GROUP BY, AVG, SUM, 
    ROUND, COUNT DISTINCT, ORDER BY

Key Findings:
    1. Average balance is relatively uniform 
       across all segments (£41K–£45K), 
       suggesting balance alone is not a strong 
       differentiator in this dataset.

    2. By TOTAL balance volume, Standard (£89.6M) 
       and Basic (£60.7M) segments dominate — 
       together holding 62% of all active deposits 
       despite lower individual balances.

    3. Premium segment has the LOWEST average 
       balance (£41,774) — counterintuitive for 
       a premium tier. In production data this 
       would signal a segmentation review is needed.

Business Recommendation:
    → Standard and Basic segments represent the 
      highest revenue protection priority due to 
      total deposit volume.
    → Student segment (highest avg balance, lowest 
      count) warrants a targeted upgrade pathway 
      to Premium before competitors acquire them.
    → A cost-benefit analysis is recommended before 
      launching new segment-specific products to 
      confirm profitability thresholds.

Data Note:
    Synthetic dataset — balance distributions are 
    randomised. In production data, Premium segment 
    would typically show 3–5x higher balances than 
    Basic. Findings should be validated against 
    real customer data before acting.

Author: Amaka Ibeh

*/

SELECT 
    c.Segment, 
    COUNT(DISTINCT c.CustomerID)  AS TotalCustomers,
    ROUND(AVG(a.Balance), 2)      AS AvgBalance,
    ROUND(SUM(a.Balance), 2)      AS TotalBalance
FROM Customers c
INNER JOIN Accounts a
    ON c.CustomerID = a.CustomerID
WHERE a.Status = 'Active'
GROUP BY c.Segment
ORDER BY TotalBalance DESC;  

