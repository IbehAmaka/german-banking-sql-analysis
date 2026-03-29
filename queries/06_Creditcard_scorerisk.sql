
/*

Question 6: Which customers are high risk 
            (high credit card utilisation 
            AND missed loan payments)?

Business Context:
    Identifies customers showing two simultaneous 
    financial stress signals — high card 
    utilisation and missed loan payments. 
    These customers need urgent intervention 
    before stress escalates to full default.
    Early intervention saves the bank the 
    full outstanding loan amount per customer.

Skills Demonstrated:
    CTE, INNER JOIN (3 tables), WHERE multiple 
    conditions, CONCAT, ROUND, 
    calculated RiskScore column, ORDER BY

Results Summary (Top 20 High Risk Customers):
    Highest RiskScore:  Gareth Osborne  12.94
                        Yvonne Porter   12.83
                        Mandy Lane      12.80
    Lowest RiskScore:   Duncan Wood      5.94
    Segments present:   Student (~55%)
                        Basic   (~35%)
                        Standard (~10%)
    Cities present:     Munich, Leipzig, Hamburg,
                        Frankfurt, Dresden, Cologne,
                        Berlin

Key Findings:

    1. TOP 3 CUSTOMERS IN SEVERE DISTRESS:
       Gareth Osborne (12.94), Yvonne Porter 
       (12.83), and Mandy Lane (12.80) have 
       RiskScores more than 2x higher than 
       the bottom of the list (Duncan Wood 
       5.94). All three have 11–12 missed 
       payments — equivalent to a full year 
       of non-payment. These are not early 
       warning cases — they are active 
       financial emergencies requiring 
       immediate bank intervention.

    2. STUDENTS DISPROPORTIONATELY HIGH RISK:
       Students represent approximately 55% 
       of the top 20 high risk customers 
       despite being only 10% of the total 
       customer base — making a Student 
       customer 5x more likely to appear 
       on this list than their population 
       share would predict. Limited full-time 
       income combined with high card 
       reliance and student loan obligations 
       creates a compounding financial 
       stress profile unique to this segment.

    3. 12 MISSED PAYMENTS — SEVERITY IS EXTREME:
       The top 4 customers (Gareth Osborne, 
       Yvonne Porter, Mandy Lane, Raymond Grant) 
       all have 11–12 missed payments. At 
       monthly repayment frequency this means 
       these customers have not made a single 
       payment in nearly a full year. Standard 
       bank policy would typically trigger 
       default proceedings at 3–6 missed 
       payments — these cases are severely 
       overdue for escalation.

    4. LOAN TYPE DISTRIBUTION OF HIGH RISK:
       Among the top 20 high risk customers:
       Student loans    → ~40% of cases
       Personal loans   → ~25% of cases
       Car loans        → ~20% of cases
       Business loans   → ~10% of cases
       Home Improvement →  ~5% of cases
       Unsecured lending (Student + Personal) 
       drives 65% of high risk cases — 
       consistent with Q4 findings where 
       Student (15.5%) and Personal (13.7%) 
       had the highest default rates.

    5. BASIC SEGMENT — LARGEST FINANCIAL 
       EXPOSURE PER CUSTOMER:
       Despite appearing less frequently than 
       Students, Basic segment customers carry 
       significantly larger individual loan 
       amounts — Garry McKenzie (Business 
       £83,652), Debra Webb (Business £21,988), 
       Daniel Ward (Car £58,615). Basic customers 
       have both high utilisation (92–95%) AND 
       large outstanding balances — the bank's 
       largest individual loss exposure sits 
       in this segment, not in Student.

    6. BUSINESS LOANS — DOUBLE EXPOSURE RISK:
       Debra Webb carries a £21,988 Business 
       loan with 94.8% card utilisation and 
       10 missed payments. Garry McKenzie 
       carries £83,652 with 92.9% utilisation 
       and 10 missed payments. Business loan 
       customers show both the largest loan 
       amounts AND near-maximum card utilisation 
       simultaneously — the bank faces loss 
       on two products at once for these 
       customers.

    7. MUNICH — GEOGRAPHIC CONCENTRATION RISK:
       Munich accounts for 5 of 8 Student 
       high risk customers (60%) with combined 
       debt of approximately £80,900 — nearly 
       4x higher than Berlin (next closest city). 
       This geographic clustering strongly 
       suggests a local university population 
       is driving disproportionate Student 
       lending risk specifically at the 
       Munich branch.

    8. CARD UTILISATION IS NEAR MAXIMUM:
       The top 20 customers range from 
       80.5% to 94.8% utilisation — meaning 
       every customer on this list is using 
       between 80 and 95 cents of every £1 
       of available credit. This leaves 
       virtually no financial buffer for 
       unexpected expenses, making payment 
       default increasingly inevitable 
       without intervention.

Business Recommendations:

    → TIER 1 — IMMEDIATE ESCALATION 
      (RiskScore > 10, this week):
      Contact Gareth Osborne, Yvonne Porter, 
      Mandy Lane, and Raymond Grant within 
      2 business days. With 11–12 missed 
      payments these customers require 
      formal debt restructuring conversations, 
      not standard reminder calls. Assign 
      a senior relationship manager to 
      each. Document all contact attempts 
      for regulatory compliance.

    → TIER 2 — URGENT INTERVENTION 
      (RiskScore 7–10, within 2 weeks):
      The middle 10 customers on the list 
      (scores 7–10) are approaching the 
      same severity. Offer each a structured 
      repayment plan — consolidate card 
      debt and loan into a single lower 
      interest product with fixed monthly 
      payments. This reduces missed payment 
      risk while keeping the customer 
      relationship intact.

    → TIER 3 — EARLY WARNING MONITORING 
      (RiskScore 5–7, monthly review):
      Bottom 6 customers (scores 5–7) 
      including Duncan Wood (5.94) are 
      showing early stress signals. Add 
      to automated monthly monitoring 
      dashboard. Send proactive financial 
      health check communications — 
      budgeting tools, payment reminder 
      SMS, overdraft alerts.

    → STUDENT CREDIT POLICY OVERHAUL:
      Students represent 55% of high risk 
      cases despite 10% of customer base. 
      Recommend three immediate policy changes:
      1. Cap student credit card limit at 
         £800 without proof of part-time income
      2. Require guarantor for student loans 
         above £10,000
      3. Implement automatic payment holiday 
         notifications at 2 missed payments 
         before escalating to collections

    → MUNICH BRANCH INTERVENTION:
      Brief Munich branch manager immediately 
      on the £80,900 student risk concentration. 
      Conduct a full review of all Student 
      credit card and loan approvals in the 
      last 24 months at this branch. Consider 
      temporarily tightening Student credit 
      approval criteria at Munich until 
      root cause is identified.

    → BUSINESS LOAN DOUBLE EXPOSURE PROTOCOL:
      Any customer holding both a Business 
      loan above £20,000 AND credit card 
      utilisation above 75% should trigger 
      an automatic dual-product review. 
      Garry McKenzie (£83,652 loan + 92.9% 
      utilisation) represents the bank's 
      single largest combined exposure on 
      this list. Assign dedicated monitoring.

    → PRODUCT INTERVENTION — BALANCE TRANSFER:
      Offer all 20 customers a balance 
      transfer from their credit card to 
      a lower interest consolidation loan. 
      Converting revolving credit card debt 
      (high interest) to structured loan 
      repayment (lower interest, fixed term) 
      reduces monthly payment pressure and 
      improves repayment likelihood for 
      both the customer and the bank.

    → POLICY UPDATE — EARLY DEFAULT TRIGGERS:
      Current data shows customers reaching 
      12 missed payments without apparent 
      escalation. Recommend implementing 
      automatic escalation triggers at:
      3 missed payments  → automated alert
      6 missed payments  → relationship 
                           manager contact
      9 missed payments  → formal restructuring
      12 missed payments → legal review
      This prevents future cases reaching 
      the severity seen in this analysis.

Author: Amaka Ibeh
Date:   March 2026

*/

WITH HighRiskCustomers AS (
    SELECT DISTINCT
        c.CustomerID,
        CONCAT(c.FirstName, ' ', c.LastName)    AS CustomerName,
        c.City,
        c.Segment,
        cr.UtilisationRate,
        cr.CreditLimit,
        cr.OutstandingBalance                   AS CardOutstanding,
        l.LoanType,
        l.MissedPayments,
        l.LoanAmount,
        ROUND((cr.UtilisationRate / 100.0) 
              + l.MissedPayments, 2)            AS RiskScore
    FROM Customers AS c
    INNER JOIN credit_cards AS cr 
        ON c.CustomerID = cr.CustomerID
    INNER JOIN Loans AS l 
        ON c.CustomerID = l.CustomerID
    WHERE cr.UtilisationRate > 80
    AND l.MissedPayments >= 1
    AND cr.Status = 'Active'
)
SELECT TOP 20
    CustomerName,
    City,
    Segment,
    UtilisationRate,
    CreditLimit,
    CardOutstanding,
    LoanType,
    MissedPayments,
    LoanAmount,
    RiskScore
FROM HighRiskCustomers
ORDER BY RiskScore DESC;








