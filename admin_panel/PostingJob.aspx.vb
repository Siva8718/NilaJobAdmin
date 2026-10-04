Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient


Partial Class admin_panel_PostingJob
    Inherits System.Web.UI.Page

    Public Property JobPostings As List(Of JobPostingData)

    Public Property CurrentPage As Integer
        Get
            If ViewState("CurrentPage") Is Nothing Then Return 0
            Return CInt(ViewState("CurrentPage"))
        End Get
        Set(value As Integer)
            ViewState("CurrentPage") = value
        End Set
    End Property

Dim Sql1 as String 

  Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
          
            BindData()
        End If
    End Sub

  
    Private Sub BindData()

        Sql1 = "Proc_GetJobPosting"
        Dim cmd2 As New SqlCommand(Sql1, con1)
        cmd2.CommandType = CommandType.StoredProcedure
        cmd2.Parameters.AddWithValue("@Fromdate", If(String.IsNullOrEmpty(txtFromDate.Text), DBNull.Value, CObj(CDate(txtFromDate.Text))))
        cmd2.Parameters.AddWithValue("@Todate", If(String.IsNullOrEmpty(txtToDate.Text), DBNull.Value, CObj(CDate(txtToDate.Text))))
        cmd2.Parameters.AddWithValue("@Mobile", If(String.IsNullOrEmpty(txtMobile.Text), "", txtMobile.Text.Trim()))
        cmd2.Parameters.AddWithValue("@Email", If(String.IsNullOrEmpty(txtEmail.Text), "", txtEmail.Text.Trim()))
        cmd2.Parameters.AddWithValue("@search", If(String.IsNullOrEmpty(txtSearch.Text), "", txtSearch.Text.Trim()))
        cmd2.Parameters.AddWithValue("@Type", If(String.IsNullOrEmpty(ddlType.SelectedValue), "ShowAll", ddlType.SelectedValue))
        Dim da As New SqlDataAdapter(cmd2)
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
        If pds.PageCount > 0 Then
            lblPageInfo.Text = "Page " & (CurrentPage + 1) & " of " & pds.PageCount
        Else
            lblPageInfo.Text = "Page 0 of 0"
        End If

        btnPrev.Enabled = Not pds.IsFirstPage
        btnNext.Enabled = Not pds.IsLastPage

        btnPrev.Style("opacity") = If(pds.IsFirstPage, "0.5", "1")
        btnNext.Style("opacity") = If(pds.IsLastPage, "0.5", "1")

        rptPostings.DataSource = pds
        rptPostings.DataBind()
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        CurrentPage = 0
        BindData()
    End Sub

    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        txtFromDate.Text = ""
        txtToDate.Text = ""
        txtMobile.Text = ""
        txtEmail.Text = ""
        txtSearch.Text = ""
        ddlType.SelectedValue = "ShowAll"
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
  Protected Sub Lnk_but_del_Click(ByVal sender As Object, ByVal e As EventArgs)
        'Determine the RowIndex of the Row whose Button was clicked.
      '   Dim rowIndex As Integer = TryCast(TryCast(sender, LinkButton).NamingContainer, RepeaterItem)'.RowIndex
Dim btn As Button = CType(sender, Button)
     
    Dim row As RepeaterItem = CType(btn.NamingContainer, RepeaterItem)
     
    Dim lblref As Label = CType(row.FindControl("lblPrice"), Label)
  
    If lblref IsNot Nothing Then  
 	 sql1 = "exec proc_Deletejobposting '" + lblref.Text +"'"
 
        Dim cmd2 As New SqlCommand(sql1, con1)
	con1.open()
	cmd2.Executenonquery()
	con1.close()
	BindData()
End if
 End Sub
    Public Function GetPostingDataJson() As String
        Dim data As List(Of JobPostingData) = TryCast(Session("JobPostings"), List(Of JobPostingData))
        If data Is Nothing Then Return "[]"
        
        Dim serializer As New JavaScriptSerializer()
        Return serializer.Serialize(data)
    End Function

End Class

Public Class JobPostingData
    Public Property Id As Integer
    ' Table Fields
    Public Property CompanyName As String
    Public Property JobTitle As String
    Public Property EmploymentType As String
    Public Property JobLocation As String
    Public Property SalaryRange As String
    Public Property LastDateToApply As String
    
    ' Modal Fields
    Public Property JobDescription As String
    Public Property Industry As String
    Public Property DepartmentRole As String
    Public Property ExperienceRequired As String
    Public Property NumberOfVacancies As String
    Public Property Qualification As String
    Public Property SkillsRequired As String
    Public Property PostedOn As String
End Class
