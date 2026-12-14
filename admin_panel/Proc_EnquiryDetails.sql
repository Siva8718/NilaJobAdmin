Drop Table tbl_EnquiryDetails

-- =============================================
-- Table: tbl_EnquiryDetails
-- =============================================
IF NOT EXISTS (SELECT 1 FROM sysobjects WHERE name='tbl_EnquiryDetails' AND xtype='U')
BEGIN
    CREATE TABLE tbl_EnquiryDetails (
        EnquiryID    INT IDENTITY(1,1) PRIMARY KEY,
        FullName     NVARCHAR(100)  NOT NULL,
        Mobile       NVARCHAR(15)   NOT NULL,
        Email        NVARCHAR(100)  NULL,
        Course       NVARCHAR(100)  NULL,
        EnquiryDate  DATE           NOT NULL DEFAULT GETDATE()
    )
END
GO

-- =============================================
-- Sample Data (5 rows)
-- =============================================
INSERT INTO tbl_EnquiryDetails (FullName, Mobile, Email, Course, EnquiryDate) VALUES
('Siva',    '9876543210', 'siva@example.com',    'B.Tech',  '2026-01-05'),
('Kumar',  '9123456780', 'kumar@example.com',   'MBA',     '2026-01-12'),
('Harthik',    '9988776655', 'harthik@example.com',    'BCA',     '2026-02-03'),
('Velan',  '9001122334', 'velan@example.com',   'MCA',     '2026-02-18'),
('Test',   '9445566778', 'test@example.com', 'B.Sc IT', '2026-03-07')
GO

-- =============================================
-- SP: Proc_GetEnquiryDetails
-- =============================================
IF EXISTS (SELECT 1 FROM sysobjects WHERE name='Proc_GetEnquiryDetails' AND xtype='P')
    DROP PROCEDURE Proc_GetEnquiryDetails
GO

CREATE PROCEDURE Proc_GetEnquiryDetails
    @FromDate DATE = NULL,
    @ToDate   DATE = NULL
AS
BEGIN
    SET NOCOUNT ON

    SELECT
        EnquiryID,
        FullName,
        Mobile,
        Email,
        Course,
        EnquiryDate
    FROM tbl_EnquiryDetails
    WHERE
        (@FromDate IS NULL OR EnquiryDate >= @FromDate)
        AND
        (@ToDate   IS NULL OR EnquiryDate <= @ToDate)
    ORDER BY EnquiryDate DESC
END
GO
