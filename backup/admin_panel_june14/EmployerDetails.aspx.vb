Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_EmployerDetails
    Inherits System.Web.UI.Page
Dim Sql1 as String  
  Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
BindData()
    End Sub

 Private Sub BindData()
	Dim id as string 
        Dim dsemp as new DataSet()

	id =Request.Querystring("id")
	sql1 = "exec Proc_GetEmployerdetails " & id.ToString()
 
            Dim cmd2 As New SqlCommand(sql1, con1)
 	Dim adapter As new SqlDataAdapter(cmd2) 	
	adapter.Fill(dsemp , "Employeer")
        rptemp.DataSource = dsemp.Tables(0)
        rptemp.DataBind()
	
	 
    End Sub
End Class
