-- =============================================
-- TABLE: tbl_PaymentDetails
-- =============================================
CREATE TABLE tbl_PaymentDetails (
    Paymentid      INT IDENTITY(1,1) PRIMARY KEY,
    Companycode    VARCHAR(100) NOT NULL,
    Jobcode        VARCHAR(100) NOT NULL,
    JobTitle       VARCHAR(200) NOT NULL,
    Location       VARCHAR(200) NULL,
    Planid         INT NOT NULL,
    PaymentMode    VARCHAR(100) NULL,
    Amount         DECIMAL(18,2) NOT NULL,
    PaidAmount     INT NOT NULL,
    Allowedcontact INT NOT NULL,
    [Status]       VARCHAR(50) NULL,
    Validymonth    INT NOT NULL,
    Staffname      VARCHAR(100) NULL,
    Enteredon      DATETIME DEFAULT GETDATE(),
    Enteredby      VARCHAR(100) NULL
);
GO

-- =============================================
-- SP 1: Get Companies for DDL (with search)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetCompanies
    @Search NVARCHAR(100) = ''
AS
BEGIN
    SELECT company_name AS CompanyName, employer_code AS CompanyCode
    FROM Employers
    WHERE (@Search = '' OR company_name LIKE '%' + @Search + '%' OR employer_code LIKE '%' + @Search + '%')
    ORDER BY company_name
END
GO

-- =============================================
-- SP 2: Get Jobs for DDL (with search)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetJobsByEmpId
    @Search NVARCHAR(100) = ''
AS
BEGIN
    SELECT JobId, JobTitle
    FROM Emp_Jobposting
    WHERE (@Search = '' OR JobTitle LIKE '%' + @Search + '%')
    ORDER BY JobTitle
END
GO

-- =============================================
-- SP 3: Get Job Title by JobId (freeze on select)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetJobTitleById
    @JobId INT
AS
BEGIN
    SELECT JobTitle
    FROM Emp_Jobposting
    WHERE JobId = @JobId
END
GO

-- =============================================
-- SP 4: Get Schemes for DDL
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetSchemes
AS
BEGIN
    SELECT PlanId, Planname
    FROM Master_Planname
    WHERE Isvalid = 1
    ORDER BY Planname
END
GO

-- =============================================
-- SP 5: Get Scheme details by PlanId
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetSchemeById
    @PlanId INT
AS
BEGIN
    SELECT Planname, Price AS Amount, ValidityMonth, AllowedContact
    FROM Master_Planname
    WHERE PlanId = @PlanId
END
GO

-- =============================================
-- SP 6: Get Payment List for Grid
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetOrderList
    @Search NVARCHAR(100) = ''
AS
BEGIN
    SELECT
        p.Paymentid,
        p.Companycode,
        p.Jobcode,
        p.JobTitle,
        p.Location,
        m.Planname,
        p.PaymentMode,
        p.Amount,
        p.PaidAmount,
        p.Allowedcontact,
        p.[Status],
        p.Validymonth,
        p.Staffname,
        p.Enteredon
    FROM tbl_PaymentDetails p
    INNER JOIN Master_Planname m ON m.PlanId = p.Planid
    WHERE (@Search = '' OR p.Companycode LIKE '%' + @Search + '%' OR p.JobTitle LIKE '%' + @Search + '%')
    ORDER BY p.Enteredon DESC
END
GO

-- =============================================
-- SP 7: Get Payment by Id (for Edit load)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetOrderById
    @OrderId INT
AS
BEGIN
    SELECT
        p.Paymentid, p.Companycode, p.Jobcode, p.JobTitle, p.Location,
        p.Planid, m.Planname, p.PaymentMode, p.Amount, p.PaidAmount,
        p.Allowedcontact, p.[Status], p.Validymonth, p.Staffname
    FROM tbl_PaymentDetails p
    INNER JOIN Master_Planname m ON m.PlanId = p.Planid
    WHERE p.Paymentid = @OrderId
END
GO

-- =============================================
-- SP 8: Save Payment (Insert / Update)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_ManageOrder
    @Mode           NVARCHAR(10),
    @OrderId        INT = NULL,
    @Companycode    VARCHAR(100),
    @Jobcode        VARCHAR(100),
    @JobTitle       VARCHAR(200),
    @Location       VARCHAR(200),
    @Planid         INT,
    @PaymentMode    VARCHAR(100),
    @Amount         DECIMAL(18,2),
    @PaidAmount     INT,
    @Allowedcontact INT,
    @Status         VARCHAR(50),
    @Validymonth    INT,
    @Staffname      VARCHAR(100),
    @ActionBy       VARCHAR(100)
AS
BEGIN
    IF @Mode = 'Insert'
    BEGIN
        INSERT INTO tbl_PaymentDetails
            (Companycode, Jobcode, JobTitle, Location, Planid, PaymentMode, Amount,
             PaidAmount, Allowedcontact, [Status], Validymonth, Staffname, Enteredby)
        VALUES
            (@Companycode, @Jobcode, @JobTitle, @Location, @Planid, @PaymentMode, @Amount,
             @PaidAmount, @Allowedcontact, @Status, @Validymonth, @Staffname, @ActionBy)
    END
    ELSE IF @Mode = 'Update'
    BEGIN
        UPDATE tbl_PaymentDetails SET
            Companycode    = @Companycode,
            Jobcode        = @Jobcode,
            JobTitle       = @JobTitle,
            Location       = @Location,
            Planid         = @Planid,
            PaymentMode    = @PaymentMode,
            Amount         = @Amount,
            PaidAmount     = @PaidAmount,
            Allowedcontact = @Allowedcontact,
            [Status]       = @Status,
            Validymonth    = @Validymonth,
            Staffname      = @Staffname
        WHERE Paymentid = @OrderId
    END
END
GO
