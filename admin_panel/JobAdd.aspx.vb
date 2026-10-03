Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Web.Services
Imports System.Text.Json
Imports Newtonsoft.Json

 public class Jobpost
       Public Property jobid As String
       Public Property cname As String
       Public Property jobtitle As String

Public Property Jobdesc As String
Public Property EmpType As String
Public Property Industry As String
Public Property Dept As String
Public Property Jbloc As String
Public Property District As String
Public Property Taluk As String
Public Property ShiftStart As String
Public Property ShiftEnd As String
Public Property Experiecne As String
Public Property Salarymin As String
Public Property Salarymax As String
Public Property Benefits As String
Public Property Vacancies As String
Public Property Agelimit As String
Public Property Qualificatoin As String
Public Property Computer As String
Public Property Skil As String
Public Property Mobile As String

Public Property Whatsapp As String
Public Property Contacttime As String
Public Property email As String
Public Property officeAddress As String
Public Property Gender As String
Public Property interviewTime As String
Public Property IsFresher As String
 Public Property candidatetype As String
Public Property Expmin As String
Public Property ExpMax As String  
Public Property salarytype As String  
Public Property phoneno As String  

 End Class
 


Partial Class admin_panel_JobAdd
    Inherits System.Web.UI.Page
 Dim jid as string 
Dim script as String   
Dim Sql1 as String 

  Public con  As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
 
	'jid=HttpContext.Current.Request.QueryString("id")
 

        If Not IsPostBack Then
 
        Dim dsjob as new DataSet()
 
	 		
        End If
    End Sub

 <WebMethod()>
Public Shared Function getjobJob(jid as string) As List(Of Jobpost)

  Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
    Dim dt As New DataTable()
        Dim jobList As New List(Of Jobpost)()
 
	  Dim query As String = "Proc_Jobdetails_Edit   " + jid.ToString()
	
        Using cmd As New SqlCommand(query, con1)
            Using adapter As New SqlDataAdapter(cmd)
              '  Try
                    ' Fill the DataTable with query results
                    adapter.Fill(dt)
	 For Each row As DataRow In dt.Rows
                            Dim job As New Jobpost()
	     		
			    job.jobid =  row("jobId") 
 
                            job.cname =    row("Compname").ToString()
                            job.jobtitle = row("jobtitle").ToString()


			    job.Jobdesc = row("Jobdesc").ToString()
			    job.EmpType = row("EmpType").ToString()
			    job.Industry = row("Industry").ToString()
			    job.Dept = row("Dept").ToString()

		 	   job.Jbloc = row("jloc").ToString()
 			job.District = row("District").ToString()
		
			    job.Taluk = row("Taluk").ToString()
			    job.ShiftStart = row("ShiftStart").ToString()
			    job.ShiftEnd = row("ShiftEnd").ToString()
			    job.Experiecne = row("Experiecne").ToString()
			    job.Salarymin = row("Salarymin").ToString()
			    job.Salarymax = row("Salarymax").ToString()
			    job.Benefits = row("Benefits").ToString()
			    job.Vacancies = row("Vacancies").ToString()
			    job.Agelimit = row("Agelimit").ToString()
			    job.Qualificatoin = row("Qualificatoin").ToString()
			    job.Computer = row("Computer").ToString()
			    job.Skil = row("Skil").ToString()
			    job.Mobile = row("Mobile").ToString()
			    job.Whatsapp = row("Whatsapp").ToString()
			  job.email = row("email").ToString()
			    job.Contacttime= row("Contacttime").ToString()
			    job.officeAddress = row("officeAddress").ToString()
			    job.Gender = row("Gender").ToString()	
		   	    job.interviewTime = row("interviewTime").ToString()
			    job.IsFresher = row("IsFresher").ToString()	
		 job.candidatetype  = row("Candidatetype").ToString()	
		 job.Expmin = row("Expmin").ToString()	
		 job.ExpMax= row("ExpMax").ToString()	
		job.salarytype= row("salarytype").ToString()	
		job.phoneno= row("phoneno").ToString()	
 
                            jobList.Add(job)
                        Next
              '  Catch ex As Exception
                    ' Handle exceptions (logging, alerts, etc.)
                   ' Console.WriteLine("Error: " & ex.Message)
               ' End Try
            End Using
        End Using
	'dim jdet = new List(Of Jobpost) 
	
	return jobList

End Function 

 
    <WebMethod()>
    Public Shared Function SaveJob(ByVal Cname As String,ByVal Jtitle As String,ByVal Jdesc As String ,ByVal Etype As String,ByVal Indus As String,ByVal Dept As String,ByVal Joloc As String,ByVal Dist As String,ByVal Taluk As String ,ByVal Stime As String,ByVal Totime  As String,ByVal expMin As String,ByVal expMax As String,ByVal salaryMin As String,ByVal benefits As String,ByVal vacancies As String,ByVal ageLimit As String,ByVal qual As String,ByVal cqual As String,ByVal skreq As String,ByVal mobile As String,ByVal whatsapp As String,ByVal contactTime As String,ByVal emailId As String,ByVal offadd As String, ByVal gender As String, ByVal interviewTime As String, ByVal jobid As String, ByVal candidateType As String, ByVal eMin As String, ByVal eMax As String, ByVal salaryMax As String, ByVal salarytype As String, ByVal phoneno As String) As String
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
cmd.Parameters.Add("@Salarymax", SqlDbType.VarChar, 100).Value = salaryMax    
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
	  cmd.Parameters.Add("@jid", SqlDbType.VarChar, 20).Value = jobid
	  cmd.Parameters.Add("@candidateType", SqlDbType.VarChar, 20).Value = candidateType
	  cmd.Parameters.Add("@Expmin", SqlDbType.VarChar, 20).Value = eMin
	  cmd.Parameters.Add("@ExpMax", SqlDbType.VarChar, 20).Value = eMax
	  cmd.Parameters.Add("@salarytype", SqlDbType.VarChar, 20).Value = salarytype
	  cmd.Parameters.Add("@phoneno", SqlDbType.VarChar, 20).Value = phoneno
	 cmd.Parameters.Add("@user", SqlDbType.VarChar, 20).Value   = HttpContext.Current.Session("Adminuser")  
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
