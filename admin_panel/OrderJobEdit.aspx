<%@ Page Title="Order Job Edit" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="OrderJobEdit.aspx.vb" Inherits="admin_panel_OrderJobEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Order Job Edit
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <style>
                
.card {
    border: 1px solid #ddd;
    border-radius: 8px;
    margin-bottom: 20px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.05);
    background: #fff;
    width: 100%;
    box-sizing: border-box;
}

.card-header {
    background: #f8f9fa;
    padding: 15px 20px;
    border-bottom: 1px solid #ddd;
    font-weight: bold;
    font-size: 1.1em;
    border-radius: 8px 8px 0 0;
}

.card-body {
    padding: 20px;
    box-sizing: border-box;
}

.form-row {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 20px;
    margin-bottom: 15px;
    align-items: start;
}

.form-row-2 {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 20px;
    margin-bottom: 15px;
    align-items: start;
}

.form-group {
    display: flex;
    flex-direction: column;
    min-width: 0;
}

.form-group label {
    font-weight: 600;
    margin-bottom: 6px;
    color: #444;
    font-size: 0.95rem;
}

.form-group input,
.form-group select {
    padding: 10px 12px;
    border: 1px solid #ced4da;
    border-radius: 6px;
    font-size: 0.95rem;
    width: 100%;
    max-width: 100%;
    box-sizing: border-box;
    min-height: 42px;
}

.form-group input:focus,
.form-group select:focus {
    border-color: #86b7fe;
    outline: 0;
    box-shadow: 0 0 0 0.25rem rgba(13,110,253,.25);
}

.field-error {
    border-color: #dc3545 !important;
}

.emp-msg {
    font-size: 0.82rem;
    margin-top: 4px;
}

/* Tablet View */
@media screen and (max-width: 992px) {
    .form-row {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 15px;
    }

    .form-row-2 {
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 15px;
    }
}

/* Mobile View */
@media screen and (max-width: 576px) {

    .card {
        border-radius: 6px;
        margin-bottom: 15px;
    }

    .card-header {
        padding: 12px 15px;
        font-size: 1rem;
    }

    .card-body {
        padding: 15px;
    }

    .form-row,
    .form-row-2 {
        grid-template-columns: 1fr;
        gap: 12px;
        margin-bottom: 12px;
    }

    .form-group label {
        font-size: 0.9rem;
    }

    .form-group input,
    .form-group select {
        font-size: 16px;
        padding: 11px 12px;
        min-height: 44px;
    }

    .page-header {
        flex-wrap: wrap;
        gap: 10px;
        margin-bottom: 1rem !important;
    }

    .page-title {
        font-size: 1.25rem;
        margin-bottom: 0;
    }

    .page-header .btn {
        padding: 8px 14px;
    }

    .card-body {
        overflow: hidden;
    }

    /* Save and Cancel buttons */
    .action-buttons {
        flex-direction: column-reverse !important;
        width: 100%;
        gap: 10px !important;
    }

    .action-buttons .btn {
        width: 100% !important;
        text-align: center;
        box-sizing: border-box;
        min-height: 44px;
    }
}

    </style>
    <script type="text/javascript">
        function lookupEmployerCode() {
            var code = document.getElementById('<%= txtEmployerCode.ClientID %>').value.trim();
            document.getElementById('<%= hdnSelectedEmpCode.ClientID %>').value = code;
            if (code === '') {
                document.getElementById('<%= txtCompanyName.ClientID %>').value = '';
                showEmpMsg('', '');
                return;
            }
            __doPostBack('<%= btnLookupEmp.UniqueID %>', '');
        }

        function showEmpMsg(msg, type) {
            var el = document.getElementById('empMsg');
            el.innerText = msg;
            el.className = 'emp-msg ' + (type === 'error' ? 'text-danger' : 'text-success');
        }

        function onJobChange(ddl) {
            var val = ddl.value;
            var parts = val.split('|');
            document.getElementById('<%= txtJobTitle.ClientID %>').value = parts.length >= 2 ? parts[1] : '';
            document.getElementById('<%= hdnSelectedJobValue.ClientID %>').value = val;
        }
    </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">

    <div class="page-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
        <h2 class="page-title">
            <asp:Label ID="lblPageTitle" runat="server" Text="Add Job"></asp:Label>
        </h2>
        <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn btn-secondary" Style="width:auto;">Back</asp:HyperLink>
    </div>

    <div class="card">
        <div class="card-header">Job Information</div>
        <div class="card-body">

            <!-- Row 1: Employer Code, Company Name -->
            <div class="form-row-2">
                <div class="form-group">
                    <label>Employer Code <span style="color:red;">*</span></label>
                    <asp:TextBox ID="txtEmployerCode" runat="server" MaxLength="50"
                        onblur="lookupEmployerCode();"></asp:TextBox>
                    <span id="empMsg" class="emp-msg"></span>
                    <asp:Button ID="btnLookupEmp" runat="server" Style="display:none;" OnClick="btnLookupEmp_Click" />
                </div>
                <div class="form-group">
                    <label>Company Name</label>
                    <asp:TextBox ID="txtCompanyName" runat="server" ReadOnly="true" BackColor="#e9ecef"></asp:TextBox>
                </div>
            </div>

            <!-- Row 2: Job Code, Job Title -->
            <div class="form-row-2">
                <div class="form-group">
                    <label>Job Code <span style="color:red;">*</span></label>
                    <asp:DropDownList ID="ddlJob" runat="server" onchange="onJobChange(this);">
                    </asp:DropDownList>
                    <asp:HiddenField ID="hdnSelectedJobValue" runat="server" Value="" />
                </div>
                <div class="form-group">
                    <label>Job Title</label>
                    <asp:TextBox ID="txtJobTitle" runat="server" ReadOnly="true" BackColor="#e9ecef"></asp:TextBox>
                </div>
            </div>

            <!-- Row 3: Payment Mode, Payment Date, Effective Date, Expiry Date -->
            <div class="form-row">
                <div class="form-group">
                    <label>Payment Mode</label>
                    <asp:TextBox ID="txtPaymentMode" runat="server" MaxLength="100"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Payment Date</label>
                    <asp:TextBox ID="txtPaymentDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Effective Date</label>
                    <asp:TextBox ID="txtEffectiveDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Expiry Date</label>
                    <asp:TextBox ID="txtExpiryDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
            </div>

            <!-- Row 4: Amount, Status -->
            <div class="form-row-2">
                <div class="form-group">
                    <label>Amount</label>
                    <asp:TextBox ID="txtAmount" runat="server" MaxLength="18"
                        oninput="this.value=this.value.replace(/[^0-9.]/g,'')"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

        </div>
    </div>

    <asp:HiddenField ID="hdnJobDetailId" runat="server" Value="0" />
    <asp:HiddenField ID="hdnOrderId" runat="server" Value="0" />
    <asp:HiddenField ID="hdnSelectedEmpCode" runat="server" Value="" />

    <div class="action-buttons"
     style="margin-top:20px; display:flex; justify-content:flex-end; gap:10px;">

    <asp:HyperLink ID="lnkCancel" runat="server"
        CssClass="btn btn-secondary"
        Style="width:auto;"
        onclick="return confirm('Do you want to cancel?');">
        Cancel
    </asp:HyperLink>

    <asp:Button ID="btnSave" runat="server"
        Text="Save"
        CssClass="btn btn-primary"
        Style="width:auto;"
        OnClick="btnSave_Click" />

</div>

</asp:Content>
