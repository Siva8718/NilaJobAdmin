Imports System

Partial Class admin_panel_Login
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Clear any existing session
            Session.Clear()
        End If
    End Sub

    Protected Sub btnLogin_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogin.Click
        Dim username As String = txtUsername.Text.Trim()
        Dim password As String = txtPassword.Text.Trim()

        ' Hardcoded login for demonstration
        If username = "admin" AndAlso password = "admin" Then
            Session("AdminUser") = username
            Response.Redirect("JobRegister.aspx")
        Else
            pnlError.Visible = True
            litErrorMsg.Text = "<i class='fas fa-exclamation-circle'></i> Invalid username or password."
        End If
    End Sub
End Class
