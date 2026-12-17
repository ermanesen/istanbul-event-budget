-- SQLite | ECB reference rates, TRY per EUR
CREATE TABLE rates(day TEXT PRIMARY KEY, eur_try REAL NOT NULL);
INSERT INTO rates VALUES
 ('2025-01-02',36.4523), ('2025-03-03',38.1487),
 ('2025-05-02',43.7476), ('2025-06-02',44.7505);

-- Fictional payments for an international policy forum in Istanbul
CREATE TABLE payments(item TEXT PRIMARY KEY, due TEXT REFERENCES rates(day), eur INTEGER);
INSERT INTO payments VALUES
 ('Flights','2025-03-03',3200),
 ('Hotel deposit','2025-03-03',1200),
 ('Interpreting','2025-05-02',1600),
 ('Hotel balance','2025-06-02',2800),
 ('Speaker fees','2025-06-02',1200);

CREATE VIEW costs AS
SELECT item, due, eur, eur * plan.eur_try AS budget,
       eur * pay.eur_try AS cost
FROM payments
JOIN rates AS pay ON due = pay.day
JOIN rates AS plan ON plan.day = '2025-01-02';

-- Which expense explains the biggest gap?
SELECT item, ROUND(cost-budget,2) AS gap_try
FROM costs ORDER BY gap_try DESC;

-- Would a 10% reserve cover the difference?
SELECT ROUND(SUM(budget),2) AS budget_try, ROUND(SUM(cost),2) AS cost_try,
       ROUND(100*(SUM(cost)/SUM(budget)-1),2) AS gap_pct,
       ROUND(SUM(cost)-1.10*SUM(budget),2) AS shortfall_try
FROM costs;
