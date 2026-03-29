/*
Question 8: Which customers show the largest 
            month-on-month spending drop 
            and what does their balance 
            tell us about churn risk?

Business Context:
    Identifies customers whose spending dropped 
    more than 50% month-on-month — a leading 
    indicator of churn. Balance is added to 
    distinguish genuine churn risk from 
    seasonal or life-stage spending changes, 
    enabling the bank to prioritise the right 
    intervention for each customer type.

Skills Demonstrated:
    CTE (multiple), LAG() Window Function,
    PARTITION BY, INNER JOIN (3 tables),
    DATEFROMPARTS, NULLIF, 
    MoM % change calculation,
    OVER() clause, ORDER BY

Results (Top 20 customers with >50% MoM drop):
    Highest drop: Gregory Davison  -100% 
                  (Premium, Cologne, £91,358 balance)
    Lowest drop:  Mohammad Savage  -99.8%
                  (Premium, Frankfurt, £142,009 balance)
    All 20 customers show -99.8% to -100% drop
    Segments: Business (~55%), Premium (~25%), 
              Senior (~10%), Basic (~5%), 
              Standard (~5%)

Key Findings:

    1. HIGH BALANCE — LOW ACTIVITY (WEALTH 
       MANAGEMENT OPPORTUNITY):
       Gregory Davison (Premium, £91,358 balance) 
       spent £20,615 in July then only £7.72 in 
       August — a -100% drop. Caroline Smith 
       (Business, £88,191), Dominic Reed 
       (Business, £78,905), and Mohammad Savage 
       (Premium, £142,009) show the same pattern. 
       These customers have significant wealth 
       sitting idle in the bank. A -99% spending 
       drop with a high balance does NOT signal 
       churn — it signals a life milestone 
       (home purchase, business investment, 
       retirement transition). This is a wealth 
       management opportunity, not a retention 
       emergency.

    2. LOW BALANCE — LOW ACTIVITY 
       (GENUINE CHURN RISK):
       Ian Hughes (Basic, £2,485 balance) dropped 
       from £4,373 monthly spend to £7.24 — a 
       -99.9% collapse. With only £2,485 remaining 
       and near-zero spending activity, Ian has 
       almost certainly moved his primary paycheck 
       deposit to a competitor bank. He is 
       effectively gone. Brandon Lloyd (Premium, 
       £3.25 monthly spend, low balance) and 
       Louise May (Student, £1.71 monthly spend) 
       show the same profile. Low balance + low 
       activity = primary banking relationship 
       already lost.

    3. BUSINESS SEGMENT DOMINATES DROPPERS 
       BUT CONTEXT MATTERS:
       Business customers represent approximately 
       55% of the top 20 spending droppers. 
       However, Business spending is inherently 
       seasonal — a -99% drop after a busy 
       trading period is normal behaviour, 
       not a churn signal. The bank should 
       NOT treat Business segment droppers 
       the same as Personal segment droppers. 
       A Business customer with high balance 
       after a spending drop is likely between 
       projects — a Personal customer with 
       low balance after a spending drop 
       has likely left.

    4. SENIOR SEGMENT — MOST CONCERNING DROPS:
       Clifford Cameron (Senior, Dresden) dropped 
       from £12,472 monthly spend to £15.65 — 
       a behavioural shift of this magnitude 
       in a Senior customer almost always 
       signals a major life circumstance change 
       (health issue, bereavement, care home 
       transition) or a deliberate switch to 
       a competitor. Elliott Rose (Senior, 
       Dresden, £33,612 balance) shows the 
       same pattern. Senior customers who 
       stop spending suddenly are at high 
       risk of account closure — and their 
       balances make them extremely valuable 
       to retain.

    5. ALL DROPS ARE -99% TO -100% — 
       THRESHOLD EFFECT:
       Every customer on this list shows 
       a drop between -99.8% and -100% — 
       no customer shows a moderate drop 
       of -50% to -80%. This suggests the 
       WHERE MoMGrowthPct < -50 filter 
       is capturing customers who made 
       ONE or TWO transactions in a month 
       then went completely silent the next. 
       These are not gradual decliners — 
       they are sudden stoppers. Sudden 
       stops are more urgent than gradual 
       declines and require immediate 
       outreach within 30 days.

Business Recommendations:

    → HIGH BALANCE DROPPERS — WEALTH 
      MANAGEMENT CALL (within 2 weeks):
      Contact Gregory Davison, Mohammad Savage, 
      Caroline Smith, and Dominic Reed with a 
      personalised wealth management offer. 
      Frame it as: "We noticed your account 
      balance has grown significantly — 
      our advisor would love to help you 
      put that money to work." Move idle 
      balances into fixed deposits, ISAs, 
      or investment accounts before a 
      competitor does.

    → LOW BALANCE DROPPERS — RETENTION 
      CAMPAIGN (within 1 week):
      Ian Hughes, Brandon Lloyd, and Louise May 
      have near-zero balances and near-zero 
      spending — primary banking relationship 
      is likely already lost. Immediate 
      outreach with a re-engagement incentive: 
      fee waiver, cashback offer, or bonus 
      interest rate on new deposits. Cost of 
      re-acquisition is significantly lower 
      than acquiring a new customer.

    → SENIOR DROPPERS — PERSONAL OUTREACH 
      (priority, within 5 days):
      Clifford Cameron and Elliott Rose require 
      a personal phone call — not an automated 
      email. Senior customers who stop spending 
      suddenly often have circumstances that 
      require human sensitivity. A relationship 
      manager call serves both retention and 
      duty of care obligations.

    → BUSINESS SEGMENT — SEASONAL MONITORING:
      Do not trigger retention campaigns for 
      Business customers based on a single 
      month spending drop. Instead implement 
      a 3-month rolling average threshold — 
      only flag Business customers whose 
      3-month average drops more than 60% 
      from their 6-month average. This 
      eliminates seasonal noise and focuses 
      on genuine disengagement.

    → BANK-WIDE EARLY WARNING SYSTEM:
      Build a monthly automated query using 
      this LAG() logic to flag all customers 
      with >50% MoM spending drop. Combine 
      with balance data to auto-segment into 
      three buckets:
      High balance → Wealth management team
      Low balance  → Retention team
      Senior       → Relationship manager
      This converts a reactive analysis into 
      a proactive monthly monitoring system.

Author: Amaka Ibeh
Date:   March 2026
*/


WITH CustomerTransactionCounts AS (
    SELECT 
        c.City,
        c.CustomerID,
        CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
        COUNT(t.TransactionID) AS TransactionVolume,
        -- Create a rank (1, 2, 3) for each city based on volume
        DENSE_RANK() OVER (
            PARTITION BY c.City 
            ORDER BY COUNT(t.TransactionID) DESC
        ) AS CityRank
    FROM Customers AS c
    INNER JOIN Accounts AS a ON c.CustomerID = a.CustomerID
    INNER JOIN Transactions AS t ON a.AccountID = t.AccountID
    GROUP BY 
        c.City, 
        c.CustomerID, 
        c.FirstName, 
        c.LastName
)
SELECT 
    City,
    CustomerName,
    TransactionVolume,
    CityRank
FROM CustomerTransactionCounts
WHERE CityRank <= 3
ORDER BY City, CityRank;
