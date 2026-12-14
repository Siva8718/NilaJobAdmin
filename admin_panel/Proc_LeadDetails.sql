-- =============================================
-- DROP existing (run if re-creating)
-- =============================================
-- DROP TABLE tbl_LeadDetails
-- DROP TABLE LeadUpload
-- DROP PROCEDURE Proc_InsertLeadUpload
-- DROP PROCEDURE Proc_InsertLeadDetail
-- DROP PROCEDURE Proc_GetLeadUploads
-- DROP PROCEDURE Proc_GetLeadDetailsByFileId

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
-- If table already exists, run these ALTERs:
-- =============================================
-- ALTER TABLE LeadUpload ADD SkippedRecords INT DEFAULT 0
-- ALTER TABLE LeadUpload ADD ErrorLog NVARCHAR(MAX) NULL

-- =============================================
-- Table: tbl_LeadDetails  (one row per lead record)
-- =============================================
CREATE TABLE tbl_LeadDetails
(
    RowId            INT IDENTITY(1,1) PRIMARY KEY,
    FileId           INT,
    id               NVARCHAR(100),
    created_time     NVARCHAR(100),
    ad_id            NVARCHAR(100),
    ad_name          NVARCHAR(255),
    adset_id         NVARCHAR(100),
    adset_name       NVARCHAR(255),
    campaign_id      NVARCHAR(100),
    campaign_name    NVARCHAR(255),
    form_id          NVARCHAR(100),
    form_name        NVARCHAR(255),
    is_organic       NVARCHAR(50),
    platform         NVARCHAR(100),
    email            NVARCHAR(255),
    full_name        NVARCHAR(255),
    date_of_birth    NVARCHAR(50),
    whatsapp_number  NVARCHAR(50),
    education_level  NVARCHAR(100),
    city             NVARCHAR(100),
    lead_status      NVARCHAR(100),
    Priority         NVARCHAR(50),
    IsUploaded       BIT DEFAULT 0,
    CONSTRAINT FK_tbl_LeadDetails_LeadUpload FOREIGN KEY (FileId) REFERENCES LeadUpload(FileId)
)
GO

-- =============================================
-- If table already exists, run these:
-- =============================================
-- EXEC sp_rename 'LeadDetails', 'tbl_LeadDetails'
-- ALTER TABLE tbl_LeadDetails ADD IsUploaded BIT DEFAULT 0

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
    @id              NVARCHAR(100),
    @created_time    NVARCHAR(100),
    @ad_id           NVARCHAR(100),
    @ad_name         NVARCHAR(255),
    @adset_id        NVARCHAR(100),
    @adset_name      NVARCHAR(255),
    @campaign_id     NVARCHAR(100),
    @campaign_name   NVARCHAR(255),
    @form_id         NVARCHAR(100),
    @form_name       NVARCHAR(255),
    @is_organic      NVARCHAR(50),
    @platform        NVARCHAR(100),
    @email           NVARCHAR(255),
    @full_name       NVARCHAR(255),
    @date_of_birth   NVARCHAR(50),
    @whatsapp_number NVARCHAR(50),
    @education_level NVARCHAR(100),
    @city            NVARCHAR(100),
    @lead_status     NVARCHAR(100),
    @Priority        NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON
    IF NOT EXISTS (SELECT 1 FROM tbl_LeadDetails WHERE id = @id AND FileId = @FileId)
    BEGIN
        INSERT INTO tbl_LeadDetails
            (FileId, id, created_time, ad_id, ad_name, adset_id, adset_name,
             campaign_id, campaign_name, form_id, form_name, is_organic,
             platform, email, full_name, date_of_birth, whatsapp_number,
             education_level, city, lead_status, Priority, IsUploaded)
        VALUES
            (@FileId, @id, @created_time, @ad_id, @ad_name, @adset_id, @adset_name,
             @campaign_id, @campaign_name, @form_id, @form_name, @is_organic,
             @platform, @email, @full_name, @date_of_birth, @whatsapp_number,
             @education_level, @city, @lead_status, @Priority, 0)
        SELECT 1
    END
    ELSE
        SELECT 0
END
GO

-- =============================================
-- Proc_GetLeadUploads  (includes SkippedRecords)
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
CREATE PROCEDURE Proc_GetLeadDetailsByFileId
    @FileId INT
AS
BEGIN
    SET NOCOUNT ON
    SELECT id, created_time, ad_name, adset_name, campaign_name, form_name,
           platform, email, full_name, date_of_birth, whatsapp_number,
           education_level, city, lead_status, Priority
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
