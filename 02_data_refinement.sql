USE CreditRiskDB;
GO

-- 1. Make the "Performing" borrowers have lower DTI (More conservative)
UPDATE Loans SET LoanAmount = 30000 WHERE CustomerID = 104; -- Was 50k
UPDATE Loans SET LoanAmount = 40000 WHERE CustomerID = 110; -- Was 60k

-- 2. Make the "Default" borrowers have higher DTI (Over-leveraged)
UPDATE Loans SET LoanAmount = 15000 WHERE CustomerID = 101; -- Was 10k
UPDATE Loans SET LoanAmount = 15000 WHERE CustomerID = 108; -- Was 8k
UPDATE Loans SET LoanAmount = 25000 WHERE CustomerID = 106; -- Was 15k

-- 3. Verify the changes
SELECT * FROM vw_ModelData;