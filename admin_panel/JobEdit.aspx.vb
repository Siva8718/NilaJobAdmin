Imports System.Configuration
Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.Script.Serialization
Imports System.Web.Services

Partial Class admin_panel_JobEdit
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Dim jbid As String = Request.QueryString("jbid")
            hdnJobId.Value = jbid
            Dim empmapped As String = Request.QueryString("empmapped")
            If empmapped = "Yes" Then
                ScriptManager.RegisterStartupScript(
    Me.Page,
    Me.GetType(),
    "ShowMapped",
    "var btn=document.getElementById('btnOpenMapEmployer');" &
    "btn.disabled=true;" &
    "btn.classList.add('btn-mapped-disabled');" &
    "document.getElementById('lblAlreadyMapped').style.display='inline';",
    True
)

            End If
            If Not String.IsNullOrEmpty(jbid) Then
                LoadJobDetails(jbid)
                LoadMapEmployers()
            End If
        End If
    End Sub

    Private Sub ParseTime(fullTime As String, ByRef txtTime As TextBox, ByRef ddlAMPM As DropDownList)
        If String.IsNullOrEmpty(fullTime) Then Return
        Dim parts As String() = fullTime.Trim().Split(" "c)
        If parts.Length >= 2 Then
            txtTime.Text = parts(0)
            Try
                ddlAMPM.SelectedValue = parts(1).ToUpper()
            Catch ex As Exception
            End Try
        Else
            txtTime.Text = fullTime
        End If
    End Sub

    Private Sub ParseInterviewTime(fullTime As String, ByRef txtStart As TextBox, ByRef ddlStartAMPM As DropDownList, ByRef txtEnd As TextBox, ByRef ddlEndAMPM As DropDownList)
        If String.IsNullOrEmpty(fullTime) Then Return
        Dim parts As String() = fullTime.Split(New String() {" to "}, StringSplitOptions.None)
        If parts.Length > 0 Then ParseTime(parts(0), txtStart, ddlStartAMPM)
        If parts.Length > 1 Then ParseTime(parts(1), txtEnd, ddlEndAMPM)
    End Sub

    Private Sub ParseAgeLimit(fullAge As String, ByRef txtMin As TextBox, ByRef txtMax As TextBox)
        If String.IsNullOrEmpty(fullAge) Then Return
        Dim parts As String() = fullAge.Split(New String() {" to ", "-"}, StringSplitOptions.RemoveEmptyEntries)
        If parts.Length > 0 Then txtMin.Text = parts(0).Trim()
        If parts.Length > 1 Then txtMax.Text = parts(1).Trim()
    End Sub

    Private Sub LoadJobDetails(jbid As String)
        Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
        Dim dt As New DataTable()
        Dim query As String = "Proc_Jobdetails_Edit " + jbid.ToString()

        Using cmd As New SqlCommand(query, con1)
            Using adapter As New SqlDataAdapter(cmd)
                adapter.Fill(dt)

                If dt.Rows.Count > 0 Then
                    Dim row As DataRow = dt.Rows(0)

                    lblMainTitle.Text = row("jobtitle").ToString()

                    Dim isActive As Boolean = False

                    If Not IsDBNull(row("isactive")) Then

                        Dim activeValue As String = row("isactive").ToString().Trim()

                        If activeValue = "1" Then
                            isActive = True
                        Else
                            isActive = False
                        End If

                    End If

                    ' Set hidden job id
                    hdnJobId.Value = Request.QueryString("jbid")

                    ' Set toggle directly
                    chkJobActive.Checked = isActive

                    ScriptManager.RegisterStartupScript(
                        Me.Page,
                        Me.GetType(),
                        "SetJobStatus",
                        "setJobStatus(" & isActive.ToString().ToLower() & ");",
                        True
                    )

                    ' Company Details
                    lblCompanyName.Text = row("Compname").ToString()
                    lblIndustry.Text = row("Industry").ToString()
                    lblPhone.Text = row("phoneno").ToString()
                    lblMobile.Text = row("Mobile").ToString()
                    lblWhatsapp.Text = row("Whatsapp").ToString()
                    lblEmail.Text = row("email").ToString()
                    lblOfficeAddress.Text = row("officeAddress").ToString()

                    ' Populate Company Modal
                    txtCname.Text = row("Compname").ToString()
                    txtIndustry.Text = row("Industry").ToString()
                    txtPhone.Text = row("phoneno").ToString()
                    txtMobile.Text = row("Mobile").ToString()
                    txtWhatsapp.Text = row("Whatsapp").ToString()
                    txtEmail.Text = row("email").ToString()
                    txtAddress.Text = row("officeAddress").ToString()

                    ' Job Details
                    lblJobTitle.Text = row("jobtitle").ToString()
                    lblDept.Text = row("Dept").ToString()
                    lblEmpType.Text = row("EmpType").ToString()
                    lblJobLocation.Text = row("jloc").ToString()
                    lblDistrict.Text = row("District").ToString()
                    lblTaluk.Text = row("Taluk").ToString()

                    Dim salType As String = row("salarytype").ToString()
                    If salType = "Salary Monthly" Then
                        lblSalaryDetails.Text = salType & " (" & row("Salarymin").ToString() & " - " & row("Salarymax").ToString() & ")"
                    Else
                        lblSalaryDetails.Text = salType
                    End If

                    lblBenefits.Text = row("Benefits").ToString()
                    lblVacancies.Text = row("Vacancies").ToString()
                    lblJobDesc.Text = row("Jobdesc").ToString()

                    ' Populate Job Modal
                    txtJobTitle.Text = row("jobtitle").ToString()
                    txtDept.Text = row("Dept").ToString()
                    txtEmpType.Text = row("EmpType").ToString()
                    txtLocation.Text = row("jloc").ToString()
                    txtDistrict.Text = row("District").ToString()
                    txtTaluk.Text = row("Taluk").ToString()
                    txtSalaryType.Text = salType

                    txtSalaryMin.Text = row("Salarymin").ToString()
                    txtSalaryMax.Text = row("Salarymax").ToString()
                    txtBenefits.Text = row("Benefits").ToString()
                    txtVacancies.Text = row("Vacancies").ToString()
                    txtJobDesc.Text = row("Jobdesc").ToString()

                    ' Job Requirements
                    lblQualification.Text = row("Qualificatoin").ToString()
                    lblComputer.Text = row("Computer").ToString()
                    lblSkills.Text = row("Skil").ToString()

                    Dim expStr As String = row("Experiecne").ToString()
                    Dim expMin As String = row("Expmin").ToString()
                    Dim expMax As String = row("ExpMax").ToString()

                    If Not String.IsNullOrEmpty(expStr) AndAlso expStr <> "0" Then
                        lblExperience.Text = expStr & " years"
                    Else
                        lblExperience.Text = expMin & " - " & expMax & " years"
                    End If

                    lblAgeLimit.Text = row("Agelimit").ToString()
                    lblGender.Text = row("Gender").ToString()
                    lblCandidateType.Text = row("Candidatetype").ToString()

                    If row("IsFresher").ToString() = "1" Then
                        lblIsFresher.Text = "Yes"
                        chkIsFresher.Checked = True
                    Else
                        lblIsFresher.Text = "No"
                        chkIsFresher.Checked = False
                    End If

                    ' Populate Reqs Modal
                    txtQual.Text = row("Qualificatoin").ToString()
                    txtCompSkills.Text = row("Computer").ToString()
                    txtOtherSkills.Text = row("Skil").ToString()
                    txtExpMin.Text = row("Expmin").ToString()
                    txtExpMax.Text = row("ExpMax").ToString()

                    ParseAgeLimit(row("Agelimit").ToString(), txtAgeMin, txtAgeMax)

                    txtGender.Text = row("Gender").ToString()
                    txtCandidateType.Text = row("Candidatetype").ToString()
                End If
            End Using
        End Using
    End Sub

    <WebMethod()>
    Public Shared Function SaveCompanyDetails(jbid As String, cname As String, industry As String, dept As String, phone As String, mobile As String, whatsapp As String, email As String, address As String) As String
        Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
        Dim query As String = "UPDATE Emp_Jobposting SET Compname=@cname, Industry=@industry, Dept=@dept, phoneno=@phone, Mobile=@mobile, Whatsapp=@whatsapp, email=@email, officeAddress=@address, Modifiedon=getdate(),Modifiedby=@user WHERE jobId=@jbid"
        Using cmd As New SqlCommand(query, con1)
            cmd.Parameters.AddWithValue("@jbid", jbid)
            cmd.Parameters.AddWithValue("@cname", cname)
            cmd.Parameters.AddWithValue("@industry", industry)
            cmd.Parameters.AddWithValue("@dept", dept)
            cmd.Parameters.AddWithValue("@phone", phone)
            cmd.Parameters.AddWithValue("@mobile", mobile)
            cmd.Parameters.AddWithValue("@whatsapp", whatsapp)
            cmd.Parameters.AddWithValue("@email", email)
            cmd.Parameters.AddWithValue("@address", address)
            cmd.Parameters.AddWithValue("@user", HttpContext.Current.Session("Adminuser"))
            con1.Open()
            cmd.ExecuteNonQuery()
            con1.Close()
        End Using
        Return "Success"
    End Function

    <WebMethod()>
    Public Shared Function SaveJobDetails(jbid As String, jobTitle As String, empType As String, location As String, district As String, taluk As String, salaryType As String, salaryMin As String, salaryMax As String, benefits As String, vacancies As String, jobDesc As String) As String
        Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
        Dim query As String = "UPDATE Emp_Jobposting SET JobTitle=@jobTitle, EmpType=@empType, Joblocation=@location, District=@district, Taluk=@taluk, salarytype=@salaryType, Salarymin=@salaryMin, Salarymax=@salaryMax, Benefits=@benefits, Vacancies=@vacancies, Jobdesc=@jobDesc,Modifiedon=getdate(),Modifiedby=@user WHERE jobId=@jbid"
        Using cmd As New SqlCommand(query, con1)
            cmd.Parameters.AddWithValue("@jbid", jbid)
            cmd.Parameters.AddWithValue("@jobTitle", jobTitle)
            cmd.Parameters.AddWithValue("@empType", empType)
            cmd.Parameters.AddWithValue("@location", location)
            cmd.Parameters.AddWithValue("@district", district)
            cmd.Parameters.AddWithValue("@taluk", taluk)
            cmd.Parameters.AddWithValue("@salaryType", salaryType)
            cmd.Parameters.AddWithValue("@salaryMin", salaryMin)
            cmd.Parameters.AddWithValue("@salaryMax", salaryMax)
            cmd.Parameters.AddWithValue("@benefits", benefits)
            cmd.Parameters.AddWithValue("@vacancies", vacancies)
            cmd.Parameters.AddWithValue("@jobDesc", jobDesc)
            cmd.Parameters.AddWithValue("@user", HttpContext.Current.Session("Adminuser"))
            con1.Open()
            cmd.ExecuteNonQuery()
            con1.Close()
        End Using
        Return "Success"
    End Function

    <WebMethod()>
    Public Shared Function SaveJobReqs(jbid As String, qual As String, compSkills As String, otherSkills As String, expMin As String, expMax As String, ageLimit As String, gender As String, candidateType As String, isFresher As String) As String
        Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
        Dim query As String = "UPDATE Emp_Jobposting SET Qualificatoin=@qual, Computer=@compSkills, Skil=@otherSkills, Expmin=@expMin, ExpMax=@expMax, Agelimit=@ageLimit, Gender=@gender, Candidatetype=@candidateType, IsFresher=@isFresher,Modifiedon=getdate(),Modifiedby=@user WHERE jobId=@jbid"
        Using cmd As New SqlCommand(query, con1)
            cmd.Parameters.AddWithValue("@jbid", jbid)
            cmd.Parameters.AddWithValue("@qual", qual)
            cmd.Parameters.AddWithValue("@compSkills", compSkills)
            cmd.Parameters.AddWithValue("@otherSkills", otherSkills)
            cmd.Parameters.AddWithValue("@expMin", expMin)
            cmd.Parameters.AddWithValue("@expMax", expMax)
            cmd.Parameters.AddWithValue("@ageLimit", ageLimit)
            cmd.Parameters.AddWithValue("@gender", gender)
            cmd.Parameters.AddWithValue("@candidateType", candidateType)
            cmd.Parameters.AddWithValue("@isFresher", isFresher)
            cmd.Parameters.AddWithValue("@user", HttpContext.Current.Session("Adminuser"))
            con1.Open()
            cmd.ExecuteNonQuery()
            con1.Close()
        End Using
        Return "Success"
    End Function

    Private Sub LoadMapEmployers()
        Dim employers As New List(Of Dictionary(Of String, String))()
        Dim connectionString As String = ConfigurationManager.AppSettings("ConnectionString")

        Using con As New SqlConnection(connectionString)
            Dim query As String = "SELECT employer_code, company_name FROM employers ORDER BY id DESC"
            Using cmd As New SqlCommand(query, con)
                con.Open()
                Using reader As SqlDataReader = cmd.ExecuteReader()
                    While reader.Read()
                        Dim row As New Dictionary(Of String, String)
                        row("employer_code") = reader("employer_code").ToString()
                        row("company_name") = reader("company_name").ToString()
                        employers.Add(row)
                    End While
                End Using
            End Using
        End Using

        Dim json As String = (New JavaScriptSerializer()).Serialize(employers)
        Dim script As String = "window.addEventListener('load', function(){ bindMapEmployers(" & json & "); });"
        ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), "bindMapEmployers", script, True)

    End Sub

    Protected Sub btnMapEmployer_Click(sender As Object, e As EventArgs) Handles btnMapEmployer.Click
        Dim jbid As String = Request.QueryString("jbid")
        Dim empCode As String = hdnSelectedEmployerCodes.Value

        If String.IsNullOrEmpty(jbid) OrElse String.IsNullOrEmpty(empCode) Then Exit Sub

        Dim connectionString As String = ConfigurationManager.AppSettings("ConnectionString")
        Using con As New SqlConnection(connectionString)
            Using cmd As New SqlCommand("Proc_MapEmployer", con)
                cmd.CommandType = CommandType.StoredProcedure
                cmd.Parameters.AddWithValue("@JobID", jbid)
                cmd.Parameters.AddWithValue("@EmpCode", empCode)
                con.Open()
                cmd.ExecuteNonQuery()
            End Using
        End Using

        ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), "MapSuccess", "alert('Employer Mapped Successfully'); window.location='PostingJob.aspx';", True)
    End Sub



    <System.Web.Services.WebMethod()>
    Public Shared Function UpdateJobStatus(ByVal jobId As String, ByVal isActive As Integer) As String

        Try

            Dim sql As String = "UPDATE Emp_Jobposting SET isactive = @isactive WHERE jobid = @jobid"

            Using con As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

                Using cmd As New SqlCommand(sql, con)

                    cmd.Parameters.AddWithValue("@isactive", isActive)
                    cmd.Parameters.AddWithValue("@jobid", jobId)

                    con.Open()
                    cmd.ExecuteNonQuery()

                End Using
            End Using

            Return "Success"

        Catch ex As Exception

            Return "Error"

        End Try

    End Function



End Class
