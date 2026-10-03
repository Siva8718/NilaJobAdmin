Imports System
Imports System.Collections.Generic
Imports System.Web.Script.Serialization
Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_Login
    Inherits System.Web.UI.Page
Dim Sql1 as String 
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Clear any existing session
            Session.Clear()
        End If
    End Sub

    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogin.Click
        Dim username As String = txtUsername.Text.Trim()
        Dim password As String = txtPassword.Text.Trim()

  Dim con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
  sql1 = "exec Proc_getlogindetails '" + username  +"','"+ password  + "'"
 
        Dim cmd2 As New SqlCommand(sql1, con1)
        Dim da As New SqlDataAdapter(cmd2)
        Dim dt As New DataTable()
        da.Fill(dt)

	if dt.Rows.count >0 then  
            Session("AdminUser") = username
            Response.Redirect("/admin_panel/JobRegister.aspx")
        Else
            pnlError.Visible = True
            litErrorMsg.Text = "<i class='fas fa-exclamation-circle'></i> Invalid username or password."
        End If
    End Sub
End Class
