Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient


Partial Class admin_panel_EmployerRegister
    Inherits System.Web.UI.Page

     

Dim Sql1 as String  
  Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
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
            
            BindData()
        End If
    End Sub

    

    Private Sub BindData() 
  sql1 = "Pcoc_GetEmployerDeails "
        Dim cmd2 As New SqlCommand(sql1, con1)
        Dim da As New SqlDataAdapter(cmd2)
        Dim dt As New DataTable()
        da.Fill(dt)
        
        Dim filterList As New List(Of String)()
 
      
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

        rptEmployers.DataSource = pds
        rptEmployers.DataBind()
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        CurrentPage = 0
        BindData()
    End Sub

    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        txtFromDate.Text = ""
        txtToDate.Text = ""
        txtSearch.Text = ""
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
 