/*
Question 5: Which branches have the highest 
            number of dormant accounts?

Business Context:
    Helps the operations team identify which 
    branches need targeted reactivation 
    campaigns to recover inactive customers 
    and protect the deposit base.

Skills Demonstrated:
    INNER JOIN, WHERE, GROUP BY, COUNT,
    ORDER BY, Window Function SUM() OVER()

Results:
    Branch    | City       | Staff | Dormant | % Total
    ────────────────────────────────────────────────────
    BR008     | Leipzig    |  11   |   60    | 12.0%
    BR009     | Dresden    |   7   |   53    | 10.6%
    BR005     | Cologne    |  11   |   53    | 10.6%
    BR006     | Stuttgart  |  12   |   52    | 10.4%
    BR004     | Frankfurt  |  24   |   51    | 10.2%
    BR010     | Nuremberg  |  15   |   50    | 10.0%
    BR001     | Berlin     |  30   |   49    |  9.8%
    BR003     | Hamburg    |  14   |   46    |  9.2%
    BR002     | Munich     |  20   |   44    |  8.8%
    BR007     | Düsseldorf |  17   |   44    |  8.8%

Key Findings:

    1. LEIPZIG IS THE HIGHEST RISK BRANCH:
       Leipzig has 60 dormant accounts — 36% 
       more than Munich and Düsseldorf (44 each)
       — despite having only 11 employees. 
       This is the most understaffed branch 
       relative to its dormancy problem.

    2. SMALL BRANCHES DISPROPORTIONATELY 
       AFFECTED: Leipzig (11 staff, 60 dormant) 
       and Dresden (7 staff, 53 dormant) have 
       the worst dormant-to-employee ratios:
       Leipzig  = 5.5 dormant accounts per employee
       Dresden  = 7.6 dormant accounts per employee
       Berlin   = 1.6 dormant accounts per employee
       Dresden's ratio is 4.7x worse than Berlin's
       — staff capacity is clearly a factor here.

    3. LARGE CITIES ARE NOT IMMUNE: Berlin (49), 
       Hamburg (46), and Munich (44) still 
       contribute 27.8% of total dormant accounts 
       combined — meaning reactivation efforts 
       cannot focus only on small branches. 
       Large branches need campaigns too, 
       just with different approaches.

    4. DORMANCY IS SPREAD ACROSS ALL BRANCHES:
       The range is only 12.0% to 8.8% — a 
       3.2 percentage point gap across all 10 
       branches. This suggests dormancy is a 
       bank-wide structural issue, not isolated 
       to specific locations. A systemic 
       customer engagement problem is more 
       likely than a branch-specific one.

    5. EMPLOYEE COUNT DOES NOT EXPLAIN DORMANCY:
       Frankfurt has 24 staff but 51 dormant 
       accounts. Dresden has only 7 staff but 
       53 dormant accounts. The correlation 
       between headcount and dormancy is weak 
       — service quality and customer 
       engagement strategy matter more 
       than branch size.

Business Recommendations:

    → IMMEDIATE ACTION (Leipzig, Dresden):
      Assign a dedicated reactivation officer 
      to both branches. With 7 staff in Dresden 
      managing 53 dormant accounts, current 
      capacity is insufficient. Target: reduce 
      dormancy by 30% within 90 days through 
      personalised outreach calls.

    → REACTIVATION CAMPAIGN DESIGN:
      Offer dormant account holders a 
      3-month fee waiver or bonus interest 
      rate on savings to incentivise 
      reactivation. Prioritise accounts 
      dormant less than 12 months — 
      these are most likely to respond.

    → BANK-WIDE REVIEW:
      The narrow 8.8%–12.0% range across 
      all branches confirms this is a 
      systemic issue. Recommend a bank-wide 
      customer engagement audit — review 
      onboarding experience, product fit, 
      and digital channel adoption across 
      all segments.

    → LARGE BRANCH STRATEGY (Berlin, Munich):
      Despite lower % share, Berlin and Munich 
      contribute 93 dormant accounts combined. 
      Use digital-first reactivation here 
      (email, app notifications) rather than 
      costly one-to-one calls — more efficient 
      at scale.

    → FOLLOW-UP ANALYSIS NEEDED:
      Identify which customer segments 
      (Basic, Student, Standard) drive 
      dormancy per branch. Leipzig may have 
      a high Student concentration — a 
      completely different reactivation 
      strategy would apply.

Author: Amaka Ibeh
Date:   March 2026

*/
