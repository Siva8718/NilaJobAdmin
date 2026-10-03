Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient
Partial Class admin_panel_JobDetails
    Inherits System.Web.UI.Page
Dim Sql1 as String  
  Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
BindData()
    End Sub

  Private Sub BindData()
	Dim id as string 
        Dim dsjob as new DataSet()

	id =Request.Querystring("id")
	sql1 = "exec Proc_GetProfiledetails " & id .ToString()
            Dim cmd2 As New SqlCommand(sql1, con1)
 	Dim adapter As new SqlDataAdapter(cmd2) 	
	adapter.Fill(dsjob , "Employees")
        rptJobs.DataSource = dsjob.Tables(0)
        rptJobs.DataBind()
	
	dgedu.DataSource = dsjob.Tables(1)
        dgedu.DataBind()

	dgexp.DataSource = dsjob.Tables(2)
        dgexp.DataBind()
        rptpre.DataSource = dsjob.Tables(3)
	rptpre.DataBind()
    End Sub
End Class
