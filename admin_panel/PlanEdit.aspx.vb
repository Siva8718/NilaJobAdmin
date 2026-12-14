Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_PlanEdit
    Inherits System.Web.UI.Page

    Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Dim planId As String = Request.QueryString("planid")
            If Not String.IsNullOrEmpty(planId) AndAlso planId <> "0" Then
                hdnPlanId.Value = planId
                lblPageTitle.Text = "Edit Plan"
                LoadPlanDetails(planId)
            Else
                lblPageTitle.Text = "Add New Plan"
                chkIsvalid.Checked = True
            End If
        End If
    End Sub

    Private Sub LoadPlanDetails(planId As String)
        Dim cmd As New SqlCommand("Proc_GetPlanById", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@PlanId", planId)

        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            txtPlanname.Text = row("Planname").ToString()
            txtPlanDesc.Text = row("PlanDesc").ToString()
            ddlValidityMonth.SelectedValue = row("ValidityMonth").ToString()
            txtAmount.Text = row("Price").ToString()
            txtAllowedContact.Text = row("AllowedContact").ToString()
            txtRemarks.Text = row("Remarks").ToString()
            Dim isPopular As Boolean = (row("Ispouplar").ToString() = "True")
            rbPopularYes.Checked = isPopular
            rbPopularNo.Checked = Not isPopular
            chkIsvalid.Checked = (row("Isvalid").ToString() = "True")
        End If
    End Sub

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim planId As Integer = CInt(hdnPlanId.Value)
        Dim adminUser As String = Session("Adminuser").ToString()
        Dim mode As String = If(planId = 0, "Insert", "Update")

        Dim cmd As New SqlCommand("Proc_ManagePlan", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Mode", mode)
        cmd.Parameters.AddWithValue("@PlanId", If(planId = 0, CObj(DBNull.Value), CObj(planId)))
        cmd.Parameters.AddWithValue("@Planname", txtPlanname.Text.Trim())
        cmd.Parameters.AddWithValue("@PlanDesc", txtPlanDesc.Text.Trim())
        cmd.Parameters.AddWithValue("@ValidityMonth", CInt(ddlValidityMonth.SelectedValue))
        cmd.Parameters.AddWithValue("@AllowedContact", CInt(txtAllowedContact.Text.Trim()))
        cmd.Parameters.AddWithValue("@Remarks", txtRemarks.Text.Trim())
        cmd.Parameters.AddWithValue("@Ispouplar", rbPopularYes.Checked)
        cmd.Parameters.AddWithValue("@Isvalid", chkIsvalid.Checked)
        cmd.Parameters.AddWithValue("@ActionBy", adminUser)
        cmd.Parameters.AddWithValue("@Price", CInt(txtAmount.Text.Trim()))
        con1.Open()
        cmd.ExecuteNonQuery()
        con1.Close()

        Response.Redirect("PlanDetails.aspx")
    End Sub

End Class
