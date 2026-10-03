Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Partial Class admin_panel_Jobpost
    Inherits System.Web.UI.Page
Dim Sql1 as String 
Dim script as String   
  Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
 
      If  Not IsPostBack     Then 
	 

	 
 	
        End If
    End Sub
    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
 
    End Sub
End Class 