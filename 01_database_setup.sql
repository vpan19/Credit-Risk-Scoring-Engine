-- 1. Switch to the existing database
USE CreditRiskDB;
GO

-- 2. Create the Borrowers Table (Drop if exists to start fresh)
DROP TABLE IF EXISTS Loans;     -- Drop Loans first because it depends on Borrowers
DROP TABLE IF EXISTS Borrowers;

CREATE TABLE Borrowers (
    CustomerID INT PRIMARY KEY,
    Age INT,
    AnnualIncome DECIMAL(15,2),
    EmploymentYears INT,
    HomeOwnership VARCHAR(10) -- 'RENT', 'MORTGAGE', 'OWN'
);

-- 3. Create the Loans Table
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(15,2),
    InterestRate DECIMAL(5,2),
    CreditScore INT,
    PreviousDefaults INT,
    LoanStatus INT -- 0 = Paid Off, 1 = Defaulted
);
GO

-- 4. Populate with Synthetic Data
INSERT INTO Borrowers VALUES 
(101, 25, 45000, 2, 'RENT'),
(102, 40, 85000, 10, 'MORTGAGE'),
(103, 22, 30000, 0, 'RENT'),
(104, 55, 120000, 20, 'OWN'),
(105, 33, 60000, 5, 'RENT'),
(106, 29, 52000, 3, 'MORTGAGE'),
(107, 45, 95000, 15, 'MORTGAGE'),
(108, 24, 28000, 1, 'RENT'),
(109, 38, 72000, 8, 'OWN'),
(110, 50, 150000, 25, 'OWN');

INSERT INTO Loans VALUES
(501, 101, 10000, 12.5, 620, 1, 1),
(502, 102, 20000, 5.5, 780, 0, 0),
(503, 103, 5000, 15.0, 580, 2, 1),
(504, 104, 50000, 4.0, 800, 0, 0),
(505, 105, 12000, 8.5, 690, 0, 0),
(506, 106, 15000, 9.0, 670, 0, 1),
(507, 107, 25000, 6.0, 750, 0, 0),
(508, 108, 8000, 14.0, 600, 1, 1),
(509, 109, 18000, 7.0, 720, 0, 0),
(510, 110, 60000, 3.5, 820, 0, 0);
GO

-- 5. Create the Model View
CREATE OR ALTER VIEW vw_ModelData AS
SELECT 
    B.CustomerID,
    B.Age,
    B.AnnualIncome,
    L.LoanAmount,
    L.CreditScore,
    (L.LoanAmount / NULLIF(B.AnnualIncome, 0)) as DTI_Ratio,
    L.LoanStatus as Target_Label 
FROM Borrowers B
JOIN Loans L ON B.CustomerID = L.CustomerID;
GO

-- 6. Verify it worked
SELECT TOP 5 * FROM vw_ModelData;