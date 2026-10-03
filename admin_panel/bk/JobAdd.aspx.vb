Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Partial Class admin_panel_JobAdd
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            ' Initialization if needed
        End If
    End Sub

    Protected Sub btnSaveJob_Click(sender As Object, e As EventArgs) Handles btnSaveJob.Click
        ' Add backend save logic here later
    End Sub

End Class
