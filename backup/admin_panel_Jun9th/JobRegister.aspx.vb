Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_JobRegister
    Inherits System.Web.UI.Page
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
           ' LoadMockData()
            BindData()
        End If
    End Sub

    Private Sub LoadMockData()
 	sql1 = "exec sp_get_reg_detail_new '"  
            Dim cmd2 As New SqlCommand(sql1, con1)
            con1.Open()

            Dim rd2 As SqlDataReader
            rd2 = cmd2.ExecuteReader()

            If rd2.HasRows() = True Then
                rd2.Read()
 
                Session("religion") = rd2("Religion")
                Session("permanentreligion") = rd2("Religion")
          

        ' This mock data represents what would normally be fetched from the database or Next.js API
        JobRegistrations = New List(Of JobRegistrationData) From {
            New JobRegistrationData With {
                .Id = 1,
                .Name = "John Doe",
                .FatherName = "Robert Doe",
                .Gender = "Male",
                .Mobile = "+91 9876543210",
                .WhatsappNumber = "+91 9876543210",
                .Email = "john.doe@example.com",
                .DOB = "1995-05-12",
                .Age = "29",
                .MaritalStatus = "Single",
                .Religion = "Christian",
                .Address = "123 Tech Park",
                .CurrentCity = "Bangalore",
                .CurrentDistrict = "Bangalore Urban",
                .LanguagesKnown = "English, Tamil",
                .ComputerKnowledge = "MS Word, MS Excel",
                .TypingSkills = "English",
                .TechnicalSkills = "HTML, CSS, JavaScript",
                .EducationHistory = New List(Of EducationDetail) From {
                    New EducationDetail With {.Level = "SSLC", .Institution = "St. Johns High School", .Board = "State Board", .PassingYear = "2011", .Percentage = "85%"},
                    New EducationDetail With {.Level = "+2", .Course = "Biology / Computer Science", .Institution = "St. Johns High School", .Board = "State Board", .PassingYear = "2013", .Percentage = "80%"},
                    New EducationDetail With {.Level = "Under Graduate", .Course = "B.E. Computer Science", .Institution = "Anna University", .Board = "Anna University", .PassingYear = "2017", .Percentage = "78%"}
                },
                .OtherEducation = "Certification in Web Development",
                .ExperienceLevel = "Experienced",
                .TotalYears = "5",
                .TotalMonths = "2",
                .ExperienceHistory = New List(Of ExperienceDetail) From {
                    New ExperienceDetail With {
                        .CompanyName = "Tech Solutions Ltd",
                        .Location = "Bangalore",
                        .FromDate = "Jan 2021",
                        .ToDate = "Present",
                        .TotalPeriods = "3 Years 5 Months",
                        .Industries = "IT/Software",
                        .Department = "Engineering",
                        .JobTitle = "Senior Software Engineer",
                        .JobResponsibilities = "Developed microservices, mentored junior developers."
                    },
                    New ExperienceDetail With {
                        .CompanyName = "CodeFactory Inc",
                        .Location = "Pune",
                        .FromDate = "Jun 2018",
                        .ToDate = "Dec 2020",
                        .TotalPeriods = "2 Years 6 Months",
                        .Industries = "IT/Software",
                        .Department = "Engineering",
                        .JobTitle = "Software Developer",
                        .JobResponsibilities = "Maintained legacy applications, built new features."
                    }
                },
                .CurrentJobStatus = "Working",
                .PreferredJobType = "Full Time",
                .JobCategory = "IT Software",
                .ExpectedJobRoles = "Senior Software Engineer, Tech Lead",
                .LastDrawnSalary = ChrW(&H20B9) & " 80,000",
                .ExpectedSalary = ChrW(&H20B9) & " 1,20,000",
                .PreferredLocations = "Bangalore, Chennai"
            },
            New JobRegistrationData With {
                .Id = 2,
                .Name = "Jane Smith",
                .FatherName = "William Smith",
                .Gender = "Female",
                .Mobile = "+91 8765432109",
                .WhatsappNumber = "+91 8765432109",
                .Email = "jane.smith@example.com",
                .DOB = "1998-08-22",
                .Age = "25",
                .MaritalStatus = "Married",
                .Religion = "Hindu",
                .Address = "456 Innovation Drive",
                .CurrentCity = "Chennai",
                .CurrentDistrict = "Chennai",
                .LanguagesKnown = "English, Hindi",
                .ComputerKnowledge = "MS Word, Tally",
                .TypingSkills = "English",
                .TechnicalSkills = "Data Analysis, SQL",
                .EducationHistory = New List(Of EducationDetail) From {
                    New EducationDetail With {.Level = "SSLC", .Institution = "DAV Public School", .Board = "CBSE", .PassingYear = "2014", .Percentage = "92%"},
                    New EducationDetail With {.Level = "+2", .Course = "Commerce", .Institution = "DAV Public School", .Board = "CBSE", .PassingYear = "2016", .Percentage = "88%"},
                    New EducationDetail With {.Level = "Under Graduate", .Course = "B.Com", .Institution = "Madras University", .Board = "Madras University", .PassingYear = "2019", .Percentage = "85%"},
                    New EducationDetail With {.Level = "Post Graduate", .Course = "MCA", .Institution = "Madras University", .Board = "Madras University", .PassingYear = "2021", .Percentage = "82%"}
                },
                .OtherEducation = "",
                .ExperienceLevel = "Experienced",
                .TotalYears = "2",
                .TotalMonths = "0",
                .ExperienceHistory = New List(Of ExperienceDetail) From {
                    New ExperienceDetail With {
                        .CompanyName = "DataWorks Inc",
                        .Location = "Chennai",
                        .FromDate = "Aug 2021",
                        .ToDate = "Present",
                        .TotalPeriods = "2 Years",
                        .Industries = "Analytics",
                        .Department = "Data Science",
                        .JobTitle = "Data Analyst",
                        .JobResponsibilities = "Created dashboards, analyzed user behavior data."
                    }
                },
                .CurrentJobStatus = "Notice Period",
                .PreferredJobType = "Full Time",
                .JobCategory = "Analytics / Data Science",
                .ExpectedJobRoles = "Data Analyst, Data Scientist",
                .LastDrawnSalary = ChrW(&H20B9) & " 50,000",
                .ExpectedSalary = ChrW(&H20B9) & " 70,000",
                .PreferredLocations = "Chennai, Remote"
            },
            New JobRegistrationData With {
                .Id = 3,
                .Name = "Rahul Sharma",
                .FatherName = "Anil Sharma",
                .Gender = "Male",
                .Mobile = "+91 7654321098",
                .WhatsappNumber = "+91 7654321098",
                .Email = "rahul.s@example.com",
                .DOB = "1999-11-05",
                .Age = "24",
                .MaritalStatus = "Single",
                .Religion = "Hindu",
                .Address = "789 Startup Avenue",
                .CurrentCity = "Hyderabad",
                .CurrentDistrict = "Hyderabad",
                .LanguagesKnown = "Telugu, English",
                .ComputerKnowledge = "MS Excel, MS Power Point",
                .TypingSkills = "English, Tamil",
                .TechnicalSkills = "React, Next.js",
                .EducationHistory = New List(Of EducationDetail) From {
                    New EducationDetail With {.Level = "SSLC", .Institution = "Global High School", .Board = "State Board", .PassingYear = "2015", .Percentage = "89%"},
                    New EducationDetail With {.Level = "Diploma", .Course = "Diploma in IT", .Institution = "Govt Polytechnic", .Board = "State Board", .PassingYear = "2018", .Percentage = "81%"},
                    New EducationDetail With {.Level = "Under Graduate", .Course = "B.Tech IT", .Institution = "JNTU", .Board = "JNTU", .PassingYear = "2021", .Percentage = "76%"}
                },
                .OtherEducation = "",
                .ExperienceLevel = "Fresher",
                .TotalYears = "0",
                .TotalMonths = "0",
                .ExperienceHistory = New List(Of ExperienceDetail)(),
                .CurrentJobStatus = "Fresher",
                .PreferredJobType = "Full Time or Internship",
                .JobCategory = "Web Development",
                .ExpectedJobRoles = "Frontend Developer, UI Developer",
                .LastDrawnSalary = "-",
                .ExpectedSalary = ChrW(&H20B9) & " 25,000",
                .PreferredLocations = "Hyderabad, Pune"
            }
        }
        
  End If
        ' Save to session so we can retrieve it in GetJobDataJson without reloading
        Session("JobRegistrations") = JobRegistrations
    End Sub

    Private Sub BindData()
        sql1 = "exec Pcoc_GetJobDeails "
        Dim cmd2 As New SqlCommand(sql1, con1)
        Dim da As New SqlDataAdapter(cmd2)
        Dim dt As New DataTable()
        da.Fill(dt)

        Dim filterList As New List(Of String)()

        If Not String.IsNullOrEmpty(txtFromDate.Text) Then
            filterList.Add("enteredon >= '" & txtFromDate.Text & " 00:00:00'")
        End If

        If Not String.IsNullOrEmpty(txtToDate.Text) Then
            filterList.Add("enteredon <= '" & txtToDate.Text & " 23:59:59'")
        End If

        If Not String.IsNullOrEmpty(txtSearch.Text) Then
            Dim searchVal As String = txtSearch.Text.Replace("'", "''")
            filterList.Add("(full_Name LIKE '%" & searchVal & "%' OR Mobile LIKE '%" & searchVal & "%')")
        End If

        Dim dv As New DataView(dt)
        If filterList.Count > 0 Then
            dv.RowFilter = String.Join(" AND ", filterList)
        End If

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

        rptJobs.DataSource = pds
        rptJobs.DataBind()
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

    Public Function GetJobDataJson() As String
        Dim data As List(Of JobRegistrationData) = TryCast(Session("JobRegistrations"), List(Of JobRegistrationData))
        If data Is Nothing Then Return "[]"
        
        Dim serializer As New JavaScriptSerializer()
        Return serializer.Serialize(data)
    End Function

End Class

Public Class JobRegistrationData
    Public Property Id As Integer
    ' Table fields
    Public Property Name As String
    Public Property Gender As String
    Public Property Mobile As String
    Public Property Email As String
    Public Property Qualification As String
    
    ' Personal
    Public Property DOB As String
    Public Property Age As String
    Public Property FatherName As String
    Public Property MaritalStatus As String
    Public Property Religion As String
    Public Property Address As String
    Public Property WhatsappNumber As String
    Public Property CurrentCity As String
    Public Property CurrentDistrict As String
    
    ' Skills & Languages
    Public Property LanguagesKnown As String
    Public Property ComputerKnowledge As String
    Public Property TypingSkills As String
    Public Property TechnicalSkills As String
    
    ' Education
    Public Property EducationHistory As List(Of EducationDetail)
    Public Property OtherEducation As String
    
    ' Experience
    Public Property ExperienceLevel As String
    Public Property TotalYears As String
    Public Property TotalMonths As String
    Public Property ExperienceHistory As List(Of ExperienceDetail)
    
    ' Preference
    Public Property CurrentJobStatus As String
    Public Property PreferredJobType As String
    Public Property JobCategory As String
    Public Property ExpectedJobRoles As String
    Public Property LastDrawnSalary As String
    Public Property ExpectedSalary As String
    Public Property PreferredLocations As String
End Class

Public Class EducationDetail
    Public Property Level As String
    Public Property Course As String
    Public Property Institution As String
    Public Property Board As String
    Public Property PassingYear As String
    Public Property Percentage As String
End Class

Public Class ExperienceDetail
    Public Property CompanyName As String
    Public Property Location As String
    Public Property FromDate As String
    Public Property ToDate As String
    Public Property TotalPeriods As String
    Public Property Industries As String
    Public Property Department As String
    Public Property JobTitle As String
    Public Property JobResponsibilities As String
End Class
