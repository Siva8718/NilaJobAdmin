-- =============================================
-- DROP existing (run if re-creating)
-- =============================================
-- DROP TABLE tbl_LeadDetails
-- DROP TABLE LeadUpload
-- DROP PROCEDURE Proc_InsertLeadUpload
-- DROP PROCEDURE Proc_InsertLeadDetail
-- DROP PROCEDURE Proc_GetLeadUploads
-- DROP PROCEDURE Proc_GetLeadDetailsByFileId
-- DROP PROCEDURE Proc_DataUpdateFileID

-- =============================================
-- Table: LeadUpload  (one row per file upload)
-- =============================================
CREATE TABLE LeadUpload
(
    FileId          INT IDENTITY(1,1) PRIMARY KEY,
    FileName        NVARCHAR(255),
    TotalRecords    INT,
    SkippedRecords  INT DEFAULT 0,
    ErrorLog        NVARCHAR(MAX) NULL,
    UploadOn        DATETIME DEFAULT GETDATE(),
    UploadBy        NVARCHAR(100)
)
GO

-- =============================================
-- Table: tbl_LeadDetails  (one row per lead record)
-- =============================================
CREATE TABLE tbl_LeadDetails
(
    RowId            INT IDENTITY(1,1) PRIMARY KEY,
    FileId           INT,
    email            NVARCHAR(255),
    full_name        NVARCHAR(255),
    date_of_birth    NVARCHAR(50),
    whatsapp_number  NVARCHAR(50),
    education_level  NVARCHAR(100),
    city             NVARCHAR(100),
    IsUploaded       BIT DEFAULT 0,
    CONSTRAINT FK_tbl_LeadDetails_LeadUpload FOREIGN KEY (FileId) REFERENCES LeadUpload(FileId)
)
GO

-- =============================================
-- Proc_InsertLeadUpload
-- =============================================
CREATE PROCEDURE Proc_InsertLeadUpload
    @FileName     NVARCHAR(255),
    @TotalRecords INT,
    @UploadBy     NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON
    INSERT INTO LeadUpload (FileName, TotalRecords, SkippedRecords, UploadOn, UploadBy)
    VALUES (@FileName, @TotalRecords, 0, GETDATE(), @UploadBy)
    SELECT SCOPE_IDENTITY() AS NewFileId
END
GO

-- =============================================
-- Proc_InsertLeadDetail
-- Returns 1=inserted, 0=duplicate
-- =============================================
CREATE PROCEDURE Proc_InsertLeadDetail
    @FileId          INT,
    @email           NVARCHAR(255),
    @full_name       NVARCHAR(255),
    @date_of_birth   NVARCHAR(50),
    @whatsapp_number NVARCHAR(50),
    @education_level NVARCHAR(100),
    @city            NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON
    IF NOT EXISTS (SELECT 1 FROM tbl_LeadDetails WHERE whatsapp_number = @whatsapp_number AND FileId = @FileId)
    BEGIN
        INSERT INTO tbl_LeadDetails
            (FileId, email, full_name, date_of_birth, whatsapp_number, education_level, city, IsUploaded)
        VALUES
            (@FileId, @email, @full_name, @date_of_birth, @whatsapp_number, @education_level, @city, 0)
        SELECT 1
    END
    ELSE
        SELECT 0
END
GO

-- =============================================
-- Proc_GetLeadUploads
-- =============================================
CREATE PROCEDURE Proc_GetLeadUploads
AS
BEGIN
    SET NOCOUNT ON
    SELECT FileId, FileName, TotalRecords, SkippedRecords, UploadOn, UploadBy
    FROM   LeadUpload
    ORDER BY FileId DESC
END
GO

-- =============================================
-- Proc_GetLeadDetailsByFileId
-- =============================================
CREATE OR ALTER PROCEDURE Proc_GetLeadDetailsByFileId
    @FileId INT
AS
BEGIN
    SET NOCOUNT ON
    SELECT full_name, date_of_birth, whatsapp_number, education_level, city,createdon, IsUploaded
    FROM   tbl_LeadDetails
    WHERE  FileId = @FileId
    ORDER BY RowId ASC
END
GO

-- =============================================
-- Proc_DataUpdateFileID
-- Called after successful file upload.
-- Add your custom logic here using @FileID.
-- =============================================
CREATE PROCEDURE Proc_DataUpdateFileID
    @FileID INT
AS
BEGIN
    SET NOCOUNT ON
    -- TODO: add your logic here
END
GO
