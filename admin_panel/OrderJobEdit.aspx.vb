Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_OrderJobEdit
    Inherits System.Web.UI.Page

    Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            Dim fromPaid As Boolean = (Request.QueryString("from") = "paid")
            Dim jobDetailId As String = Request.QueryString("jobdetailid")

            hdnOrderId.Value = If(String.IsNullOrEmpty(jobDetailId), "0", jobDetailId)

            Dim backUrl As String
            If fromPaid Then
                backUrl = "PaidJobCustomer.aspx?orderid=" & jobDetailId
                ViewState("FromPaid") = True
            Else
                backUrl = "OrderJobDetails.aspx?orderid=" & jobDetailId
            End If
            lnkBack.NavigateUrl = backUrl
            lnkCancel.NavigateUrl = backUrl

            If Not String.IsNullOrEmpty(jobDetailId) AndAlso jobDetailId <> "0" Then
                hdnJobDetailId.Value = jobDetailId
                lblPageTitle.Text = "Edit Job"
                LoadJobDetails(jobDetailId)
            Else
                lblPageTitle.Text = "Add Job"
            End If
        End If
    End Sub

    Private Sub LoadJobDetails(jobDetailId As String)
        Dim cmd As New SqlCommand("Proc_GetOrderJobById", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@JobDetailId", CInt(jobDetailId))
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            Dim empCode As String = row("EmployerCode").ToString()
            txtEmployerCode.Text = empCode
            hdnSelectedEmpCode.Value = empCode
            LookupCompanyName(empCode)
            BindJobs(empCode)
            ' Pre-select job
            Dim jobCode As String = row("Jobcode").ToString()
            For Each li As ListItem In ddlJob.Items
                If li.Value.StartsWith(jobCode & "|") Then
                    ddlJob.SelectedValue = li.Value
                    hdnSelectedJobValue.Value = li.Value
                    Dim parts() As String = li.Value.Split("|"c)
                    If parts.Length >= 2 Then txtJobTitle.Text = parts(1)
                    Exit For
                End If
            Next
            txtPaymentMode.Text = If(row.Table.Columns.Contains("PaymentMode") AndAlso row("PaymentMode") IsNot DBNull.Value, row("PaymentMode").ToString(), "")
            txtPaymentDate.Text = If(row.Table.Columns.Contains("PaymentDate") AndAlso row("PaymentDate") IsNot DBNull.Value, Convert.ToDateTime(row("PaymentDate")).ToString("yyyy-MM-dd"), "")
            txtEffectiveDate.Text = If(row("EffectiveDate") Is DBNull.Value, "", Convert.ToDateTime(row("EffectiveDate")).ToString("yyyy-MM-dd"))
            txtExpiryDate.Text = If(row("ExpiryDate") Is DBNull.Value, "", Convert.ToDateTime(row("ExpiryDate")).ToString("yyyy-MM-dd"))
            txtAmount.Text = row("Amount").ToString()
            ddlStatus.SelectedValue = row("Status").ToString()
        End If
    End Sub

    Protected Sub btnLookupEmp_Click(sender As Object, e As EventArgs)
        Dim code As String = txtEmployerCode.Text.Trim()
        hdnSelectedEmpCode.Value = code
        If String.IsNullOrEmpty(code) Then
            txtCompanyName.Text = ""
            ddlJob.Items.Clear()
            Return
        End If
        Dim found As Boolean = LookupCompanyName(code)
        If found Then
            BindJobs(code)
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "empMsg", "showEmpMsg('Company found.','success');", True)
        Else
            ddlJob.Items.Clear()
            ddlJob.Items.Add(New ListItem("-- Select Job --", ""))
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "empMsg",
                "showEmpMsg('Employer code not found.','error'); document.getElementById('" & txtEmployerCode.ClientID & "').classList.add('field-error');", True)
        End If
    End Sub

    Private Function LookupCompanyName(code As String) As Boolean
        Dim cmd As New SqlCommand("Proc_GetCompanies", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", code)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        Dim match As DataRow = dt.AsEnumerable().FirstOrDefault(Function(r) r("CompanyCode").ToString().Equals(code, StringComparison.OrdinalIgnoreCase))
        If match IsNot Nothing Then
            txtCompanyName.Text = match("CompanyName").ToString()
            Return True
        End If
        txtCompanyName.Text = ""
        Return False
    End Function

    Private Sub BindJobs(empCode As String)
        Dim cmd As New SqlCommand("Proc_GetJobsByEmpId", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", empCode)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        ddlJob.Items.Clear()
        ddlJob.Items.Add(New ListItem("-- Select Job --", ""))
        For Each row As DataRow In dt.Rows
            ddlJob.Items.Add(New ListItem(row("JOBID").ToString() & " - " & row("JobTitle").ToString(),
                row("JOBID").ToString() & "|" & row("JobTitle").ToString() & "|" & row("employer_code").ToString()))
        Next
    End Sub

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        If String.IsNullOrEmpty(hdnSelectedEmpCode.Value) Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "empErr",
                "showEmpMsg('Please enter a valid Employer Code before saving.','error');", True)
            Return
        End If

        Dim selectedJobVal As String = hdnSelectedJobValue.Value
        If String.IsNullOrEmpty(selectedJobVal) Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "jobErr",
                "alert('Please select a Job Code.');", True)
            Return
        End If

        Dim parts() As String = selectedJobVal.Split("|"c)
        Dim jobCode As String = parts(0)
        Dim jobTitle As String = If(parts.Length >= 2, parts(1), "")
        Dim jobDetailId As Integer = CInt(hdnJobDetailId.Value)
        Dim orderId As Integer = CInt(hdnOrderId.Value)
        Dim adminUser As String = Session("Adminuser").ToString()

        Dim cmd As New SqlCommand("Proc_ManageOrderJob", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Mode", If(jobDetailId = 0, "Insert", "Update"))
        cmd.Parameters.AddWithValue("@JobDetailId", If(jobDetailId = 0, CObj(DBNull.Value), CObj(jobDetailId)))
        cmd.Parameters.AddWithValue("@OrderId", orderId)
        cmd.Parameters.AddWithValue("@EmployerCode", hdnSelectedEmpCode.Value)
        cmd.Parameters.AddWithValue("@Jobcode", jobCode)
        cmd.Parameters.AddWithValue("@JobTitle", jobTitle)
        cmd.Parameters.AddWithValue("@PaymentMode", If(String.IsNullOrEmpty(txtPaymentMode.Text), CObj(DBNull.Value), CObj(txtPaymentMode.Text.Trim())))
        cmd.Parameters.AddWithValue("@PaymentDate", If(String.IsNullOrEmpty(txtPaymentDate.Text), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtPaymentDate.Text))))
        cmd.Parameters.AddWithValue("@EffectiveDate", If(String.IsNullOrEmpty(txtEffectiveDate.Text), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtEffectiveDate.Text))))
        cmd.Parameters.AddWithValue("@ExpiryDate", If(String.IsNullOrEmpty(txtExpiryDate.Text), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtExpiryDate.Text))))
        cmd.Parameters.AddWithValue("@Amount", If(String.IsNullOrEmpty(txtAmount.Text), CObj(DBNull.Value), CObj(CDec(txtAmount.Text.Trim()))))
        cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue)

        con1.Open()
        cmd.ExecuteNonQuery()
        con1.Close()

        Dim fromPaid As Boolean = CBool(If(ViewState("FromPaid"), False))
        Dim redirectUrl As String = If(fromPaid, "PaidJobCustomer.aspx?orderid=" & orderId, "OrderJobDetails.aspx?orderid=" & orderId)
        Response.Redirect(redirectUrl)
    End Sub

End Class
