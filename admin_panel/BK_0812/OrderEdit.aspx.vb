Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_OrderEdit
    Inherits System.Web.UI.Page

    Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    ' ViewState job list as DataTable
    Private Property JobTable As DataTable
        Get
            If ViewState("JobTable") Is Nothing Then
                Dim dt As New DataTable()
                dt.Columns.Add("RowIndex", GetType(Integer))
                dt.Columns.Add("Jobcode")
                dt.Columns.Add("JobTitle")
                dt.Columns.Add("PaymentMode")
                dt.Columns.Add("PaymentDate")
                dt.Columns.Add("PaymentDateRaw")
                dt.Columns.Add("EffectiveDate")
                dt.Columns.Add("ExpiryDate")
                dt.Columns.Add("EffectiveDateRaw")
                dt.Columns.Add("ExpiryDateRaw")
                dt.Columns.Add("Amount")
                dt.Columns.Add("Status")
                ViewState("JobTable") = dt
            End If
            Return CType(ViewState("JobTable"), DataTable)
        End Get
        Set(value As DataTable)
            ViewState("JobTable") = value
        End Set
    End Property

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            BindCompanies()
            BindEmployerCodes()
            BindSchemes()
            Dim fromPaid As Boolean = (Request.QueryString("from") = "paid")
            Dim backUrl As String = If(fromPaid, "PaidCustomer.aspx", "OrderDetails.aspx")
            lnkBack.NavigateUrl = backUrl
            lnkCancel.NavigateUrl = backUrl
            If fromPaid Then
                divStatus.Visible = False
                ViewState("FromPaid") = True
            End If
            Dim orderId As String = Request.QueryString("orderid")
            If Not String.IsNullOrEmpty(orderId) AndAlso orderId <> "0" Then
                hdnOrderId.Value = orderId
                lblPageTitle.Text = "Edit Order"
                LoadOrderDetails(orderId)
                If Not String.IsNullOrEmpty(txtExpiryDate.Value) Then
                    Dim expDisplay As String = Convert.ToDateTime(txtExpiryDate.Value).ToString("dd-MM-yyyy")
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "setExpiry",
                        "(function(){ var el=document.getElementById('txtExpiryDateDisplay'); if(el) el.value='" & expDisplay & "'; })();", True)
                End If
                LoadJobDetailsFromDB(orderId)
            Else
                lblPageTitle.Text = "Add New Order"
                txtPaymentDate.Text = DateTime.Now.ToString("yyyy-MM-dd")
                ddlStatus.SelectedValue = "Pending"
            End If
            BindJobGrid()
        End If
    End Sub

    Private Sub BindCompanies()
        Dim cmd As New SqlCommand("Proc_GetCompanies", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", "")
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        ddlCompany.Items.Clear()
        ddlCompany.Items.Add(New ListItem("-- Select Company --", ""))
        For Each row As DataRow In dt.Rows
            ddlCompany.Items.Add(New ListItem(row("CompanyName").ToString(), row("CompanyCode").ToString()))
        Next
    End Sub

    Private Sub BindEmployerCodes()
        Dim cmd As New SqlCommand("Proc_GetCompanies", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", "")
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        ddlEmployerCode.Items.Clear()
        ddlEmployerCode.Items.Add(New ListItem("-- Select Employer Code --", ""))
        For Each row As DataRow In dt.Rows
            ddlEmployerCode.Items.Add(New ListItem(row("CompanyCode").ToString(), row("CompanyCode").ToString()))
        Next
    End Sub

    Private Sub BindSchemes()
        Dim cmd As New SqlCommand("Proc_GetSchemes", con1)
        cmd.CommandType = CommandType.StoredProcedure
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        ddlScheme.Items.Clear()
        ddlScheme.Items.Add(New ListItem("-- Select Scheme --", ""))
        For Each row As DataRow In dt.Rows
            ddlScheme.Items.Add(New ListItem(row("Planname").ToString(), row("PlanId").ToString()))
        Next
    End Sub

    Protected Sub ddlCompany_SelectedIndexChanged(sender As Object, e As EventArgs)
        If ddlCompany.SelectedIndex > 0 Then
            lblCompanyCode.Text = ddlCompany.SelectedValue
            Dim match As ListItem = ddlEmployerCode.Items.FindByValue(ddlCompany.SelectedValue)
            If match IsNot Nothing Then ddlEmployerCode.SelectedValue = ddlCompany.SelectedValue
            hdnSelectedEmpCode.Value = ddlCompany.SelectedValue
            ViewState("LastEmpCode") = ddlCompany.SelectedValue
        Else
            lblCompanyCode.Text = "-"
            ddlEmployerCode.SelectedIndex = 0
            hdnSelectedEmpCode.Value = ""
            ViewState("LastEmpCode") = ""
        End If
        BindJobGrid()
    End Sub

    Protected Sub ddlEmployerCode_SelectedIndexChanged(sender As Object, e As EventArgs)
        If ddlEmployerCode.SelectedIndex > 0 Then
            Dim match As ListItem = ddlCompany.Items.FindByValue(ddlEmployerCode.SelectedValue)
            If match IsNot Nothing Then
                ddlCompany.SelectedValue = ddlEmployerCode.SelectedValue
                lblCompanyCode.Text = ddlEmployerCode.SelectedValue
            End If
            hdnSelectedEmpCode.Value = ddlEmployerCode.SelectedValue
            ViewState("LastEmpCode") = ddlEmployerCode.SelectedValue
        Else
            ddlCompany.SelectedIndex = 0
            lblCompanyCode.Text = "-"
            hdnSelectedEmpCode.Value = ""
            ViewState("LastEmpCode") = ""
        End If
        BindJobGrid()
    End Sub

    Protected Sub ddlScheme_SelectedIndexChanged(sender As Object, e As EventArgs)
        txtAmount.Text = ""
        ddlValidityMonth.SelectedIndex = 0
        txtAllowedContact.Text = ""
        If Not String.IsNullOrEmpty(ddlScheme.SelectedValue) Then
            Dim cmd As New SqlCommand("Proc_GetSchemeById", con1)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.AddWithValue("@PlanId", CInt(ddlScheme.SelectedValue))
            Dim da As New SqlDataAdapter(cmd)
            Dim dt As New DataTable()
            da.Fill(dt)
            If dt.Rows.Count > 0 Then
                txtAmount.Text = dt.Rows(0)("Amount").ToString()
                Dim validity As String = dt.Rows(0)("ValidityMonth").ToString()
                Dim liValidity As ListItem = ddlValidityMonth.Items.FindByValue(validity)
                If liValidity IsNot Nothing Then ddlValidityMonth.SelectedValue = validity
                txtAllowedContact.Text = dt.Rows(0)("AllowedContact").ToString()
                CalcExpiryDate()
                If Not String.IsNullOrEmpty(txtExpiryDate.Value) Then
                    Dim expDisplay As String = Convert.ToDateTime(txtExpiryDate.Value).ToString("dd-MM-yyyy")
                    ScriptManager.RegisterStartupScript(Me, Me.GetType(), "setExpiry",
                        "(function(){ var el=document.getElementById('txtExpiryDateDisplay'); if(el) el.value='" & expDisplay & "'; })();", True)
                End If
            End If
        End If
    End Sub

    Private Sub CalcExpiryDate()
        If Not String.IsNullOrEmpty(txtPaymentDate.Text) AndAlso Not String.IsNullOrEmpty(ddlValidityMonth.SelectedValue) Then
            Dim payDate As DateTime = Convert.ToDateTime(txtPaymentDate.Text)
            Dim months As Integer = CInt(ddlValidityMonth.SelectedValue)
            txtExpiryDate.Value = payDate.AddDays(months * 30).ToString("yyyy-MM-dd")
        End If
    End Sub

    Private Sub LoadOrderDetails(orderId As String)
        Dim cmd As New SqlCommand("Proc_GetOrderById", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@OrderId", orderId)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        If dt.Rows.Count > 0 Then
            Dim row As DataRow = dt.Rows(0)
            ddlCompany.SelectedValue = row("Companycode").ToString()
            lblCompanyCode.Text = row("Companycode").ToString()
            ddlEmployerCode.SelectedValue = row("Companycode").ToString()
            Dim jobcode As String = row("Jobcode").ToString()
            For Each li As ListItem In ddlJob.Items
                If li.Value.StartsWith(jobcode & "|") Then
                    li.Selected = True
                    txtJobTitle.Text = li.Value.Split("|"c)(1)
                    Exit For
                End If
            Next
            txtLocation.Text = row("Location").ToString()
            txtModeOfPayment.Text = row("PaymentMode").ToString()
            ddlScheme.SelectedValue = row("Planid").ToString()
            txtAmount.Text = row("Amount").ToString()
            Dim validity As String = row("Validymonth").ToString()
            Dim liValidity As ListItem = ddlValidityMonth.Items.FindByValue(validity)
            If liValidity IsNot Nothing Then ddlValidityMonth.SelectedValue = validity
            txtAllowedContact.Text = row("Allowedcontact").ToString()
            txtAdditionalContact.Text = If(row.Table.Columns.Contains("AdditionalContact") AndAlso row("AdditionalContact") IsNot DBNull.Value, row("AdditionalContact").ToString(), "")
            txtPaidAmount.Text = row("PaidAmount").ToString()
            txtStaffName.Text = row("Staffname").ToString()
            txtPaymentDate.Text = If(row("PaymentDate") Is DBNull.Value, DateTime.Now.ToString("yyyy-MM-dd"), Convert.ToDateTime(row("PaymentDate")).ToString("yyyy-MM-dd"))
            txtExpiryDate.Value = If(row("Expirydate") Is DBNull.Value, "", Convert.ToDateTime(row("Expirydate")).ToString("yyyy-MM-dd"))
            ddlStatus.SelectedValue = row("Status").ToString()
        End If
    End Sub

    ' Load existing job details from DB into ViewState on edit
    Private Sub LoadJobDetailsFromDB(orderId As String)
        Dim cmd As New SqlCommand("Proc_GetOrderJobDetails", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@OrderId", CInt(orderId))
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        Dim jt As DataTable = JobTable
        jt.Rows.Clear()
        Dim idx As Integer = 0
        For Each row As DataRow In dt.Rows
            Dim effRaw As String = If(row("EffectiveDate") Is DBNull.Value, "", Convert.ToDateTime(row("EffectiveDate")).ToString("yyyy-MM-dd"))
            Dim expRaw As String = If(row("ExpiryDate") Is DBNull.Value, "", Convert.ToDateTime(row("ExpiryDate")).ToString("yyyy-MM-dd"))
            Dim payRaw As String = If(row.Table.Columns.Contains("PaymentDate") AndAlso row("PaymentDate") IsNot DBNull.Value, Convert.ToDateTime(row("PaymentDate")).ToString("yyyy-MM-dd"), "")
            Dim payMode As String = If(row.Table.Columns.Contains("PaymentMode") AndAlso row("PaymentMode") IsNot DBNull.Value, row("PaymentMode").ToString(), "")
            jt.Rows.Add(idx, row("Jobcode").ToString(), row("JobTitle").ToString(),
                        payMode,
                        If(payRaw = "", "", Convert.ToDateTime(payRaw).ToString("dd-MM-yyyy")), payRaw,
                        If(effRaw = "", "", Convert.ToDateTime(effRaw).ToString("dd-MM-yyyy")),
                        If(expRaw = "", "", Convert.ToDateTime(expRaw).ToString("dd-MM-yyyy")),
                        effRaw, expRaw,
                        row("Amount").ToString(), row("Status").ToString())
            idx += 1
        Next
        JobTable = jt
    End Sub

    Private Sub BindJobGrid()
        rptJobDetails.DataSource = JobTable
        rptJobDetails.DataBind()
    End Sub

    ' Load jobs filtered by employer code — called on Page_Load and when employer changes
    Private Sub BindJobs()
        Dim empCode As String = hdnSelectedEmpCode.Value
        If String.IsNullOrEmpty(empCode) Then empCode = CStr(If(ViewState("LastEmpCode"), ""))
        If String.IsNullOrEmpty(empCode) Then Return
        Dim cmd As New SqlCommand("Proc_GetJobsByEmpId", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", empCode)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        ddlJob.Items.Clear()
        ddlJob.Items.Add(New ListItem("-- Select Job --", ""))
        For Each row As DataRow In dt.Rows
            ddlJob.Items.Add(New ListItem(row("JOBID").ToString() & " - " & row("JobTitle").ToString(), row("JOBID").ToString() & "|" & row("JobTitle").ToString() & "|" & row("employer_code").ToString()))
        Next
    End Sub

    Protected Sub btnOpenJobModal_Click(ByVal sender As Object, ByVal e As EventArgs)
        BindJobs()
        Dim presetCode As String = hdnJobCodePreset.Value
        If Not String.IsNullOrEmpty(presetCode) Then
            For Each li As ListItem In ddlJob.Items
                If li.Value.StartsWith(presetCode & "|") Then
                    ddlJob.SelectedValue = li.Value
                    hdnSelectedJobValue.Value = li.Value
                    Dim parts() As String = li.Value.Split("|"c)
                    If parts.Length >= 2 Then txtJobTitle.Text = parts(1)
                    Exit For
                End If
            Next
        End If
        hdnJobModalOpen.Value = "1"
        hdnJobCodePreset.Value = ""
        BindJobGrid()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "openModal", "document.getElementById('jobModal').style.display='flex';", True)
    End Sub

    Protected Sub btnAddJobToGrid_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim selectedJobVal As String = hdnSelectedJobValue.Value
        If String.IsNullOrEmpty(selectedJobVal) Then
            hdnJobModalOpen.Value = "1"
            BindJobGrid()
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "openModal", "document.getElementById('jobModal').style.display='flex';", True)
            Return
        End If
        Dim parts() As String = selectedJobVal.Split("|"c)
        Dim jobCode As String = parts(0)
        Dim jobTitle As String = If(parts.Length >= 2, parts(1), "")
        Dim rowIndex As Integer = CInt(hdnJobRowIndex.Value)
        Dim payDateRaw As String = txtJobPaymentDate.Text
        Dim payDateDisplay As String = If(payDateRaw = "", "", Convert.ToDateTime(payDateRaw).ToString("dd-MM-yyyy"))
        Dim effRaw As String = txtEffectiveDate.Text
        Dim expRaw As String = txtJobExpiryDate.Text
        Dim effDisplay As String = If(effRaw = "", "", Convert.ToDateTime(effRaw).ToString("dd-MM-yyyy"))
        Dim expDisplay As String = If(expRaw = "", "", Convert.ToDateTime(expRaw).ToString("dd-MM-yyyy"))
        Dim jt As DataTable = JobTable
        If rowIndex = -1 Then
            Dim newIndex As Integer = If(jt.Rows.Count = 0, 0, CInt(jt.Rows(jt.Rows.Count - 1)("RowIndex")) + 1)
            jt.Rows.Add(newIndex, jobCode, jobTitle,
                        txtJobPaymentMode.Text.Trim(), payDateDisplay, payDateRaw,
                        effDisplay, expDisplay, effRaw, expRaw,
                        txtJobAmount.Text.Trim(), ddlJobStatus.SelectedValue)
        Else
            For Each row As DataRow In jt.Rows
                If CInt(row("RowIndex")) = rowIndex Then
                    row("Jobcode") = jobCode
                    row("JobTitle") = jobTitle
                    row("PaymentMode") = txtJobPaymentMode.Text.Trim()
                    row("PaymentDate") = payDateDisplay
                    row("PaymentDateRaw") = payDateRaw
                    row("EffectiveDate") = effDisplay
                    row("ExpiryDate") = expDisplay
                    row("EffectiveDateRaw") = effRaw
                    row("ExpiryDateRaw") = expRaw
                    row("Amount") = txtJobAmount.Text.Trim()
                    row("Status") = ddlJobStatus.SelectedValue
                    Exit For
                End If
            Next
        End If
        JobTable = jt
        hdnJobRowIndex.Value = "-1"
        hdnSelectedJobValue.Value = ""
        txtJobTitle.Text = ""
        txtJobPaymentMode.Text = ""
        txtJobPaymentDate.Text = ""
        txtEffectiveDate.Text = ""
        txtJobExpiryDate.Text = ""
        txtJobAmount.Text = ""
        ddlJobStatus.SelectedIndex = 0
        BindJobGrid()
        ScriptManager.RegisterStartupScript(Me, Me.GetType(), "closeModal", "closeJobModal();", True)
    End Sub

    Protected Sub btnDeleteJob_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim lnk As LinkButton = CType(sender, LinkButton)
        Dim rowIndex As Integer = CInt(lnk.CommandArgument)
        Dim jt As DataTable = JobTable
        For Each row As DataRow In jt.Rows
            If CInt(row("RowIndex")) = rowIndex Then
                jt.Rows.Remove(row)
                Exit For
            End If
        Next
        JobTable = jt
        BindJobGrid()
    End Sub

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim orderId As Integer = CInt(hdnOrderId.Value)
        Dim adminUser As String = Session("Adminuser").ToString()

        ' Recalculate expiry server-side if needed
        If String.IsNullOrEmpty(txtExpiryDate.Value) AndAlso Not String.IsNullOrEmpty(txtPaymentDate.Text) AndAlso Not String.IsNullOrEmpty(ddlValidityMonth.SelectedValue) Then
            CalcExpiryDate()
        End If

        ' --- Save Order ---
        Dim pOrderId As New SqlParameter("@OrderId", SqlDbType.Int)
        pOrderId.Value = If(orderId = 0, CObj(DBNull.Value), CObj(orderId))
        pOrderId.Direction = If(orderId = 0, ParameterDirection.Output, ParameterDirection.Input)

        Dim cmd As New SqlCommand("Proc_ManageOrder", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Mode", If(orderId = 0, "Insert", "Update"))
        cmd.Parameters.Add(pOrderId)
        cmd.Parameters.AddWithValue("@Companycode", ddlCompany.SelectedValue)
        cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim())
        cmd.Parameters.AddWithValue("@Planid", CInt(ddlScheme.SelectedValue))
        cmd.Parameters.AddWithValue("@PaymentMode", txtModeOfPayment.Text.Trim())
        cmd.Parameters.AddWithValue("@Amount", CInt(txtAmount.Text.Trim()))
        cmd.Parameters.AddWithValue("@PaidAmount", CInt(txtPaidAmount.Text.Trim()))
        cmd.Parameters.AddWithValue("@Allowedcontact", CInt(txtAllowedContact.Text.Trim()))
        cmd.Parameters.AddWithValue("@AdditionalContact", If(String.IsNullOrEmpty(txtAdditionalContact.Text), CObj(DBNull.Value), CObj(CInt(txtAdditionalContact.Text.Trim()))))
        cmd.Parameters.AddWithValue("@Status", If(CBool(If(ViewState("FromPaid"), False)), "Completed", ddlStatus.SelectedValue))
        cmd.Parameters.AddWithValue("@Validymonth", If(String.IsNullOrEmpty(ddlValidityMonth.SelectedValue), 0, CInt(ddlValidityMonth.SelectedValue)))
        cmd.Parameters.AddWithValue("@Staffname", txtStaffName.Text.Trim())
        cmd.Parameters.AddWithValue("@PaymentDate", If(String.IsNullOrEmpty(txtPaymentDate.Text), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtPaymentDate.Text))))
        cmd.Parameters.AddWithValue("@Expirydate", If(String.IsNullOrEmpty(txtExpiryDate.Value), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtExpiryDate.Value))))
        cmd.Parameters.AddWithValue("@ActionBy", adminUser)

        con1.Open()
        cmd.ExecuteNonQuery()

        ' Get returned OrderId for new inserts
        If orderId = 0 Then
            orderId = CInt(pOrderId.Value)
        End If

        ' --- Save Job Details ---
        Dim jt As DataTable = JobTable
        If jt.Rows.Count > 0 Then
            ' Delete existing job rows for this order then re-insert
            Dim delCmd As New SqlCommand("DELETE FROM tbl_PaymentDetails_Jobs WHERE OrderId = @OrderId", con1)
            delCmd.Parameters.AddWithValue("@OrderId", orderId)
            delCmd.ExecuteNonQuery()

            For Each row As DataRow In jt.Rows
                Dim jCmd As New SqlCommand("Proc_ManageOrderJob", con1)
                jCmd.CommandType = CommandType.StoredProcedure
                jCmd.Parameters.AddWithValue("@Mode", "Insert")
                jCmd.Parameters.AddWithValue("@JobDetailId", DBNull.Value)
                jCmd.Parameters.AddWithValue("@OrderId", orderId)
                jCmd.Parameters.AddWithValue("@EmployerCode", ddlEmployerCode.SelectedValue)
                jCmd.Parameters.AddWithValue("@Jobcode", row("Jobcode").ToString())
                jCmd.Parameters.AddWithValue("@JobTitle", row("JobTitle").ToString())
                jCmd.Parameters.AddWithValue("@EffectiveDate", If(String.IsNullOrEmpty(row("EffectiveDateRaw").ToString()), CObj(DBNull.Value), CObj(Convert.ToDateTime(row("EffectiveDateRaw")))))
                jCmd.Parameters.AddWithValue("@ExpiryDate", If(String.IsNullOrEmpty(row("ExpiryDateRaw").ToString()), CObj(DBNull.Value), CObj(Convert.ToDateTime(row("ExpiryDateRaw")))))
                jCmd.Parameters.AddWithValue("@Amount", If(String.IsNullOrEmpty(row("Amount").ToString()), CObj(DBNull.Value), CObj(CDec(row("Amount").ToString()))))
                jCmd.Parameters.AddWithValue("@Status", row("Status").ToString())
                jCmd.Parameters.AddWithValue("@PaymentMode", If(String.IsNullOrEmpty(row("PaymentMode").ToString()), CObj(DBNull.Value), CObj(row("PaymentMode").ToString())))
                jCmd.Parameters.AddWithValue("@PaymentDate", If(String.IsNullOrEmpty(row("PaymentDateRaw").ToString()), CObj(DBNull.Value), CObj(Convert.ToDateTime(row("PaymentDateRaw")))))
                jCmd.ExecuteNonQuery()
            Next
        End If

        con1.Close()

        Dim redirectUrl As String = If(CBool(If(ViewState("FromPaid"), False)), "PaidCustomer.aspx", "OrderDetails.aspx")
        Response.Redirect(redirectUrl)
    End Sub

End Class
