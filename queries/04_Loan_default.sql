/*

Question 4: What is the loan default rate 
            by loan type?

Business Context:
    Helps the risk team identify which loan 
    types carry the highest default risk — 
    supporting decisions on credit criteria,
    interest rate pricing, and loan approval 
    thresholds.

Skills Demonstrated:
    CTE, GROUP BY, CASE WHEN, SUM, COUNT,
    NULLIF, ROUND, OutstandingBalance analysis

Results:
    Loan Type        | Loans | Defaults | Rate% | Outstanding£
    ─────────────────────────────────────────────────────────
    Mortgage         |  446  |    34    |  9.8% | £6,919,404
    Business         |  461  |    51    | 11.0% | £4,966,923
    Car              |  352  |    44    | 12.5% | £1,549,069
    Personal         |  526  |    72    | 13.7% | £1,072,309
    Student          |  476  |    74    | 15.5% | £896,089
    Home Improvement |  297  |    28    |  9.4% | £265,510

Key Findings:

    1. STUDENT LOANS — HIGHEST RISK, LOWEST 
       EXPOSURE: Student loans have the highest 
       default rate by count (15.5%) yet the 
       second lowest defaulted outstanding 
       (£896,089). This means defaults happen 
       frequently but involve smaller amounts — 
       high probability risk, lower severity risk.

    2. MORTGAGE — LOWEST RATE, HIGHEST EXPOSURE: 
       Mortgage has the lowest default rate 
       (9.8%) but the highest defaulted 
       outstanding at £6,919,404 — 7.7x more 
       than Student loans. One mortgage default 
       costs the bank more than 7 student loan 
       defaults combined.

    3. PERSONAL LOANS — HIGH FREQUENCY RISK: 
       With 526 loans disbursed (highest volume) 
       and 72 defaults at 13.7%, Personal loans 
       represent the highest volume of unsecured 
       lending risk. No collateral means recovery 
       is difficult when defaults occur.

    4. CAR LOANS — HIDDEN RISK: Despite being 
       asset-backed (the car is collateral), 
       Car loans have a 12.5% default rate — 
       higher than Business loans (11.0%). 
       Vehicle depreciation means collateral 
       value may not cover outstanding balance 
       at time of default.

    5. HOME IMPROVEMENT SAFEST: Lowest default 
       rate (9.4%) and lowest defaulted 
       outstanding (£265,510) — this is the 
       bank's lowest-risk loan product 
       and could support more aggressive 
       growth in this category.

Business Recommendations:

    → STUDENT LOANS: Introduce an income 
      verification threshold before approval. 
      15.5% default rate signals current 
      criteria are too loose. Consider 
      capping student loan amounts at 
      £15,000 without a guarantor.

    → MORTGAGE MONITORING: Despite low default 
      rate, £6.9M in defaulted outstanding 
      demands early warning triggers — flag 
      any mortgage with 2+ missed payments 
      for immediate relationship manager 
      review before it becomes a full default.

    → PERSONAL LOANS: Require credit score 
      minimum of 600 for unsecured personal 
      loans. Basic and Student segments 
      (credit scores 320–600) are driving 
      the 13.7% default rate.

    → HOME IMPROVEMENT: Lowest risk product 
      at 9.4% default rate. Consider 
      increasing marketing spend and 
      approval limits here — growth 
      opportunity with manageable risk.

    → RECOVERY PLANS: Prioritise mortgage 
      recovery first (£6.9M at stake), 
      then Business (£4.9M), then Personal 
      (£1.0M). Assign dedicated recovery 
      officers to mortgage defaulters 
      given the amounts involved.

Author: Amaka Ibeh
Date:   March 2026

*/

WITH LoanMetrics AS (
    SELECT 
        LoanType,
        COUNT(LoanID)                               AS TotalLoans,

        -- Count of defaulted loans
        SUM(CASE WHEN Status = 'Defaulted' 
            THEN 1 ELSE 0 END)                      AS DefaultedCount,

        -- Total outstanding balance across all loans
        SUM(OutstandingBalance)                     AS TotalOutstanding,

        -- Outstanding balance only for defaulted loans
        SUM(CASE WHEN Status = 'Defaulted' 
            THEN OutstandingBalance 
            ELSE 0 END)                             AS DefaultedOutstanding
    FROM Loans
    GROUP BY LoanType
)
SELECT 
    LoanType,
    TotalLoans,
    DefaultedCount,

    -- How often defaults happen (by count)
    ROUND(DefaultedCount * 100.0 
          / NULLIF(TotalLoans, 0), 1)               AS DefaultRateByCount,

    -- How much current debt is at risk (by value)
    ROUND(DefaultedOutstanding * 100.0 
          / NULLIF(TotalOutstanding, 0), 1)         AS DefaultRateByOutstanding,

    -- Actual £ amount at risk right now
    ROUND(DefaultedOutstanding, 2)                  AS DefaultedOutstanding
FROM LoanMetrics
ORDER BY DefaultedOutstanding DESC;

