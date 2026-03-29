/*
Question 3: Which top 10 merchants do customers 
            spend the most money with?

Business Context:
    Identifies the most popular merchants by 
    total customer spend — supporting decisions 
    around rewards programmes, merchant 
    partnerships, and customer spending habits.

Skills Demonstrated:
    TOP, WHERE, GROUP BY, SUM, COUNT,
    ABS, ROUND, ORDER BY, NULL filtering

Results:
    Merchant       | Transactions | Total Spend | Avg Spend
    ────────────────────────────────────────────────────────
    Saturn         |     454      | £421,774    | £929
    Apple Store    |     471      | £416,412    | £884
    MediaMarkt     |     478      | £393,738    | £824
    Amazon DE      |     455      | £369,479    | £812
    OBI            |     470      | £285,767    | £608
    Hornbach       |     473      | £282,578    | £597
    IKEA           |     485      | £279,218    | £576
    Bauhaus        |     482      | £272,109    | £565
    Flixbus        |     453      | £148,418    | £328
    Deutsche Bahn  |     465      | £147,385    | £317

Key Findings:

    1. ELECTRONICS DOMINATE TOTAL SPEND — 
       The top 4 merchants by total spend are 
       all electronics or online retail 
       (Saturn £421K, Apple Store £416K, 
       MediaMarkt £394K, Amazon DE £369K) — 
       together accounting for £1.6M in 
       customer spend. Electronics is clearly 
       the highest-value purchase category.

    2. HIGH VALUE PER TRANSACTION — Saturn and 
       Apple Store have the highest average 
       spend per transaction (£929 and £884) 
       despite not having the most transactions. 
       Customers make fewer but larger purchases 
       — typical of electronics buying behaviour.

    3. HOME IMPROVEMENT CLUSTER — OBI, Hornbach, 
       IKEA and Bauhaus appear together in 
       positions 5–8, collectively generating 
       £1.1M in spend across ~1,900 transactions. 
       This signals a strong home improvement 
       customer segment worth targeting.

    4. TRANSPORT MERCHANTS LOWEST VALUE — 
       Flixbus (£328 avg) and Deutsche Bahn 
       (£317 avg) have the lowest average spend 
       but consistent transaction volumes (~450 
       each) — high frequency, low value 
       transactions typical of travel spending.

    5. TRANSACTION VOLUME IS CONSISTENT — 
       All top 10 merchants show similar 
       transaction counts (453–485) suggesting 
       no single merchant dominates by frequency 
       — the differentiation comes entirely 
       from spend value per transaction.

Business Recommendations:

    → PARTNERSHIP PRIORITY: Approach Saturn, 
      Apple Store, and MediaMarkt first for 
      co-branded card partnerships. These 
      merchants generate the highest spend 
      and would benefit most from cashback 
      or instalment payment offers linked 
      to our cards.

    → REWARDS PROGRAMME: Introduce a tiered 
      cashback structure — higher cashback 
      at electronics merchants (1.5%) and 
      home improvement stores (1.0%) to 
      incentivise card usage where customers 
      already spend the most.

    → HOME IMPROVEMENT SEGMENT: The OBI, 
      Hornbach, IKEA, Bauhaus cluster suggests 
      a distinct homeowner customer segment. 
      Target these customers with home 
      improvement loan products and 
      flexible payment plans.

    → TRANSPORT LOYALTY: Flixbus and Deutsche 
      Bahn customers travel frequently. 
      Introduce a travel cashback tier to 
      capture more of their routine 
      transport spending on our cards.

Author: Amaka Ibeh
Date:   March 2026

*/

SELECT TOP 10
    Merchant,
    COUNT(TransactionID)            AS TransactionCount,
    ROUND(SUM(ABS(Amount)), 2)      AS TotalSpend,
    ROUND(AVG(ABS(Amount)), 2)      AS AvgSpend
FROM Transactions
WHERE TransactionType = 'Purchase'
AND Merchant IS NOT NULL
GROUP BY Merchant
ORDER BY TotalSpend DESC;
