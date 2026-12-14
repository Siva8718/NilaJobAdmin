-- =============================================
-- Table
-- =============================================
CREATE TABLE Master_Planname
(
    PlanId        INT IDENTITY(1,1) PRIMARY KEY,
    Planname      VARCHAR(50),
    PlanDesc      VARCHAR(200),
    ValidityMonth INT,
    AllowedContact INT,
    Remarks       VARCHAR(500),
    Ispouplar     BIT,
    Isvalid       BIT,
    EnteredOn     DATETIME DEFAULT GETDATE(),
    EnteredBy     VARCHAR(100),
    ModifiedOn    DATETIME,
    ModifiedBy    VARCHAR(100)
)
GO

-- =============================================
-- Proc_GetPlanDetails  (Grid listing)
-- =============================================
CREATE PROCEDURE Proc_GetPlanDetails
    @Search   VARCHAR(100) = '',
    @IsValid  VARCHAR(10)  = 'ShowAll'
AS
BEGIN
    SELECT PlanId, Planname, PlanDesc, ValidityMonth, AllowedContact,
           Remarks, Ispouplar, Isvalid, EnteredOn
    FROM   Master_Planname
    WHERE
        (@Search = '' OR Planname LIKE '%' + @Search + '%' OR PlanDesc LIKE '%' + @Search + '%')
        AND
        (@IsValid = 'ShowAll'
         OR (@IsValid = 'Active'   AND Isvalid = 1)
         OR (@IsValid = 'InActive' AND Isvalid = 0))
    ORDER BY PlanId DESC
END
GO

-- =============================================
-- Proc_GetPlanById  (Edit screen load)
-- =============================================
CREATE PROCEDURE Proc_GetPlanById
    @PlanId INT
AS
BEGIN
    SELECT PlanId, Planname, PlanDesc, ValidityMonth, AllowedContact,
           Remarks, Ispouplar, Isvalid
    FROM   Master_Planname
    WHERE  PlanId = @PlanId
END
GO

-- =============================================
-- Proc_SavePlan  (Insert)
-- =============================================
CREATE PROCEDURE Proc_SavePlan
    @Planname       VARCHAR(50),
    @PlanDesc       VARCHAR(200),
    @ValidityMonth  INT,
    @AllowedContact INT,
    @Remarks        VARCHAR(500),
    @Ispouplar      BIT,
    @Isvalid        BIT,
    @EnteredBy      VARCHAR(100)
AS
BEGIN
    INSERT INTO Master_Planname
        (Planname, PlanDesc, ValidityMonth, AllowedContact, Remarks, Ispouplar, Isvalid, EnteredOn, EnteredBy)
    VALUES
        (@Planname, @PlanDesc, @ValidityMonth, @AllowedContact, @Remarks, @Ispouplar, @Isvalid, GETDATE(), @EnteredBy)
END
GO

-- =============================================
-- Proc_UpdatePlan  (Update)
-- =============================================
CREATE PROCEDURE Proc_UpdatePlan
    @PlanId         INT,
    @Planname       VARCHAR(50),
    @PlanDesc       VARCHAR(200),
    @ValidityMonth  INT,
    @AllowedContact INT,
    @Remarks        VARCHAR(500),
    @Ispouplar      BIT,
    @Isvalid        BIT,
    @ModifiedBy     VARCHAR(100)
AS
BEGIN
    UPDATE Master_Planname
    SET    Planname       = @Planname,
           PlanDesc       = @PlanDesc,
           ValidityMonth  = @ValidityMonth,
           AllowedContact = @AllowedContact,
           Remarks        = @Remarks,
           Ispouplar      = @Ispouplar,
           Isvalid        = @Isvalid,
           ModifiedOn     = GETDATE(),
           ModifiedBy     = @ModifiedBy
    WHERE  PlanId = @PlanId
END
GO

-- =============================================
-- Proc_DeletePlan
-- =============================================
CREATE PROCEDURE Proc_DeletePlan
    @PlanId INT
AS
BEGIN
    DELETE FROM Master_Planname WHERE PlanId = @PlanId
END
GO

-- =============================================
-- Proc_UpdatePlanStatus  (Active/Inactive toggle)
-- =============================================
CREATE PROCEDURE Proc_UpdatePlanStatus
    @PlanId  INT,
    @Isvalid BIT
AS
BEGIN
    UPDATE Master_Planname SET Isvalid = @Isvalid WHERE PlanId = @PlanId
END
GO




---18-10-2026






ALTER TABLE Master_Planname ADD Price INT


-- =============================================
-- Proc_ManagePlan  (Insert / Update)
-- @Mode = 'Insert' or 'Update'
-- =============================================
CREATE OR ALTER PROCEDURE Proc_ManagePlan
    @Mode           VARCHAR(10),
    @PlanId       
  INT          = NULL,
    @Planname       VARCHAR(50),
    @PlanDesc       VARCHAR(200),
    @ValidityMonth  INT,
    @AllowedContact INT,
    @Remarks        VARCHAR(500),
    @Ispouplar      BIT,
    @Isvalid        BIT,
    @ActionBy       VARCHAR(100),
	@Price          INT
AS
BEGIN
    IF @Mode = 'Insert'
    BEGIN
        INSERT INTO Master_Planname
            (Planname, PlanDesc, ValidityMonth, AllowedContact, Remarks, Ispouplar, Isvalid, EnteredOn, EnteredBy, Price)
        VALUES
            (@Planname, @PlanDesc, @ValidityMonth, @AllowedContact, @Remarks, @Ispouplar, @Isvalid, GETDATE(), @ActionBy, @Price)
    END
    ELSE IF @Mode = 'Update'
    BEGIN
        UPDATE Master_Planname
        SET    Planname       = @Planname,
               PlanDesc       = @PlanDesc,
               ValidityMonth  = @ValidityMonth,
               AllowedContact = @AllowedContact,
               Remarks        = @Remarks,
               Ispouplar      = @Ispouplar,
               Isvalid        = @Isvalid,
               ModifiedOn     = GETDATE(),
               ModifiedBy     = @ActionBy,
			   Price          = @Price
        WHERE  PlanId = @PlanId
    END
END


-- =============================================
-- Proc_GetPlanById  (Edit screen load)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetPlanById
    @PlanId INT
AS
BEGIN
    SELECT PlanId, Planname, PlanDesc, ValidityMonth, AllowedContact,
           Remarks, Ispouplar, Isvalid, Price
    FROM   Master_Planname
    WHERE  PlanId = @PlanId
END



-- =============================================
-- Proc_GetPlanDetails  (Grid listing)
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetPlanDetails
    @Search   VARCHAR(100) = '',
    @IsValid  VARCHAR(10)  = 'ShowAll'
AS
BEGIN
    SELECT PlanId, Planname, PlanDesc, ValidityMonth, AllowedContact,
           Remarks, Ispouplar, Isvalid, EnteredOn, ISNULL(Price,'0') Price
    FROM   Master_Planname
    WHERE
        (@Search = '' OR Planname LIKE '%' + @Search + '%' OR PlanDesc LIKE '%' + @Search + '%')
        AND
        (@IsValid = 'ShowAll' OR (@IsValid = 'Active'   AND Isvalid = 1) OR (@IsValid = 'InActive' AND Isvalid = 0))
    ORDER BY PlanId DESC
END