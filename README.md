# German Banking SQL Analysis 

## Business Problem
Analysis of customer behaviour, transaction 
patterns, and credit risk across a German 
retail bank with 5,000 customers and 
50,000 transactions across 7 related tables.

## Database Schema
7 tables connected by foreign keys:
- Branches → Employees
- Branches → Customers → Accounts → Transactions
- Customers → Loans
- Customers → CreditCards

## Tools Used
- Microsoft SQL Server 2022
- SQL Server Management Studio (SSMS)
- GitHub

## Tables
| Table | Rows | Description |
|-------|------|-------------|
| Customers | 5,000 | Demographics and segments |
| Accounts | 6,985 | Account types and balances |
| Transactions | 50,000 | All financial transactions |
| Loans | 2,558 | Loan types and default status |
| Credit Cards | 3,079 | Card limits and utilisation |
| Employees | 200 | Staff and branch assignments |
| Branches | 10 | German branch locations |

## Business Questions Answered

| # | Question | Skills |
|---|----------|--------|
| 1 | Which customer segment has highest balance? | JOIN, GROUP BY, AVG |
| 2 | Monthly transaction trend 2023 | WHERE, CASE WHEN, date filter |
| 3 | Top 10 merchants by spend | TOP, ABS, ORDER BY |
| 4 | Loan default rate by type | CTE, CASE WHEN, NULLIF |
| 5 | Branches with most dormant accounts | JOIN, Window SUM() OVER() |
| 6 | High risk customers | 3-table JOIN, RiskScore |
| 7 | Revenue % by transaction type | CTE, CROSS JOIN, % calc |
| 8 | Month-on-month churn signals | LAG(), PARTITION BY |
| 9 | Top customers per city | DENSE_RANK(), PARTITION BY |
| 10 | Cohort retention analysis | 4 CTEs, DATEDIFF, HAVING |

## Key Findings
- Premium segment holds £62.7M in deposits 
  despite being only 7% of customers
- Student loans have 15.5% default rate — 
  highest of all loan types
- Retention was 100% until Q4 2020 — 
  then declined to 69% by Q2 2023
- Munich branch has disproportionate 
  student credit risk concentration
- November and December show highest 
  outflows — peak spending season

## How to Run
1. Create database: 
   CREATE DATABASE GermanBankingDB;
2. Run schema: queries/00_create_tables.sql
3. Import CSVs via SSMS Import Flat File
   in order: Branches → Employees → 
   Customers → Accounts → Loans → 
   CreditCards → Transactions
4. Run queries 01–10 in order

## Data Note
Synthetic dataset generated with realistic 
business logic reflecting German retail 
banking patterns. Segment distributions, 
default rates, and retention curves are 
calibrated to real-world benchmarks.
=======

**Part of:** [Data Analytics Portfolio](https://github.com/IbehAmaka) by Amaka Ibeh  
**Companion project:** The AI narrative and automation pipeline for this dashboard lives here:  
→ [AI-Powered Sales Pipeline Intelligence System](https://github.com/IbehAmaka/AI-powered-sales-pipeline-intelligence-system)  
**Other projects:** [Starbucks Climate Risk](https://github.com/IbehAmaka/starbucks-climate-risk-analysis) · [German Banking SQL](https://github.com/IbehAmaka/german-banking-sql-analysis)
