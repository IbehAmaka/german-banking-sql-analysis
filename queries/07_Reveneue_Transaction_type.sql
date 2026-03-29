/*
Question 7: What percentage of total revenue 
            comes from each transaction type?

Business Context:
    Identifies which transaction types drive 
    the most volume and value — supporting 
    decisions on fee structures, product 
    pricing, and channel investment strategy.

Skills Demonstrated:
    CTE, CROSS JOIN, GROUP BY, SUM, COUNT,
    ABS, ROUND, CASE WHEN, 
    percentage calculation

Results:
    Category | Type           | Count  | Total       | Avg     | %
    ──────────────────────────────────────────────────────────────
    Inflow   | Deposit        | 7,119  | £24,234,322 | £3,404  | 48.68%
    Outflow  | Transfer       | 8,950  | £13,344,470 | £1,491  | 26.8%
    Outflow  | Purchase       | 18,915 | £4,975,182  | £263    | 9.99%
    Outflow  | Standing Order | 2,457  | £3,677,510  | £1,497  | 7.39%
    Outflow  | Withdrawal     | 5,993  | £2,302,677  | £384    | 4.63%
    Outflow  | Direct Debit   | 4,034  | £898,186    | £223    | 1.80%
    Inflow   | Refund         | 1,487  | £332,473    | £224    | 0.67%
    Outflow  | Fee            | 1,045  | £19,086     | £18     | 0.04%

Key Findings:

    1. DEPOSITS DOMINATE AT NEARLY HALF 
       OF ALL VOLUME:
       Deposits account for 48.68% of total 
       transaction volume — almost half of 
       all money moving through the bank. 
       At £24,234,322 this is 1,219x larger 
       than Fee income (£19,086 at 0.04%) — 
       confirming deposits are the bank's 
       single most critical transaction type 
       to protect and grow.

    2. TRANSFERS ARE SURPRISINGLY HIGH:
       Transfer is the second largest type 
       at 26.8% (£13,344,470) — higher than 
       Purchases (9.99%) despite having fewer 
       transactions (8,950 vs 18,915). This 
       means individual transfers are very 
       large on average (£1,491 per transfer) 
       — likely salary payments, business 
       transfers, and interbank movements. 
       High transfer volume signals customers 
       actively use this bank as their 
       primary account.

    3. PURCHASES HIGHEST BY TRANSACTION COUNT 
       BUT LOW BY VALUE:
       Purchase has the highest transaction 
       count (18,915 — more than double any 
       other type) but only 9.99% of total 
       volume. Average purchase is just £263 
       — confirming customers make many small 
       daily transactions (groceries, coffee, 
       subscriptions) rather than large ones. 
       High frequency, low value per transaction.

    4. STANDING ORDERS — HIDDEN VALUE:
       Standing Orders represent only 2,457 
       transactions (second lowest count) 
       but generate £3,677,510 (7.39%) — 
       an average of £1,497 per transaction. 
       This is the highest average transaction 
       value after Deposits. Standing Orders 
       represent regular committed payments 
       (rent, mortgages, insurance) — 
       predictable, recurring revenue that 
       is highly valuable to the bank.

    5. FEE INCOME IS NEGLIGIBLE:
       Fee transactions generate only £19,086 
       — just 0.04% of total volume. With 
       1,045 fee transactions at an average 
       of £18 each, fee income is clearly 
       not a meaningful revenue stream. 
       This represents a significant 
       untapped opportunity — many 
       competitor banks generate 3–5% 
       of revenue from fees alone.

    6. REFUNDS ARE LOW BUT WORTH MONITORING:
       Refunds account for 0.67% (£332,473) 
       across 1,487 transactions — averaging 
       £224 per refund. While small as a 
       percentage, £332K leaving the bank 
       in refunds warrants monitoring to 
       ensure refund rates are not growing 
       over time.

    7. INFLOW VS OUTFLOW IMBALANCE:
       Total Inflow  (Deposit + Refund) = 49.35%
       Total Outflow (all others)       = 50.65%
       The bank is in near-perfect balance 
       between money coming in and going out — 
       a healthy sign. However outflows 
       marginally exceed inflows by 1.3 
       percentage points, worth monitoring 
       on a monthly basis.

Business Recommendations:

    → PROTECT DEPOSIT BASE:
      Deposits at 48.68% are the lifeblood 
      of the bank's transaction volume. 
      Any reduction here directly impacts 
      liquidity. Introduce a premium savings 
      rate for customers maintaining deposits 
      above £10,000 to prevent switching 
      to competitor banks.

    → MONETISE TRANSFER VOLUME:
      £13.3M in transfers at 26.8% represents 
      a significant monetisation opportunity. 
      Introduce tiered transfer fees — free 
      for transfers under £500, small fee 
      for transfers above £5,000. Even a 
      0.1% fee on large transfers would 
      generate meaningful additional revenue.

    → GROW STANDING ORDER REVENUE:
      Standing Orders have the highest average 
      value (£1,497) after deposits. Target 
      customers who pay rent manually each 
      month — convert them to Standing Orders. 
      Each conversion adds predictable 
      recurring transaction volume.

    → REVIEW FEE STRUCTURE:
      Fee income at 0.04% (£19,086) is 
      far below industry standard of 3–5%. 
      Conduct a full fee structure review — 
      introduce account maintenance fees 
      for Basic segment, premium card 
      annual fees, and foreign transaction 
      charges. Conservative estimate: 
      a revised fee structure could add 
      £500,000–£800,000 annually.

    → MONITOR OUTFLOW TREND:
      Outflows currently exceed inflows 
      by 1.3 percentage points. While 
      currently healthy, this ratio should 
      be tracked monthly. If outflows 
      exceed inflows by more than 5% 
      for two consecutive months — 
      trigger a liquidity review.

Author: Amaka Ibeh
Date:   March 2026
*/

WITH TotalRevenue AS (
    SELECT SUM(ABS(Amount)) AS GrandTotal
    FROM Transactions
)
SELECT 
    CASE 
        WHEN t.TransactionType IN ('Deposit', 'Refund') 
        THEN 'Inflow'
        ELSE 'Outflow'
    END                                         AS RevenueCategory,
    t.TransactionType,
    COUNT(t.TransactionID)                      AS TransactionCount,
    ROUND(SUM(ABS(t.Amount)), 2)                AS TotalAmount,
    ROUND(AVG(ABS(t.Amount)), 2)                AS AvgAmount,
    ROUND(SUM(ABS(t.Amount)) * 100.0 
          / tr.GrandTotal, 2)                   AS PctOfTotal
FROM Transactions AS t
CROSS JOIN TotalRevenue AS tr
GROUP BY 
    t.TransactionType,
    tr.GrandTotal
ORDER BY PctOfTotal DESC;