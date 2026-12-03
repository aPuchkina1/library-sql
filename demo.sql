\echo 'Доступность до выдачи'
SELECT Title_, Availability FROM LiterarySource ORDER BY ID_;

CALL AddDistributionRecord(1, 1, 1);

\echo 'Открытые выдачи'
SELECT Book_Title, Status FROM CurrentBooksStatus ORDER BY Distribution_ID;

\echo 'Просрочки и начисление'
SELECT Title_, Issue_Date, calculate_penalty(ID_) AS Penalty
FROM OverdueAndDebtors ORDER BY ID_;

SELECT ID_ AS loan_id FROM Distribution
WHERE LiterarySource_ID = 1 AND Return_Date IS NULL
\gset
CALL ReturnBook(:loan_id);

\echo 'Доступность после возврата'
SELECT Title_, Availability FROM LiterarySource ORDER BY ID_;

