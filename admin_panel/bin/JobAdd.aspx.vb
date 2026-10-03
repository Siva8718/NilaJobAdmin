Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Web.Services
Imports System.Text.Json
Imports Newtonsoft.Json

Partial Class admin_panel_JobAdd
    Inherits System.Web.UI.Page

Dim script as String   
Dim Sql1 as String  
  Public con  As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then

	Dim id as string  
        Dim dsjob as new DataSet()

	id =Request.Querystring("id")
	if not String.IsNullOrEmpty(id)   
	sql1 = "exec Proc_GetProfiledetails " & id .ToString()
            Dim cmd  As New SqlCommand(sql1, con )
	con.open()
	  Using sdr As SqlDataReader = cmd.ExecuteReader()

        While sdr.Read()

	  End While
	con.close()
  End Using
	End if 		
        End If
    End Sub

    'Protected Sub btnSaveJob_Click(sender As Object, e As EventArgs) Handles btnSaveJob.Click
        ' Add backend save logic here later
    'End Sub

    <WebMethod()>
    Public Shared Function SaveJob(ByVal Cname As String,ByVal Jtitle As String,ByVal Jdesc As String ,ByVal Etype As String,ByVal Indus As String,ByVal Dept As String,ByVal Joloc As String,ByVal Dist As String,ByVal Taluk As String ,ByVal Stime As String,ByVal Totime  As String,ByVal expMin As String,ByVal expMax As String,ByVal salaryMin As String,ByVal benefits As String,ByVal vacancies As String,ByVal ageLimit As String,ByVal qual As String,ByVal cqual As String,ByVal skreq As String,ByVal mobile As String,ByVal whatsapp As String,ByVal contactTime As String,ByVal emailId As String,ByVal offadd As String, ByVal gender As String, ByVal interviewTime As String) As String
     Dim Sql1 as String 
  Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
	Sql1="Proc_Jobinsert "
   
        Dim cmd As New SqlCommand(sql1, con1)
	cmd.Parameters.Add("@Compname", SqlDbType.VarChar, 50).Value = Cname 
        cmd.Parameters.Add("@JobTitle", SqlDbType.VarChar,100).Value = Jtitle 
	cmd.Parameters.Add("@Jobdesc", SqlDbType.VarChar, 1000).Value = Jdesc
	cmd.Parameters.Add("@EmpType", SqlDbType.VarChar, 50).Value =  Etype
	cmd.Parameters.Add("@Industry", SqlDbType.VarChar, 100).Value = Indus
        cmd.Parameters.Add("@Dept", SqlDbType.VarChar,100).Value = Dept
	cmd.Parameters.Add("@Joblocation", SqlDbType.VarChar, 100).Value = Joloc
        cmd.Parameters.Add("@District", SqlDbType.VarChar,100).Value = Dist
	cmd.Parameters.Add("@Taluk", SqlDbType.VarChar, 100).Value = Taluk
        cmd.Parameters.Add("@ShiftStart", SqlDbType.VarChar,100).Value = Stime	
	cmd.Parameters.Add("@ShiftEnd", SqlDbType.VarChar, 100).Value = Totime 
        cmd.Parameters.Add("@Experiecne", SqlDbType.VarChar,100).Value = expMin
cmd.Parameters.Add("@Salarymin", SqlDbType.VarChar, 100).Value = salaryMin 
cmd.Parameters.Add("@Salarymax", SqlDbType.VarChar, 100).Value = salaryMin    
cmd.Parameters.Add("@Vacancies", SqlDbType.VarChar, 100).Value = vacancies 
	cmd.Parameters.Add("@Benefits", SqlDbType.VarChar, 100).Value = benefits
        cmd.Parameters.Add("@Agelimit", SqlDbType.VarChar,100).Value = ageLimit
        cmd.Parameters.Add("@Qualificatoin", SqlDbType.VarChar,100).Value = qual
        cmd.Parameters.Add("@Computer", SqlDbType.VarChar,300).Value = cqual 
        cmd.Parameters.Add("@Skil", SqlDbType.VarChar,1000).Value = skreq
        cmd.Parameters.Add("@Mobile", SqlDbType.VarChar,20).Value = mobile
        cmd.Parameters.Add("@Whatsapp", SqlDbType.VarChar,20).Value = whatsapp
        cmd.Parameters.Add("@Contacttime", SqlDbType.VarChar,20).Value = contactTime 
        cmd.Parameters.Add("@email", SqlDbType.VarChar,200).Value =emailId 
        cmd.Parameters.Add("@officeAddress", SqlDbType.VarChar,500).Value = offadd
        cmd.Parameters.Add("@Gender", SqlDbType.VarChar, 20).Value = gender
        cmd.Parameters.Add("@InterviewTime", SqlDbType.VarChar, 100).Value = interviewTime
               cmd.CommandType = CommandType.StoredProcedure

	     con1.open()
     cmd.Executenonquery()
     con1.close()


  '  Dim fruitArray() As String = JsonConvert.DeserializeObject(Of String())(clientName)
  'Dim jsonString As String = "[""Apple"", ""Banana"", ""Orange""]"
	'Dim jsonString As String = "["+clientName+"]"
        
'	    Dim fruitArray() As String = JsonConvert.DeserializeObject(Of String())(clientName)
   
        Return " Saved successfully on  " & Cname  &  Jtitle & Jdesc 
    End Function
End Class
