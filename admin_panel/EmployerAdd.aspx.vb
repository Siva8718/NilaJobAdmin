Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration

Partial Class admin_panel_EmployerAdd
    Inherits System.Web.UI.Page
Dim Sql1 as String 
Dim script as String   
  Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))
    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
 
      If  Not IsPostBack     Then 
	  script = "testmsg();"   
	  ClientScript.RegisterStartupScript(Me.GetType(), "RedirectScript", script, true) 
empState.Items.Add("Tamil Nadu")
empState.Items.Add("Kerala")
empState.Items.Add("karnadaka")

empDistrict1.Items.Add("Chennai")
empDistrict1.Items.Add("Madurai")
empDistrict1.Items.Add("Tirunelveli")

	 
 	
        End If
    End Sub
    Protected Sub btnSearch_Click(sender As Object, e As EventArgs)
'Response.Write(empDistrict1.Items(empDistrict1.SelectedIndex).Text )
Response.Write(empDistrict1.Text )
return
	Sql1="Pcoc_GetEmployerDeails '"
     Dim cmd As New SqlCommand(sql1, con1)
	cmd.Parameters.Add("@company_name", SqlDbType.VarChar, 50).Value = cmpName.Value
        cmd.Parameters.Add("@company_type", SqlDbType.Int).Value = cmpType.Value
	cmd.Parameters.Add("@industry", SqlDbType.VarChar, 50).Value = empIndustry.Value
	cmd.Parameters.Add("@company_website", SqlDbType.VarChar, 50).Value = cmpWebsite.Value
	cmd.Parameters.Add("@state", SqlDbType.VarChar, 50).Value = empState.Text
        cmd.Parameters.Add("@city", SqlDbType.Int).Value = empDistrict1.Items(empDistrict1.SelectedIndex).Text 
	cmd.Parameters.Add("@taluk", SqlDbType.VarChar, 50).Value = empTaluk.Value
        cmd.Parameters.Add("@contact_name", SqlDbType.Int).Value = cpName.Value
	cmd.Parameters.Add("@contact_mobile", SqlDbType.VarChar, 50).Value = cpMobile.Value
        cmd.Parameters.Add("@contact_email", SqlDbType.Int).Value = cpEmail.Value	
	cmd.Parameters.Add("@designation", SqlDbType.VarChar, 50).Value = cpDesignation.Value
        cmd.Parameters.Add("@password_hash", SqlDbType.Int).Value = cmpPassword.Value
	cmd.Parameters.Add("@Domain", SqlDbType.VarChar, 50).Value = ""
        cmd.Parameters.Add("@user", SqlDbType.Int).Value = ""
     con1.open()
     cmd.Executenonquery()
     con1.close()
    End Sub
End Class 