Imports System.Data
Imports System.Data.SqlClient

Partial Class admin_panel_BranchAdd
    Inherits System.Web.UI.Page

    Private ReadOnly con As New SqlConnection(ConfigurationManager.AppSettings("ConnectionString"))

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load


        If Not IsPostBack Then
             Dim enquiryID As String = If(Request.QueryString("EnqID") IsNot Nothing, Request.QueryString("EnqID").Trim(), "")
           ' Dim enquiryID As String = "ENQ12345"
            lblEnquiryID.Text = If(enquiryID <> "", enquiryID, "N/A")
            BindBranchDropdown()
			 Me.cbo_Religion.Attributes.Add("onchange", "return fillSelectFromArray(document.getElementById('category'), ((document.getElementById('cbo_Religion').selectedIndex == -1) ? null : subcat[document.getElementById('cbo_Religion').selectedIndex-1]));")
        End If
    End Sub

    Private Sub BindBranchDropdown()
        Dim cmd As New SqlCommand("Proc_GetOfflineBranchname", con)
        cmd.CommandType = CommandType.StoredProcedure
        Dim da As New SqlDataAdapter(cmd)
        Dim dt As New DataTable()
        da.Fill(dt)

        ddlBranch.DataSource = dt
        ddlBranch.DataTextField = "BranchName"
        ddlBranch.DataValueField = "BranchId"
        ddlBranch.DataBind()
        ddlBranch.Items.Insert(0, New ListItem("-- Select Branch --", "0"))
    End Sub

    Protected Sub btnSave_Click(sender As Object, e As EventArgs)
         Dim enquiryID As String = If(Request.QueryString("EnqID") IsNot Nothing, Request.QueryString("EnqID").Trim(), "")
        'Dim userID As String = If(Request.QueryString("userid") IsNot Nothing, Request.QueryString("userid").Trim(), "")
 
        Dim userID As String = "Admin"

        If enquiryID = "" Then
            ShowMsg("Invalid Enquiry ID.", "red")
            Return
        End If
    Try
            Dim cmd As New SqlCommand("Proc_SaveOfflinebranchName", con)
            cmd.CommandType = CommandType.StoredProcedure
            cmd.Parameters.AddWithValue("@EnquiryID", enquiryID)
            cmd.Parameters.AddWithValue("@Branchname", ddlBranch.SelectedItem.Text)
            cmd.Parameters.AddWithValue("@UserID", userID)
            cmd.Parameters.AddWithValue("@Remarks", txtRemarks.Text.Trim())
 	    cmd.Parameters.AddWithValue("@Religion",cbo_Religion.SelectedItem.Text)
 	     cmd.Parameters.AddWithValue("@caste", cast.Value.Trim()) 
 cmd.Parameters.AddWithValue("@Age", If(txtAge.Text.Trim() = "", CType(DBNull.Value, Object), Convert.ToInt32(txtAge.Text.Trim())))
            cmd.Parameters.AddWithValue("@Education", If(txtEducation.Text.Trim() = "", CType(DBNull.Value, Object), txtEducation.Text.Trim()))
            cmd.Parameters.AddWithValue("@City", If(txtCity.Text.Trim() = "", CType(DBNull.Value, Object), txtCity.Text.Trim()))
            cmd.Parameters.AddWithValue("@District", If(txtDistrict.Text.Trim() = "", CType(DBNull.Value, Object), txtDistrict.Text.Trim()))

            If con.State = ConnectionState.Closed Then con.Open()
            cmd.ExecuteNonQuery()
            If con.State = ConnectionState.Open Then con.Close()

            ShowMsg("Saved successfully.", "green")
            ScriptManager.RegisterStartupScript(Me, Me.GetType(), "SaveSuccess", "alert('Saved successfully.'); window.close();", True)
            txtRemarks.Text = ""
            ddlBranch.SelectedIndex = 0
        Catch ex As Exception
           ' ShowMsg("Error: " & ex.Message, "red")
         End Try
    End Sub

    Private Sub ShowMsg(msg As String, color As String)
        lblMsg.Text = msg
        lblMsg.Style("color") = color
    End Sub


    Protected Sub btnDelete_Click(sender As Object, e As EventArgs)

       
Dim enquiryID As String = If(Request.QueryString("EnqID") IsNot Nothing, Request.QueryString("EnqID").Trim(), "")
        If String.IsNullOrWhiteSpace(enquiryID) Then
            ShowMsg("Invalid Enquiry ID.", "red")
            Return
        End If

        Try
            Using cmd As New SqlCommand("Proc_EnquiryDelete", con)
                cmd.CommandType = CommandType.StoredProcedure

                cmd.Parameters.Add("@EnquiryID", SqlDbType.VarChar, 50).Value = enquiryID

                If con.State = ConnectionState.Closed Then
                    con.Open()
                End If

                cmd.ExecuteNonQuery()
            End Using

            ShowMsg("Deleted successfully.", "green")

            ClientScript.RegisterStartupScript(
            Me.GetType(),
            "DeleteSuccess",
            "alert('Deleted successfully.'); window.close();",
            True
        )

        Catch ex As Exception
            ShowMsg("Delete failed: " & ex.Message, "red")

        Finally
            If con.State = ConnectionState.Open Then
                con.Close()
            End If
        End Try

    End Sub

End Class
