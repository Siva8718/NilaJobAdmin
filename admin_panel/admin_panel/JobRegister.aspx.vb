Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization

Partial Class admin_panel_JobRegister
    Inherits System.Web.UI.Page

    Public Property JobRegistrations As List(Of JobRegistrationData)

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            LoadMockData()
            BindData()
        End If
    End Sub

    Private Sub LoadMockData()
        ' This mock data represents what would normally be fetched from the database or Next.js API
        JobRegistrations = New List(Of JobRegistrationData) From {
            New JobRegistrationData With {
                .Id = 1,
                .Name = "John Doe",
                .Gender = "Male",
                .Mobile = "+91 9876543210",
                .Email = "john.doe@example.com",
                .DOB = "1995-05-12",
                .Address = "123 Tech Park, Bangalore",
                .Qualification = "B.E. Computer Science",
                .University = "Anna University",
                .PassedYear = "2017",
                .ExperienceText = "5 Years",
                .PrevCompany = "Tech Solutions Ltd",
                .PreferredRole = "Senior Software Engineer",
                .ExpectedSalary = "15 LPA"
            },
            New JobRegistrationData With {
                .Id = 2,
                .Name = "Jane Smith",
                .Gender = "Female",
                .Mobile = "+91 8765432109",
                .Email = "jane.smith@example.com",
                .DOB = "1998-08-22",
                .Address = "456 Innovation Drive, Chennai",
                .Qualification = "MCA",
                .University = "Madras University",
                .PassedYear = "2020",
                .ExperienceText = "2 Years",
                .PrevCompany = "DataWorks Inc",
                .PreferredRole = "Data Analyst",
                .ExpectedSalary = "8 LPA"
            },
            New JobRegistrationData With {
                .Id = 3,
                .Name = "Rahul Sharma",
                .Gender = "Male",
                .Mobile = "+91 7654321098",
                .Email = "rahul.s@example.com",
                .DOB = "1999-11-05",
                .Address = "789 Startup Avenue, Hyderabad",
                .Qualification = "B.Tech IT",
                .University = "JNTU",
                .PassedYear = "2021",
                .ExperienceText = "Fresher",
                .PrevCompany = "N/A",
                .PreferredRole = "Frontend Developer",
                .ExpectedSalary = "5 LPA"
            }
        }
        
        ' Save to session so we can retrieve it in GetJobDataJson without reloading
        Session("JobRegistrations") = JobRegistrations
    End Sub

    Private Sub BindData()
        rptJobs.DataSource = JobRegistrations
        rptJobs.DataBind()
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
    Public Property Address As String
    
    ' Education
    Public Property University As String
    Public Property PassedYear As String
    
    ' Experience
    Public Property ExperienceText As String
    Public Property PrevCompany As String
    
    ' Preference
    Public Property PreferredRole As String
    Public Property ExpectedSalary As String
End Class
