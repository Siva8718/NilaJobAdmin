Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient


Partial Class admin_panel_EmployerRegister
    Inherits System.Web.UI.Page

    Public Property EmployerRegistrations As List(Of EmployerRegistrationData)

Dim Sql1 as String 
    Public Property JobRegistrations As List(Of JobRegistrationData)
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
            LoadMockData()
            BindData()
        End If
    End Sub

    Private Sub LoadMockData()
        EmployerRegistrations = New List(Of EmployerRegistrationData) From {
            New EmployerRegistrationData With {
                .Id = 1,
                .CompanyName = "TechNova Solutions",
                .CompanyType = "Private Limited",
                .Industry = "IT/Software",
                .HRName = "Alice Johnson",
                .Email = "alice.hr@technova.com",
                .PhoneNumber = "+91 9876543210",
                .CompanySize = "51-200",
                .CompanyWebsite = "https://www.technovasolutions.example.com",
                .GSTNumber = "33AAAAA1111A1Z5",
                .OfficeLocation = "Chennai",
                .Designation = "HR Manager",
                .EnteredOn = "2026-05-15"
            },
            New EmployerRegistrationData With {
                .Id = 2,
                .CompanyName = "GreenField Manufacturing",
                .CompanyType = "Public Limited",
                .Industry = "Manufacturing",
                .HRName = "Ravi Kumar",
                .Email = "ravi.kumar@greenfield.com",
                .PhoneNumber = "+91 8765432109",
                .CompanySize = "1001-5000",
                .CompanyWebsite = "https://www.greenfieldmfg.example.com",
                .GSTNumber = "33BBBBB2222B1Z6",
                .OfficeLocation = "Coimbatore",
                .Designation = "Talent Acquisition Head",
                .EnteredOn = "2026-05-20"
            },
            New EmployerRegistrationData With {
                .Id = 3,
                .CompanyName = "Creative Design Studio",
                .CompanyType = "Partnership",
                .Industry = "Media/Entertainment",
                .HRName = "Priya Sharma",
                .Email = "careers@creativedesign.com",
                .PhoneNumber = "+91 7654321098",
                .CompanySize = "11-50",
                .CompanyWebsite = "https://www.creativedesign.example.com",
                .GSTNumber = "",
                .OfficeLocation = "Madurai",
                .Designation = "HR Executive",
                .EnteredOn = "2026-06-01"
            }
        }
        
        Session("EmployerRegistrations") = EmployerRegistrations
    End Sub

    Private Sub BindData()

  sql1 = "Pcoc_GetEmployerDeails "
        Dim cmd2 As New SqlCommand(sql1, con1)
        Dim da As New SqlDataAdapter(cmd2)
        Dim dt As New DataTable()
        da.Fill(dt)
        Dim dataList = TryCast(Session("EmployerRegistrations"), List(Of EmployerRegistrationData))
        If dataList Is Nothing Then
            dataList = New List(Of EmployerRegistrationData)()
        End If
 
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

    Public Function GetEmployerDataJson() As String
        Dim data As List(Of EmployerRegistrationData) = TryCast(Session("EmployerRegistrations"), List(Of EmployerRegistrationData))
        If data Is Nothing Then Return "[]"
        
        Dim serializer As New JavaScriptSerializer()
        Return serializer.Serialize(data)
    End Function

End Class

Public Class EmployerRegistrationData
    Public Property Id As Integer
    ' Table fields
    Public Property CompanyName As String
    Public Property CompanyType As String
    Public Property Industry As String
    Public Property HRName As String
    Public Property Email As String
    Public Property PhoneNumber As String

    ' Additional Company Info
    Public Property CompanySize As String
    Public Property CompanyWebsite As String
    Public Property GSTNumber As String
    Public Property OfficeLocation As String
    
    ' Additional Contact Info
    Public Property Designation As String
    Public Property EnteredOn As String
End Class
