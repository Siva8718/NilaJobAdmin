Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports System.Web.Script.Serialization

Partial Class admin_panel_JobRegister
    Inherits System.Web.UI.Page
    Dim Sql1 As String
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
            BindData()
        End If

        If Not String.IsNullOrEmpty(Request.QueryString("downloadFile")) Then

            Dim filePath As String = Request.QueryString("downloadFile")

            If File.Exists(filePath) Then

                Dim fileName As String = Path.GetFileName(filePath)
                Dim contentType As String = MimeMapping.GetMimeMapping(fileName)

                Response.Clear()
                Response.ContentType = contentType
                Response.AddHeader("Content-Disposition",
                                   "attachment; filename=""" & fileName & """")
                Response.TransmitFile(filePath)
                Response.End()

            Else

                Response.StatusCode = 404
                Response.Write("File not found.")
                Response.End()

            End If

        End If
    End Sub



    Private Sub BindData()
        Sql1 = "exec Pcoc_GetJobDeails '" + txtFromDate.Text + "','" + txtToDate.Text + "','" + txtSearch.Text + "'"

        Dim cmd2 As New SqlCommand(Sql1, con1)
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

        rptJobs.DataSource = pds
        rptJobs.DataBind()
    End Sub

    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
        CurrentPage = 0
        BindData()
    End Sub
    Protected Sub Lnk_but_del_Click(ByVal sender As Object, ByVal e As EventArgs)
        'Determine the RowIndex of the Row whose Button was clicked.
        '   Dim rowIndex As Integer = TryCast(TryCast(sender, LinkButton).NamingContainer, RepeaterItem)'.RowIndex
        Dim btn As Button = CType(sender, Button)

        Dim row As RepeaterItem = CType(btn.NamingContainer, RepeaterItem)

        Dim lblref As Label = CType(row.FindControl("lblPrice"), Label)

        If lblref IsNot Nothing Then
            Sql1 = "exec proc_Deleteuserprofile '" + lblref.Text + "'"

            Dim cmd2 As New SqlCommand(Sql1, con1)
            con1.Open()
            cmd2.ExecuteNonQuery()
            con1.Close()
            BindData()
        End If
    End Sub
    Protected Sub btnClear_Click(sender As Object, e As EventArgs)
        txtFromDate.Text = ""
        txtToDate.Text = ""
        txtSearch.Text = ""
        CurrentPage = 0
        BindData()
    End Sub

    Protected Sub btndelete_Click(sender As Object, e As EventArgs)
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
