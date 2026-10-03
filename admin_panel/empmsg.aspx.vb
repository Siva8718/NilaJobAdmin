Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration
Imports System.Web.Services
Imports System.Text.Json
Imports Newtonsoft.Json
 

Partial Class admin_panel_JobAdd
    Inherits System.Web.UI.Page
 

  Public con  As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
 
 
    End Sub
  
End Class
