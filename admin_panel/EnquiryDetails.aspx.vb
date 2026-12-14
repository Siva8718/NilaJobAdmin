Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_EnquiryDetails
    Inherits System.Web.UI.Page

    Private ReadOnly con As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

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
            BindGrid()
        End If
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        CurrentPage = 0
        BindGrid()
    End Sub

    Protected Sub btnPrev_Click(sender As Object, e As EventArgs)
        CurrentPage -= 1
        BindGrid()
    End Sub

    Protected Sub btnNext_Click(sender As Object, e As EventArgs)
        CurrentPage += 1
        BindGrid()
    End Sub

    Private Sub BindGrid()
        Dim cmd As New SqlCommand("Proc_GetEnquiryDetails", con)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@FromDate", If(txtFrom.Text.Trim() = "", DBNull.Value, CObj(txtFrom.Text.Trim())))
        cmd.Parameters.AddWithValue("@ToDate", If(txtTo.Text.Trim() = "", DBNull.Value, CObj(txtTo.Text.Trim())))

        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        Dim pds As New PagedDataSource()
        pds.DataSource = dt.DefaultView
        pds.AllowPaging = True
        pds.PageSize = 10

        If CurrentPage >= pds.PageCount AndAlso pds.PageCount > 0 Then CurrentPage = pds.PageCount - 1
        pds.CurrentPageIndex = CurrentPage

        lblTotalCount.Text = "Total Records: " & dt.Rows.Count
        lblPageInfo.Text = If(pds.PageCount > 0, "Page " & (CurrentPage + 1) & " of " & pds.PageCount, "Page 0 of 0")
        btnPrev.Enabled = Not pds.IsFirstPage
        btnNext.Enabled = Not pds.IsLastPage

        rptEnquiry.DataSource = pds
        rptEnquiry.DataBind()
    End Sub

End Class
