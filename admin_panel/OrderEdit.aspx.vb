Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_OrderEdit
    Inherits System.Web.UI.Page

    Public con1 As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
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
            Else
                lblPageTitle.Text = "Add New Order"
                txtPaymentDate.Text = DateTime.Now.ToString("yyyy-MM-dd")
                ddlStatus.SelectedValue = "Pending"
            End If
        End If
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

    ' Lookup employer code — called on blur of txtEmployerCode
    Protected Sub btnLookupEmp_Click(sender As Object, e As EventArgs)
        Dim code As String = txtEmployerCode.Text.Trim()
        hdnSelectedEmpCode.Value = code
        If String.IsNullOrEmpty(code) Then
            txtCompanyName.Text = ""
            Return
        End If
        Dim cmd As New SqlCommand("Proc_GetCompanies", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Search", code)
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)
        Dim match As DataRow = dt.AsEnumerable().FirstOrDefault(Function(r) r("CompanyCode").ToString().Equals(code, StringComparison.OrdinalIgnoreCase))
        If match IsNot Nothing Then
            txtCompanyName.Text = match("CompanyName").ToString()
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "empMsg", "showEmpMsg('Company found.','success');", True)
        Else
            txtCompanyName.Text = ""
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "empMsg",
                "showEmpMsg('Employer code not found. Please enter a valid code.','error'); document.getElementById('" & txtEmployerCode.ClientID & "').classList.add('field-error');", True)
        End If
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
            Dim compCode As String = row("Companycode").ToString()
            txtEmployerCode.Text = compCode
            hdnSelectedEmpCode.Value = compCode
            ' Lookup company name
            Dim cmd2 As New SqlCommand("Proc_GetCompanies", con1)
            cmd2.CommandType = CommandType.StoredProcedure
            cmd2.Parameters.AddWithValue("@Search", compCode)
            Dim da2 As New SqlDataAdapter(cmd2)
            Dim dt2 As New DataTable()
            da2.Fill(dt2)
            Dim match As DataRow = dt2.AsEnumerable().FirstOrDefault(Function(r) r("CompanyCode").ToString().Equals(compCode, StringComparison.OrdinalIgnoreCase))
            If match IsNot Nothing Then txtCompanyName.Text = match("CompanyName").ToString()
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

    Protected Sub btnSave_Click(ByVal sender As Object, ByVal e As EventArgs)
        If String.IsNullOrEmpty(hdnSelectedEmpCode.Value) Then
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "empErr",
                "showEmpMsg('Please enter a valid Employer Code before saving.','error');", True)
            Return
        End If

        Dim orderId As Integer = CInt(hdnOrderId.Value)
        Dim adminUser As String = Session("Adminuser").ToString()

        If String.IsNullOrEmpty(txtExpiryDate.Value) AndAlso Not String.IsNullOrEmpty(txtPaymentDate.Text) AndAlso Not String.IsNullOrEmpty(ddlValidityMonth.SelectedValue) Then
            CalcExpiryDate()
        End If

        Dim pOrderId As New SqlParameter("@OrderId", SqlDbType.Int)
        pOrderId.Value = If(orderId = 0, CObj(DBNull.Value), CObj(orderId))
        pOrderId.Direction = If(orderId = 0, ParameterDirection.Output, ParameterDirection.Input)

        Dim cmd As New SqlCommand("Proc_ManageOrder", con1)
        cmd.CommandType = CommandType.StoredProcedure
        cmd.Parameters.AddWithValue("@Mode", If(orderId = 0, "Insert", "Update"))
        cmd.Parameters.Add(pOrderId)
        cmd.Parameters.AddWithValue("@Companycode", hdnSelectedEmpCode.Value)
        cmd.Parameters.AddWithValue("@Location", txtLocation.Text.Trim())
        cmd.Parameters.AddWithValue("@Planid", If(String.IsNullOrEmpty(ddlScheme.SelectedValue), CObj(DBNull.Value), CObj(CInt(ddlScheme.SelectedValue))))
        cmd.Parameters.AddWithValue("@PaymentMode", txtModeOfPayment.Text.Trim())
        cmd.Parameters.AddWithValue("@Amount", If(String.IsNullOrEmpty(txtAmount.Text), CObj(DBNull.Value), CObj(CDec(txtAmount.Text.Trim()))))
        cmd.Parameters.AddWithValue("@PaidAmount", If(String.IsNullOrEmpty(txtPaidAmount.Text), CObj(DBNull.Value), CObj(CInt(txtPaidAmount.Text.Trim()))))
        cmd.Parameters.AddWithValue("@Allowedcontact", If(String.IsNullOrEmpty(txtAllowedContact.Text), CObj(DBNull.Value), CObj(CInt(txtAllowedContact.Text.Trim()))))
        cmd.Parameters.AddWithValue("@AdditionalContact", If(String.IsNullOrEmpty(txtAdditionalContact.Text), CObj(DBNull.Value), CObj(CInt(txtAdditionalContact.Text.Trim()))))
        cmd.Parameters.AddWithValue("@Status", If(CBool(If(ViewState("FromPaid"), False)), "Completed", ddlStatus.SelectedValue))
        cmd.Parameters.AddWithValue("@Validymonth", If(String.IsNullOrEmpty(ddlValidityMonth.SelectedValue), 0, CInt(ddlValidityMonth.SelectedValue)))
        cmd.Parameters.AddWithValue("@Staffname", txtStaffName.Text.Trim())
        cmd.Parameters.AddWithValue("@PaymentDate", If(String.IsNullOrEmpty(txtPaymentDate.Text), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtPaymentDate.Text))))
        cmd.Parameters.AddWithValue("@Expirydate", If(String.IsNullOrEmpty(txtExpiryDate.Value), CObj(DBNull.Value), CObj(Convert.ToDateTime(txtExpiryDate.Value))))
        cmd.Parameters.AddWithValue("@ActionBy", adminUser)

        con1.Open()
        cmd.ExecuteNonQuery()
        con1.Close()

        Dim redirectUrl As String = If(CBool(If(ViewState("FromPaid"), False)), "PaidCustomer.aspx", "OrderDetails.aspx")
        Response.Redirect(redirectUrl)
    End Sub

End Class
