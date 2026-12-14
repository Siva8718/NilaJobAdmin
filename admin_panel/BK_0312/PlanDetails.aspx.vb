Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_PlanDetails
    Inherits System.Web.UI.Page

    Public Property CurrentPage As Integer
        Get
            If ViewState("CurrentPage") Is Nothing Then Return 0
            Return CInt(ViewState("CurrentPage"))
        End Get
        Set(value As Integer)
            ViewState("CurrentPage") = value
        End Set
    End Property

    Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            BindData()
        End If
    End Sub

    Private Sub BindData()
        Dim cmd As New SqlCommand("Proc_GetPlanDetails", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", If(String.IsNullOrEmpty(txtSearch.Text), "", txtSearch.Text.Trim()))
        cmd.Parameters.AddWithValue("@IsValid", If(String.IsNullOrEmpty(ddlStatus.SelectedValue), "ShowAll", ddlStatus.SelectedValue))

        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        Dim dv As New DataView(dt)
        Dim pds As New PagedDataSource()
        pds.DataSource = dv
        pds.AllowPaging = True
        pds.PageSize = 10

        If CurrentPage >= pds.PageCount AndAlso pds.PageCount > 0 Then
            CurrentPage = pds.PageCount - 1
        End If
        pds.CurrentPageIndex = CurrentPage

        lblTotalCount.Text = "Total Records: " & dv.Count
        lblPageInfo.Text = If(pds.PageCount > 0, "Page " & (CurrentPage + 1) & " of " & pds.PageCount, "Page 0 of 0")

        btnPrev.Enabled = Not pds.IsFirstPage
        btnNext.Enabled = Not pds.IsLastPage
        btnPrev.Style("opacity") = If(pds.IsFirstPage, "0.5", "1")
        btnNext.Style("opacity") = If(pds.IsLastPage, "0.5", "1")

        rptPlans.DataSource = pds
        rptPlans.DataBind()
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        CurrentPage = 0
        BindData()
    End Sub

    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        txtSearch.Text = ""
        ddlStatus.SelectedValue = "ShowAll"
        CurrentPage = 0
        BindData()
    End Sub

    Protected Sub btnPrev_Click(sender As Object, e As EventArgs)
        CurrentPage -= 1
        BindData()
    End Sub

    Protected Sub btnNext_Click(sender As Object, e As EventArgs)
        CurrentPage += 1
        BindData()
    End Sub

End Class
