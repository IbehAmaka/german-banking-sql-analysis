/*
================================================
Question 10: Cohort Retention Analysis — 
             What % of customers who joined 
             in each quarter are still active 
             3, 6, 12 and 24 months later?

Business Context:
    Measures long-term customer retention 
    by joining quarter. Identifies whether 
    early cohorts retained better than 
    recent ones — a key metric for assessing 
    customer relationship health and 
    predicting future revenue stability.
    Analysis capped at data end date 
    (June 2024) to avoid misleading 
    retention rates for recent cohorts.

Skills Demonstrated:
    Multiple CTEs (4), LEFT JOIN, CROSS JOIN,
    DATEDIFF, DATEPART, DATEFROMPARTS,
    ISNULL, CASE WHEN, GROUP BY, HAVING,
    Cohort analysis pattern,
    Date boundary handling

Results Summary:
    Cohorts analysed:     22 quarters
    Date range:           Q1 2018 — Q2 2023
    Best retention:       Q1–Q3 2018 — 100% 
                          at all time points
    Worst 24M retention:  Q2 2022 — 72.9%
    First declining cohort: Q4 2020
    Total customers in 
    declining cohorts:    ~1,132 customers
    Estimated lost:       ~155 customers 
                          from 24M dropoff

Key Findings:

    1. PERFECT RETENTION FOR FIRST 2.5 YEARS —
       100% ACROSS ALL TIME POINTS:
       Every cohort from Q1 2018 through 
       Q3 2020 shows 100% retention at 3, 6, 
       12 and 24 months — a remarkable 10 
       consecutive quarters of zero customer 
       loss. This sustained perfect retention 
       suggests the bank's core product 
       offering and onboarding experience 
       during this period was highly effective 
       at building long-term relationships. 
       The Q4 2020 inflection point deserves 
       investigation — what changed in the 
       bank's product, pricing, or market 
       environment at that time?

    2. RETENTION DECLINE BEGINS Q4 2020 — 
       FIRST CRACKS APPEAR AT 24 MONTHS:
       Q4 2020 is the first cohort to show 
       any retention loss — 99.4% at 24 months 
       (down from 100% in all prior cohorts). 
       This is a small drop but signals the 
       start of a structural change. Q1 2021 
       follows at 98.7% at 24 months, Q2 2021 
       at 99.4%, Q3 2021 at 95.9%. The decline 
       accelerates through 2021 — suggesting 
       whatever triggered the drop in Q4 2020 
       was not a one-off event but an ongoing 
       structural issue.

    3. 2022 COHORTS SHOW ALARMING EARLY DROPOUT:
       Q1 2022 retention drops to 85.8% at 
       24 months — a 14.2 percentage point 
       decline from the 100% baseline of 
       pre-2020 cohorts. Q2 2022 falls further 
       to 72.9% at 24 months — the worst 
       retention of any cohort in the entire 
       dataset. This means more than 1 in 4 
       customers who joined in Q2 2022 had 
       stopped transacting within 24 months. 
       The total estimated customer loss 
       across 2022 cohorts is approximately 
       155 customers from a base of ~1,132 
       — a significant retention failure 
       that compounds over time as these 
       customers take their deposits elsewhere.

    4. RECENT COHORTS LOSING CUSTOMERS 
       WITHIN 3–6 MONTHS — ONBOARDING FAILURE:
       Q1 2023 shows 98.5% retention at 3 months 
       and drops to 96.4% at 6 months. Q2 2023 
       drops more sharply — 92.5% at 3 months 
       and 91.4% at 6 months with 12-month 
       retention at only 69%. Customers are 
       now leaving within their first quarter — 
       suggesting the onboarding experience 
       or early product fit is fundamentally 
       broken for recent joiners. A customer 
       who leaves within 3 months has almost 
       certainly never been properly engaged 
       with the bank's core products.

    5. RETENTION DETERIORATION TIMELINE — 
       THREE DISTINCT PHASES:
       The data reveals three clear phases:

       Phase 1 (Q1 2018 — Q3 2020):
       100% retention across all time points.
       Zero customer loss. Strong product-
       market fit.

       Phase 2 (Q4 2020 — Q4 2021):
       Gradual 24-month retention decline 
       from 99.4% to 95.1%. Early warning 
       signs ignored or undetected.

       Phase 3 (Q1 2022 — Q2 2023):
       Accelerating decline — 24-month 
       retention collapses from 85.8% to 
       69%. Early dropout within 3–6 months 
       emerges as a new problem. Structural 
       onboarding or product issue confirmed.

    6. FOLLOW-UP ANALYSIS REQUIRED:
       This cohort analysis identifies WHEN 
       retention declined but not WHY. 
       Recommended follow-up queries:
       → Which segments have the highest 
         dropout rates in 2022–2023 cohorts?
       → Which branches are losing the most 
         customers from recent cohorts?
       → Do customers who drop out close 
         their accounts or just stop 
         transacting?
       → Is the decline driven by one 
         product type (e.g. Basic accounts) 
         or across all segments?

Business Recommendations:

    → IMMEDIATE INVESTIGATION — Q4 2020 
      INFLECTION POINT:
      The perfect retention record breaks 
      precisely at Q4 2020. Conduct a root 
      cause analysis of what changed in 
      Q4 2020 — product changes, fee 
      increases, competitor launches, 
      COVID-19 economic impact, staff 
      changes. Understanding the trigger 
      is essential before any retention 
      fix can work.

    → EMERGENCY ONBOARDING REVIEW 
      FOR 2022–2023 COHORTS:
      Q2 2022 losing 27.1% of customers 
      within 24 months and Q2 2023 losing 
      31% within 12 months confirms a 
      broken onboarding experience. 
      Recommend a full onboarding journey 
      audit — first 90 days experience, 
      product activation rates, digital 
      channel adoption, first transaction 
      completion. Every customer who leaves 
      within 3 months has a near-zero 
      lifetime value and represents a 
      complete acquisition cost write-off.

    → REACTIVATION CAMPAIGN FOR 2022 
      LOST CUSTOMERS:
      Approximately 155 customers from 
      2022 cohorts have stopped transacting. 
      These customers joined relatively 
      recently — they are more likely to 
      respond to reactivation than customers 
      who left years ago. Launch a targeted 
      win-back campaign with a fee waiver 
      or bonus interest offer specifically 
      to accounts opened in 2022 with 
      no transactions in the last 6 months.

    → SEGMENT RETENTION DEEP DIVE:
      Run this same cohort analysis filtered 
      by Segment to identify whether Basic 
      and Student segments (highest risk 
      from Q4 and Q6 analysis) are driving 
      the overall retention decline. If 
      one segment is responsible for most 
      of the dropout, a targeted fix is 
      more cost-effective than a bank-wide 
      campaign.

    → BRANCH PERFORMANCE COHORT ANALYSIS:
      Run this analysis partitioned by 
      BranchID to identify which branches 
      have the worst recent cohort retention. 
      Leipzig and Dresden already showed 
      the highest dormant account rates 
      in Q5 — they are likely contributing 
      disproportionately to 2022–2023 
      cohort dropout as well.

    → MONTHLY COHORT MONITORING:
      This analysis should run monthly 
      as a standing board-level report. 
      Set a retention alert threshold — 
      if any cohort drops below 95% 
      retention at 6 months, trigger 
      an automatic review. Catching 
      the decline at 95% is far cheaper 
      than recovering from 72.9%.

Author: Amaka Ibeh
Date:   March 2026
================================================
*/


WITH MaxDate AS (
    -- CTE 1: Find the last date in the data
    -- so retention is not calculated 
    -- beyond available data
    SELECT MAX(TransactionDate) AS DataEndDate
    FROM Transactions
),
CustomerCohorts AS (
    -- CTE 2: Assign each customer to a 
    -- quarterly cohort based on join date
    SELECT 
        c.CustomerID,
        c.JoinDate,
        c.Segment,
        CONCAT('Q', 
               DATEPART(QUARTER, c.JoinDate),
               '-', 
               YEAR(c.JoinDate))            AS JoinCohort,
        DATEFROMPARTS(
            YEAR(c.JoinDate),
            (DATEPART(QUARTER, c.JoinDate)-1)
            * 3 + 1, 1)                     AS CohortStartDate
    FROM Customers AS c
),
LastActivity AS (
    -- CTE 3: Find the last transaction 
    -- date per customer within data range
    SELECT 
        c.CustomerID,
        MAX(t.TransactionDate)              AS LastTransactionDate
    FROM Customers AS c
    INNER JOIN Accounts AS a 
        ON c.CustomerID = a.CustomerID
    INNER JOIN Transactions AS t 
        ON a.AccountID = t.AccountID
    GROUP BY c.CustomerID
),
CohortActivity AS (
    -- CTE 4: Join cohorts to activity
    -- cap at data end date not today
    SELECT 
        cc.JoinCohort,
        cc.CohortStartDate,
        cc.CustomerID,
        cc.Segment,
        la.LastTransactionDate,
        DATEDIFF(
            MONTH,
            cc.CohortStartDate,
            ISNULL(la.LastTransactionDate,
                   md.DataEndDate))         AS MonthsActive
    FROM CustomerCohorts AS cc
    LEFT JOIN LastActivity AS la 
        ON cc.CustomerID = la.CustomerID
    CROSS JOIN MaxDate AS md
)
SELECT 
    JoinCohort,
    COUNT(CustomerID)                       AS CohortSize,
    ROUND(SUM(CASE WHEN MonthsActive >= 3 
              THEN 1 ELSE 0 END) * 100.0
          / COUNT(CustomerID), 1)           AS Retention_3M,
    ROUND(SUM(CASE WHEN MonthsActive >= 6 
              THEN 1 ELSE 0 END) * 100.0
          / COUNT(CustomerID), 1)           AS Retention_6M,
    ROUND(SUM(CASE WHEN MonthsActive >= 12 
              THEN 1 ELSE 0 END) * 100.0
          / COUNT(CustomerID), 1)           AS Retention_12M,
    ROUND(SUM(CASE WHEN MonthsActive >= 24 
              THEN 1 ELSE 0 END) * 100.0
          / COUNT(CustomerID), 1)           AS Retention_24M
FROM CohortActivity
GROUP BY JoinCohort, CohortStartDate
HAVING DATEDIFF(
    MONTH, 
    CohortStartDate,
    (SELECT DataEndDate FROM MaxDate)) >= 12
ORDER BY CohortStartDate;