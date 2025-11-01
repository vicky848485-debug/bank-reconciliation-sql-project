SELECT 
    c.Transaction_ID,
    c.Date AS Company_Date,
    b.Date AS Bank_Date,
    c.Amount,
    c.Description
FROM company_statement c
JOIN bank_statement b 
    ON c.Transaction_ID = b.Transaction_ID 
    AND c.Amount = b.Amount
ORDER BY c.Date;

SELECT 
    c.Transaction_ID, 
    c.Date, 
    c.Amount, 
    c.Description
FROM company_statement c
LEFT JOIN bank_statement b 
    ON c.Transaction_ID = b.Transaction_ID
WHERE b.Transaction_ID IS NULL;


SELECT 
    b.Transaction_ID, 
    b.Date, 
    b.Amount, 
    b.Description
FROM bank_statement b
LEFT JOIN company_statement c 
    ON b.Transaction_ID = c.Transaction_ID
WHERE c.Transaction_ID IS NULL;

SELECT 
    c.Transaction_ID, 
    c.Amount AS Company_Amount, 
    b.Amount AS Bank_Amount,
    c.Date, 
    c.Description
FROM company_statement c
JOIN bank_statement b 
    ON c.Transaction_ID = b.Transaction_ID
WHERE c.Amount <> b.Amount;

SELECT 
    c.Transaction_ID, 
    c.Date AS Company_Date, 
    b.Date AS Bank_Date,
    c.Amount
FROM company_statement c
JOIN bank_statement b 
    ON c.Transaction_ID = b.Transaction_ID
WHERE c.Date <> b.Date;

SELECT
    (SELECT COUNT(*) FROM company_statement) AS Total_Company_Transactions,
    (SELECT COUNT(*) FROM bank_statement) AS Total_Bank_Transactions,
    (SELECT COUNT(*) FROM company_statement c
        JOIN bank_statement b ON c.Transaction_ID = b.Transaction_ID AND c.Amount = b.Amount) AS Matched,
    (SELECT COUNT(*) FROM company_statement c
        LEFT JOIN bank_statement b ON c.Transaction_ID = b.Transaction_ID WHERE b.Transaction_ID IS NULL) AS Missing_in_Bank,
    (SELECT COUNT(*) FROM bank_statement b
        LEFT JOIN company_statement c ON b.Transaction_ID = c.Transaction_ID WHERE c.Transaction_ID IS NULL) AS Missing_in_Company;


SELECT 
    SUM(c.Amount - IFNULL(b.Amount,0)) AS Total_Discrepancy
FROM company_statement c
LEFT JOIN bank_statement b 
    ON c.Transaction_ID = b.Transaction_ID
WHERE c.Amount <> IFNULL(b.Amount,0);


SELECT 
    Transaction_ID, 
    COUNT(*) AS Count_Duplicate
FROM bank_statement
GROUP BY Transaction_ID
HAVING COUNT(*) > 1;

