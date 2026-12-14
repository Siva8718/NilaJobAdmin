

-- =============================================
-- DROP existing (run if re-creating)
-- =============================================
-- DROP TABLE tbl_BranchRemarks
-- DROP TABLE tbl_BranchMaster
-- DROP PROCEDURE Proc_GetBranchList
-- DROP PROCEDURE Proc_SaveBranchRemarks

-- =============================================
-- Table: tbl_BranchMaster (dropdown source)
-- =============================================
CREATE TABLE tbl_BranchMaster
(
    BranchId    INT IDENTITY(1,1) PRIMARY KEY,
    BranchName  VARCHAR(100)     NOT NULL,
    OfflineId   VARCHAR(50)      NOT NULL,
    IsActive    BIT               DEFAULT 1
)
GO

-- =============================================
-- Table: tbl_BranchRemarks (saved records)
-- =============================================
CREATE TABLE tbl_BranchRemarks
(
    RemarkId    INT IDENTITY(1,1) PRIMARY KEY,
    EnquiryID   VARCHAR(50),
    OfflineId   VARCHAR(20),
    UserID      VARCHAR(50),
    Remarks     VARCHAR(1000),
    CreatedOn   DATETIME DEFAULT GETDATE()
)
GO

Alter Table tbl_BranchRemarks Add Branchname VARCHAR(100)

-- =============================================
-- Temp data: tbl_BranchMaster
-- =============================================
INSERT INTO tbl_BranchMaster (BranchName, OfflineId, IsActive) VALUES ('Chennai Branch',   'OFL001', 1)
INSERT INTO tbl_BranchMaster (BranchName, OfflineId, IsActive) VALUES ('Coimbatore Branch','OFL002', 1)
INSERT INTO tbl_BranchMaster (BranchName, OfflineId, IsActive) VALUES ('Madurai Branch',   'OFL003', 1)
INSERT INTO tbl_BranchMaster (BranchName, OfflineId, IsActive) VALUES ('Salem Branch',     'OFL004', 1)
INSERT INTO tbl_BranchMaster (BranchName, OfflineId, IsActive) VALUES ('Trichy Branch',    'OFL005', 1)
GO

-- =============================================
-- Proc_GetBranchList
-- Returns active branches for dropdown
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetOfflineBranchname
AS
BEGIN
    SET NOCOUNT ON
    SELECT BranchId, BranchName
    FROM   tbl_BranchMaster
    WHERE  IsActive = 1
    ORDER BY BranchName ASC
END
GO


ALTER TABLE tbl_BranchRemarks ADD Religion VARCHAR(100)
ALTER TABLE tbl_BranchRemarks ADD [Cast] VARCHAR(100)



 ALTER TABLE tbl_BranchRemarks ADD Age INT NULL
 ALTER TABLE tbl_BranchRemarks ADD Education VARCHAR(100) NULL
 ALTER TABLE tbl_BranchRemarks ADD City VARCHAR(100) NULL
 ALTER TABLE tbl_BranchRemarks ADD District VARCHAR(100) NULL


 -- =============================================
-- Proc_SaveBranchRemarks
-- Inserts one remark record
-- =============================================

 CREATE OR ALTER PROCEDURE Proc_SaveOfflinebranchName
    @EnquiryID  VARCHAR(50),
    @Branchname   VARCHAR(100),
    @UserID     VARCHAR(1000),
    @Remarks    VARCHAR(MAX),
	@Religion VARCHAR(100),
	@Cast VARCHAR(100),
	@Age        INT = NULL,
    @Education  VARCHAR(100) = NULL,
    @City       VARCHAR(100) = NULL,
    @District   VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON
    INSERT INTO tbl_BranchRemarks (EnquiryID, Branchname, UserID, Remarks, CreatedOn, Religion, [Cast], Age, Education, City, District)
    VALUES (@EnquiryID, @Branchname, @UserID, @Remarks, GETDATE(), @Religion, @Cast, @Age, @Education, @City, @District)
END
GO


CREATE OR ALTER PROCEDURE Proc_GetEnquiryName
    @EnquiryID VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 'NilaJob'
END
GO

CREATE PROCEDURE Proc_DeleteOfflinebranchName
    @EnquiryID VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    DELETE FROM tbl_BranchRemarks
    WHERE EnquiryID = @EnquiryID;
END
