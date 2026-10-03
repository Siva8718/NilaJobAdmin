Imports System

Partial Class admin_panel_AdminMaster
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        ' Basic Authentication Check
        If Session("AdminUser") Is Nothing Then
            Response.Redirect("../Login.aspx")
        End If
    End Sub

    Protected Sub btnLogout_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLogout.Click
        Session.Clear()
        Session.Abandon()
        Response.Redirect("https://admin.nilajobs.com/Login.aspx")
    End Sub
End Class
