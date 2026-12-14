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
            txtValidityMonth.Text = row("ValidityMonth").ToString()
            txtAllowedContact.Text = row("AllowedContact").ToString()
            txtRemarks.Text = row("Remarks").ToString()
            Dim isPopular As Boolean = (row("Ispouplar").ToString() = "True")
            rbPopularYes.Checked = isPopular
            rbPopularNo.Checked = Not isPopular
            chkIsvalid.Checked = (row("Isvalid").ToString() = "True")
        End If
    End Sub

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim planId As Integer = 0

        Try
            If Not String.IsNullOrEmpty(hdnPlanId.Value) Then
                planId = CInt(hdnPlanId.Value)
            End If

            Dim planName As String = txtPlanname.Text.Trim()
            If planId = 0 Then

                Using checkCmd As New SqlCommand(
                "SELECT COUNT(1) FROM Master_Planname WHERE Planname = @Planname",
                con1)

                    checkCmd.Parameters.AddWithValue("@Planname", planName)

                    If con1.State <> ConnectionState.Open Then
                        con1.Open()
                    End If

                    Dim exists As Integer = Convert.ToInt32(
                    checkCmd.ExecuteScalar()
                )

                    'IMPORTANT: Close connection after duplicate check
                    con1.Close()

                    If exists > 0 Then

                        ClientScript.RegisterStartupScript(
                        Me.GetType(),
                        "DuplicatePlan",
                        "alert('Plan name already exists. Please enter a different plan name.');",
                        True
                    )

                        Return

                    End If

                End Using

            End If

            Dim adminUser As String = If(Session("Adminuser") IsNot Nothing,
                                     Session("Adminuser").ToString(),
                                     "")

            Dim mode As String = If(planId = 0, "Insert", "Update")

            Using cmd As New SqlCommand("Proc_ManagePlan", con1)
                cmd.CommandType = CommandType.StoredProcedure

                cmd.Parameters.AddWithValue("@Mode", mode)
                cmd.Parameters.AddWithValue("@PlanId",
                If(planId = 0, CObj(DBNull.Value), CObj(planId)))
                cmd.Parameters.AddWithValue("@Planname", txtPlanname.Text.Trim())
                cmd.Parameters.AddWithValue("@PlanDesc", txtPlanDesc.Text.Trim())
                cmd.Parameters.AddWithValue("@ValidityMonth",
                CInt(txtValidityMonth.Text.Trim()))
                cmd.Parameters.AddWithValue("@AllowedContact",
                CInt(txtAllowedContact.Text.Trim()))
                cmd.Parameters.AddWithValue("@Remarks", txtRemarks.Text.Trim())
                cmd.Parameters.AddWithValue("@Ispouplar", rbPopularYes.Checked)
                cmd.Parameters.AddWithValue("@Isvalid", chkIsvalid.Checked)
                cmd.Parameters.AddWithValue("@ActionBy", adminUser)

                If con1.State <> ConnectionState.Open Then
                    con1.Open()
                End If
                cmd.ExecuteNonQuery()
            End Using

            'Show success message and redirect
            If mode = "Insert" Then
                ClientScript.RegisterStartupScript(
                Me.GetType(),
                "SavedAlert",
                "alert('Saved successfully'); window.location='PlanDetails.aspx';",
                True
            )
            Else
                ClientScript.RegisterStartupScript(
                Me.GetType(),
                "UpdatedAlert",
                "alert('Updated successfully'); window.location='PlanDetails.aspx';",
                True
            )
            End If

        Catch ex As Exception

            'Close connection if an error occurs
            If con1.State = ConnectionState.Open Then
                con1.Close()
            End If

            Dim errorMessage As String = ex.Message.Replace("'", "\'")

            ClientScript.RegisterStartupScript(
            Me.GetType(),
            "ErrorAlert",
            "alert('Error: " & errorMessage & "');",
            True
        )

        Finally

            'Always make sure connection is closed
            If con1.State = ConnectionState.Open Then
                con1.Close()
            End If

        End Try
    End Sub


End Class
