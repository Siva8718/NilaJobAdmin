Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports DocumentFormat.OpenXml.Packaging
Imports DocumentFormat.OpenXml.Spreadsheet

Partial Class admin_panel_LeadUpload
    Inherits System.Web.UI.Page

    Private ReadOnly con As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Private ReadOnly RequiredCols As String() = {
        "full_name", "date_of_birth", "whatsapp_number", "education_level", "city", "createdon"
    }

    Public Property CurrentPage As Integer
        Get
            If ViewState("CurrentPage") Is Nothing Then Return 0
            Return CInt(ViewState("CurrentPage"))
        End Get
        Set(value As Integer)
            ViewState("CurrentPage") = value
        End Set
    End Property

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            hfOpenModal.Value = "0"
            hfOpenError.Value = "0"
            BindGrid()
        End If
    End Sub

    ' ── Template Download ────────────────────────────────────────────────────
    Protected Sub btnDownloadTemplate_Click(sender As Object, e As EventArgs)
        Dim filePath As String = Server.MapPath("~/admin_panel/Template/leadddata_Template.xlsx")
        If Not File.Exists(filePath) Then
            ShowMsg("Template file not found.", "red")
            Return
        End If
        Dim bytes As Byte() = File.ReadAllBytes(filePath)
        Response.Clear()
        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        Response.AddHeader("Content-Disposition", "attachment; filename=leadddata_Template.xlsx")
        Response.AddHeader("Content-Length", bytes.Length.ToString())
        Response.BinaryWrite(bytes)
        Response.Flush()
        Response.End()
    End Sub

    ' ── Upload ───────────────────────────────────────────────────────────────
    Protected Sub btnUpload_Click(sender As Object, e As EventArgs)
        hfOpenModal.Value = "0"
        hfOpenError.Value = "0"
        If Not fuLeads.HasFile OrElse Not fuLeads.FileName.ToLower().EndsWith(".xlsx") Then
            ShowMsg("Please select a valid .xlsx file.", "red")
            Return
        End If

        Dim fileName As String = fuLeads.FileName
        Dim inserted As Integer = 0
        Dim skipped As Integer = 0
        Dim errorRows As New System.Text.StringBuilder()
        Dim allDataRows As New List(Of Dictionary(Of String, String))

        ' ── Parse Excel ──────────────────────────────────────────────────────
        Using stream As Stream = fuLeads.FileContent
            Using doc As SpreadsheetDocument = SpreadsheetDocument.Open(stream, False)
                Dim wbPart As WorkbookPart = doc.WorkbookPart
                Dim sheet As Sheet = wbPart.Workbook.Sheets.Elements(Of Sheet)().First()
                Dim wsPart As WorksheetPart = CType(wbPart.GetPartById(sheet.Id), WorksheetPart)
                Dim allRows As List(Of Row) = wsPart.Worksheet.Descendants(Of Row)().ToList()

                Dim sst As SharedStringTable = Nothing
                If wbPart.SharedStringTablePart IsNot Nothing Then
                    sst = wbPart.SharedStringTablePart.SharedStringTable
                End If

                If allRows.Count = 0 Then
                    ShowMsg("Excel file is empty.", "red")
                    Return
                End If

                ' Build column map from header row
                Dim colMap As New Dictionary(Of String, String)
                For Each cell As Cell In allRows(0).Elements(Of Cell)()
                    Dim colLetter As String = GetColumnLetter(cell.CellReference.Value)
                    colMap(colLetter) = GetCellValue(cell, sst).Trim().ToLower()
                Next

                ' Validate all 20 required columns exist (extra columns are ignored)
                Dim fileHeaders As New HashSet(Of String)(colMap.Values)
                Dim missingCols As List(Of String) = RequiredCols.Where(Function(c) Not fileHeaders.Contains(c)).ToList()
                If missingCols.Count > 0 Then
                    ShowMsg("Column mismatch. File has " & colMap.Count & " columns. Missing: " & String.Join(", ", missingCols), "red")
                    Return
                End If

                For i As Integer = 1 To allRows.Count - 1
                    Dim cells As New Dictionary(Of String, String)
                    For Each cell As Cell In allRows(i).Elements(Of Cell)()
                        Dim colLetter As String = GetColumnLetter(cell.CellReference.Value)
                        If colMap.ContainsKey(colLetter) Then
                            cells(colMap(colLetter)) = GetCellValue(cell, sst)
                        End If
                    Next
                    If cells.Count > 0 AndAlso cells.Values.Any(Function(v) Not String.IsNullOrWhiteSpace(v)) Then
                        allDataRows.Add(cells)
                    End If
                Next
            End Using
        End Using

        If allDataRows.Count = 0 Then
            ShowMsg("No data rows found in the file.", "red")
            Return
        End If

        If con.State = ConnectionState.Closed Then con.Open()

        ' ── Step 1: Insert master row, get new FileId ─────────────────────────
        Dim newFileId As Integer
        Dim cmdMaster As New SqlCommand("Proc_InsertLeadUpload", con)
        cmdMaster.CommandType = CommandType.StoredProcedure
        cmdMaster.Parameters.AddWithValue("@FileName", fileName)
        cmdMaster.Parameters.AddWithValue("@TotalRecords", allDataRows.Count)
        cmdMaster.Parameters.AddWithValue("@UploadBy", "Admin")
        newFileId = CInt(cmdMaster.ExecuteScalar())

        ' ── Step 2: Insert each lead row (only 20 required columns) ──────────
        For rowIdx As Integer = 0 To allDataRows.Count - 1
            Dim cells As Dictionary(Of String, String) = allDataRows(rowIdx)
            Dim rowNum As Integer = rowIdx + 2
            Try
                Dim cmd As New SqlCommand("Proc_InsertLeadDetail", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.AddWithValue("@FileId", newFileId)
                cmd.Parameters.AddWithValue("@email", GetVal(cells, "email"))
                cmd.Parameters.AddWithValue("@full_name", GetVal(cells, "full_name"))
                cmd.Parameters.AddWithValue("@date_of_birth", GetVal(cells, "date_of_birth"))
                cmd.Parameters.AddWithValue("@whatsapp_number", GetVal(cells, "whatsapp_number"))
                cmd.Parameters.AddWithValue("@education_level", GetVal(cells, "education_level"))
                cmd.Parameters.AddWithValue("@city", GetVal(cells, "city"))
                cmd.Parameters.AddWithValue("@createdon", GetVal(cells, "createdon"))

                Dim result As Object = cmd.ExecuteScalar()
                If result IsNot Nothing AndAlso CInt(result) = 1 Then
                    inserted += 1
                Else
                    skipped += 1
                    errorRows.AppendLine("Row " & rowNum & " (ID: " & GetVal(cells, "id") & ") - Duplicate.")
                End If
            Catch ex As Exception
                skipped += 1
                errorRows.AppendLine("Row " & rowNum & " (ID: " & GetVal(cells, "id") & ") - " & ex.Message)
            End Try
        Next

        ' ── Step 3: Save error log back to LeadUpload row ────────────────────
        Dim cmdErr As New SqlCommand("UPDATE LeadUpload SET SkippedRecords=@skipped, ErrorLog=@error WHERE FileId=@fId", con)
        cmdErr.Parameters.AddWithValue("@skipped", skipped)
        cmdErr.Parameters.AddWithValue("@error", If(errorRows.Length > 0, errorRows.ToString(), DBNull.Value))
        cmdErr.Parameters.AddWithValue("@fId", newFileId)
        cmdErr.ExecuteNonQuery()

        ' ── Step 4: Call post-upload SP with new FileId ───────────────────────
        Dim cmdPost As New SqlCommand("Proc_DataUpdateFileID", con)
        cmdPost.CommandType = CommandType.StoredProcedure
        cmdPost.Parameters.AddWithValue("@FileID", newFileId)
        cmdPost.ExecuteNonQuery()

        If con.State = ConnectionState.Open Then con.Close()
        CurrentPage = 0

        ShowMsg("Upload complete. File ID: <strong>" & newFileId & "</strong> &nbsp;|&nbsp; Inserted: " & inserted & ", Skipped: " & skipped, If(skipped > 0, "darkorange", "green"))
        BindGrid()
    End Sub

    ' ── Repeater Item Command ─────────────────────────────────────────────────
    Protected Sub rptUploads_ItemCommand(source As Object, e As RepeaterCommandEventArgs)
        Dim parts As String() = e.CommandArgument.ToString().Split("|"c)
        Dim fileId As Integer = CInt(parts(0))
        Dim fileName As String = If(parts.Length > 1, parts(1), "")

        If e.CommandName = "ViewDetail" Then
            hfOpenError.Value = "0"
            SelectedFileId = fileId
            BindPopup(fileId, fileName)
            BindGrid()
        ElseIf e.CommandName = "ViewError" Then
            hfOpenModal.Value = "0"
            BindErrorPopup(fileId, fileName)
            BindGrid()
        End If
    End Sub

    ' ── Upload Summary Grid ───────────────────────────────────────────────────
    Private Sub BindGrid()
        Dim cmd As New SqlCommand("Proc_GetLeadUploads", con)
        cmd.CommandType = CommandType.StoredProcedure
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        Dim pds As New PagedDataSource()
        pds.DataSource = dt.DefaultView
        pds.AllowPaging = True
        pds.PageSize = 10

        If CurrentPage >= pds.PageCount AndAlso pds.PageCount > 0 Then CurrentPage = pds.PageCount - 1
        pds.CurrentPageIndex = CurrentPage

        lblTotalCount.Text = "Total Uploads: " & dt.Rows.Count
        lblPageInfo.Text = If(pds.PageCount > 0, "Page " & (CurrentPage + 1) & " of " & pds.PageCount, "Page 0 of 0")
        btnPrev.Enabled = Not pds.IsFirstPage
        btnNext.Enabled = Not pds.IsLastPage

        rptUploads.DataSource = pds
        rptUploads.DataBind()
    End Sub

    Protected Sub btnPrev_Click(sender As Object, e As EventArgs)
        hfOpenModal.Value = "0"
        hfOpenError.Value = "0"
        CurrentPage -= 1
        BindGrid()
    End Sub

    Protected Sub btnNext_Click(sender As Object, e As EventArgs)
        hfOpenModal.Value = "0"
        hfOpenError.Value = "0"
        CurrentPage += 1
        BindGrid()
    End Sub

    ' ── Popup Detail Bind ─────────────────────────────────────────────────────
    Private Sub BindPopup(fileId As Integer, fileName As String)
        Dim cmd As New SqlCommand("Proc_GetLeadDetailsByFileId", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@FileId", fileId)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        rptLeadDetails.DataSource = dt
        rptLeadDetails.DataBind()
        lblModalTitle.Text = "Lead Details &nbsp;&mdash;&nbsp; " & Server.HtmlEncode(fileName) & " &nbsp;(File ID: " & fileId & ")"
        lblPopupCount.Text = "Total: " & dt.Rows.Count & " records"
        hfOpenModal.Value = "1"
    End Sub

    ' ── Error Popup Bind ──────────────────────────────────────────────────────
    Private Sub BindErrorPopup(fileId As Integer, fileName As String)
        Dim cmd As New SqlCommand("SELECT ErrorLog FROM LeadUpload WHERE FileId=@fId", con)
        cmd.Parameters.AddWithValue("@fId", fileId)
        If con.State = ConnectionState.Closed Then con.Open()
        Dim errText As Object = cmd.ExecuteScalar()
        If con.State = ConnectionState.Open Then con.Close()

        lblErrorTitle.Text = "Upload Errors &mdash; " & Server.HtmlEncode(fileName)
        lblErrorContent.Text = If(errText IsNot Nothing AndAlso errText IsNot DBNull.Value, errText.ToString(), "No errors found.")
        hfOpenError.Value = "1"
    End Sub

    ' ── Helpers ──────────────────────────────────────────────────────────────
    Private Function GetVal(cells As Dictionary(Of String, String), key As String) As String
        If cells.ContainsKey(key) Then Return cells(key)
        Return ""
    End Function

    Private Function GetCellValue(cell As Cell, sst As SharedStringTable) As String
        If cell.CellValue Is Nothing Then Return ""
        Dim value As String = cell.CellValue.Text
        If cell.DataType IsNot Nothing AndAlso cell.DataType.Value = CellValues.SharedString Then
            If sst IsNot Nothing Then Return sst.ElementAt(Integer.Parse(value)).InnerText
        End If
        Return value
    End Function

    Private Function GetColumnLetter(cellRef As String) As String
        Return New String(cellRef.TakeWhile(Function(c) Char.IsLetter(c)).ToArray())
    End Function

    Private Sub ShowMsg(msg As String, color As String)
        lblMsg.Text = msg
        lblMsg.Style("color") = color
    End Sub

    Protected Sub btnExportExcel_Click(sender As Object, e As EventArgs)

        Dim dt As DataTable = GetLeadDetailsForExport()

        If dt Is Nothing OrElse dt.Rows.Count = 0 Then
            lblMsg.Text = "No records found."
            hfOpenModal.Value = "1"
            Return
        End If

        Using ms As New MemoryStream()

            Using doc As SpreadsheetDocument =
            SpreadsheetDocument.Create(
                ms, DocumentFormat.OpenXml.SpreadsheetDocumentType.Workbook)

                Dim wb = doc.AddWorkbookPart()
                wb.Workbook = New Workbook()

                Dim ws = wb.AddNewPart(Of WorksheetPart)()
                Dim data As New SheetData()
                ws.Worksheet = New Worksheet(data)

                Dim sheets = wb.Workbook.AppendChild(New Sheets())
                sheets.Append(New Sheet With {
                .Id = wb.GetIdOfPart(ws),
                .SheetId = 1,
                .Name = "Lead Details"
            })

                ' Column headers
                Dim headers As String() = {
                "Full Name", "Date of Birth",
                "WhatsApp", "Education", "City", "CreatedOn"
            }

                Dim headerRow As New Row()
                For Each h As String In headers
                    headerRow.Append(New Cell With {
                    .DataType = CellValues.InlineString,
                    .InlineString = New InlineString(New Text(h))
                })
                Next
                data.Append(headerRow)

                ' Data rows
                For Each dr As DataRow In dt.Rows

                    Dim row As New Row()
                    Dim values As String() = {
                    Convert.ToString(dr("full_name")),
                    Convert.ToString(dr("date_of_birth")),
                    Convert.ToString(dr("whatsapp_number")),
                    Convert.ToString(dr("education_level")),
                    Convert.ToString(dr("city")),
                    Convert.ToString(dr("createdon"))
                }

                    For Each v As String In values
                        row.Append(New Cell With {
                        .DataType = CellValues.InlineString,
                        .InlineString = New InlineString(
                            New Text(If(v, "")) With {
                                .Space = DocumentFormat.OpenXml.SpaceProcessingModeValues.Preserve
                            })
                    })
                    Next

                    data.Append(row)
                Next

                ws.Worksheet.Save()
                wb.Workbook.Save()
            End Using

            Dim bytes As Byte() = ms.ToArray()

            Response.Clear()
            Response.ContentType =
            "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
            Response.AddHeader("Content-Disposition",
            "attachment; filename=LeadDetails_" & DateTime.Now.ToString("yyyyMMdd_HHmmss") & ".xlsx")
            Response.BinaryWrite(bytes)
            Response.Flush()

            HttpContext.Current.ApplicationInstance.CompleteRequest()
        End Using

    End Sub

    Public Property SelectedFileId As Integer
        Get
            If ViewState("SelectedFileId") Is Nothing Then Return 0
            Return CInt(ViewState("SelectedFileId"))
        End Get
        Set(value As Integer)
            ViewState("SelectedFileId") = value
        End Set
    End Property

    Private Function GetLeadDetailsForExport() As DataTable

        Dim dt As New DataTable()

        If SelectedFileId <= 0 Then Return dt

        Using cmd As New SqlCommand("Proc_GetLeadDetailsByFileId", con)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.Add("@FileId", SqlDbType.Int).Value = SelectedFileId

            Using da As New SqlDataAdapter(cmd)
                da.Fill(dt)
            End Using
        End Using

        Return dt

    End Function

End Class
