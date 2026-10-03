Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization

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

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadMockData()
            BindData()
        End If
    End Sub

    Private Sub LoadMockData()
        JobPostings = New List(Of JobPostingData) From {
            New JobPostingData With {
                .Id = 1,
                .CompanyName = "TechNova Solutions",
                .JobTitle = "Senior Software Engineer",
                .EmploymentType = "Full Time",
                .JobLocation = "Chennai",
                .SalaryRange = ChrW(&H20B9) & " 8,00,000 - " & ChrW(&H20B9) & " 12,00,000",
                .LastDateToApply = "15-Aug-2026",
                .JobDescription = "We are looking for a Senior Software Engineer to develop scalable applications and mentor junior developers. Must have experience in full-stack development.",
                .Industry = "IT/Software",
                .DepartmentRole = "Engineering / Developer",
                .ExperienceRequired = "3 - 5 Years",
                .NumberOfVacancies = "5",
                .Qualification = "B.E / B.Tech / MCA",
                .SkillsRequired = "C#, ASP.NET, React, SQL Server",
                .PostedOn = "2026-06-01"
            },
            New JobPostingData With {
                .Id = 2,
                .CompanyName = "GreenField Manufacturing",
                .JobTitle = "Production Manager",
                .EmploymentType = "Full Time",
                .JobLocation = "Coimbatore",
                .SalaryRange = ChrW(&H20B9) & " 5,00,000 - " & ChrW(&H20B9) & " 7,00,000",
                .LastDateToApply = "20-Aug-2026",
                .JobDescription = "Oversee the manufacturing process, ensure production targets are met, and maintain safety standards on the shop floor.",
                .Industry = "Manufacturing",
                .DepartmentRole = "Production / Manager",
                .ExperienceRequired = "5 - 8 Years",
                .NumberOfVacancies = "2",
                .Qualification = "B.E Mechanical",
                .SkillsRequired = "Lean Manufacturing, AutoCad, Team Management",
                .PostedOn = "2026-06-03"
            },
            New JobPostingData With {
                .Id = 3,
                .CompanyName = "Creative Design Studio",
                .JobTitle = "UI/UX Designer",
                .EmploymentType = "Contract",
                .JobLocation = "Remote",
                .SalaryRange = ChrW(&H20B9) & " 4,00,000 - " & ChrW(&H20B9) & " 6,00,000",
                .LastDateToApply = "10-Aug-2026",
                .JobDescription = "Design intuitive user interfaces for our web and mobile applications. Collaborate with developers to ensure design feasibility.",
                .Industry = "Design/Creative",
                .DepartmentRole = "Design / UI Designer",
                .ExperienceRequired = "1 - 3 Years",
                .NumberOfVacancies = "3",
                .Qualification = "Any Graduate with Design Portfolio",
                .SkillsRequired = "Figma, Adobe XD, HTML/CSS Basics",
                .PostedOn = "2026-06-05"
            }
        }
        
        Session("JobPostings") = JobPostings
    End Sub

    Private Sub BindData()
        Dim dataList = TryCast(Session("JobPostings"), List(Of JobPostingData))
        If dataList Is Nothing Then
            dataList = New List(Of JobPostingData)()
        End If

        Dim filteredList = dataList.AsEnumerable()

        If Not String.IsNullOrEmpty(txtFromDate.Text) Then
            Dim fromDate As DateTime
            If DateTime.TryParse(txtFromDate.Text, fromDate) Then
                filteredList = filteredList.Where(Function(x) DateTime.Parse(x.PostedOn) >= fromDate)
            End If
        End If

        If Not String.IsNullOrEmpty(txtToDate.Text) Then
            Dim toDate As DateTime
            If DateTime.TryParse(txtToDate.Text, toDate) Then
                filteredList = filteredList.Where(Function(x) DateTime.Parse(x.PostedOn) <= toDate.AddDays(1).AddTicks(-1))
            End If
        End If

        If Not String.IsNullOrEmpty(txtSearch.Text) Then
            Dim searchVal As String = txtSearch.Text.ToLower()
            filteredList = filteredList.Where(Function(x) _
                (x.CompanyName IsNot Nothing AndAlso x.CompanyName.ToLower().Contains(searchVal)) OrElse
                (x.JobTitle IsNot Nothing AndAlso x.JobTitle.ToLower().Contains(searchVal)) OrElse
                (x.JobLocation IsNot Nothing AndAlso x.JobLocation.ToLower().Contains(searchVal))
            )
        End If

        Dim finalDataList = filteredList.ToList()
        Dim pds As New PagedDataSource()
        pds.DataSource = finalDataList
        pds.AllowPaging = True
        pds.PageSize = 10
        
        If CurrentPage >= pds.PageCount AndAlso pds.PageCount > 0 Then
            CurrentPage = pds.PageCount - 1
        End If
        pds.CurrentPageIndex = CurrentPage
        
        lblTotalCount.Text = "Total Records: " & finalDataList.Count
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
