/*
Question 2: What is the monthly transaction 
            volume and total amount for 2023?

Business Context:
    Identifies seasonal revenue patterns to 
    support budget planning, staffing decisions,
    and promotional campaign timing.

Skills Demonstrated:
    WHERE, GROUP BY, SUM, COUNT, ROUND,
    CASE WHEN, ABS, ORDER BY, date filtering

Results:
    Month  | Volume | Inflow     | Outflow    | Net
    ─────────────────────────────────────────────────
    Jan    | 1,187  | £794,096   | £382,192   | £411,903
    Feb    | 1,034  | £634,920   | £301,564   | £333,355
    Mar    | 1,221  | £694,145   | £419,393   | £274,751
    Apr    | 1,139  | £806,162   | £435,079   | £371,082
    May    | 1,160  | £806,931   | £428,660   | £378,270
    Jun    | 1,163  | £628,603   | £494,366   | £134,236
    Jul    | 1,233  | £856,637   | £435,017   | £421,619
    Aug    | 1,162  | £835,989   | £410,426   | £425,563
    Sep    | 1,210  | £899,640   | £474,440   | £425,199
    Oct    | 1,205  | £775,667   | £440,158   | £335,509
    Nov    | 1,193  | £679,963   | £482,410   | £197,552
    Dec    | 1,125  | £723,740   | £484,615   | £239,125

Key Findings:

    1. SEASONAL SPENDING PEAK — November and 
       December record the highest outflows 
       (£482,410 and £484,615) confirming a 
       clear year-end spending surge driven by 
       Christmas and holiday purchases.

    2. LOWEST NET MONTH — November has the 
       lowest net amount (£197,552) despite 
       high outflow — meaning customers are 
       spending heavily but receiving less 
       inflow, putting pressure on balances.

    3. TRANSACTION VOLUME PEAK — July records 
       the highest transaction count (1,233) 
       suggesting summer spending activity 
       (travel, leisure, retail) drives 
       frequency even if not total value.

    4. QUIETEST MONTH — February has the lowest 
       transaction volume (1,034) and one of 
       the lowest outflows — a consistent 
       post-Christmas quiet period typical 
       in retail banking.

    5. HIGHEST INFLOW — September (£899,640) 
       and July (£856,637) record the largest 
       inflows — likely salary deposits and 
       investment returns arriving in these 
       months.

    6. NET AMOUNT TREND — Net amount drops 
       sharply in June (£134,236) and again 
       in November (£197,552) — two months 
       where outflow nearly catches up to 
       inflow, signalling potential liquidity 
       pressure for lower-balance segments.

Business Recommendations:

    → STAFFING: Increase branch and call centre 
                capacity in November, December, 
                and July to handle peak 
                transaction volumes.

    → CAMPAIGNS: Launch savings and deposit 
                 campaigns in January and 
                 February to capture post-
                 Christmas inflow and rebuild 
                 customer balances.

    → RISK:     Monitor Basic and Student 
                segments closely in November 
                and June when net amounts are 
                lowest — overdraft and missed 
                payment risk is highest 
                in these months.

    → PRODUCTS: Promote Christmas savings 
                accounts in Q3 (July–September) 
                when inflows are highest — 
                customers have capacity to save 
                before the spending surge.

Author: Amaka Ibeh
Date:   March 2026

*/

SELECT 
    Year,
    Month,
    COUNT(TransactionID)                              AS TransVolume,
    ROUND(SUM(CASE WHEN Amount > 0 
              THEN Amount ELSE 0 END), 2)             AS TotalInflow,
    ROUND(ABS(SUM(CASE WHEN Amount < 0 
              THEN Amount ELSE 0 END)), 2)            AS TotalOutflow,
    ROUND(SUM(Amount), 2)                             AS NetAmount,
    ROUND(AVG(ABS(Amount)), 2)                        AS AvgTransactionAmount
FROM Transactions
WHERE Year = 2023
GROUP BY Year, Month
ORDER BY Month ASC;


          
          
         