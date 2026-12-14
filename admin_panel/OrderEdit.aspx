<%@ Page Title="Order Edit" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="OrderEdit.aspx.vb" Inherits="admin_panel_OrderEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Order Edit
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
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
    min-height: 42px;
    box-sizing: border-box;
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

/* Select2 styling */
.select2-container {
    width: 100% !important;
    max-width: 100%;
}

.select2-container .select2-selection--single {
    height: 42px;
    border: 1px solid #ced4da;
    border-radius: 6px;
}

.select2-container .select2-selection__rendered {
    line-height: 40px;
    padding-left: 12px;
}

.select2-container .select2-selection__arrow {
    height: 42px;
}

/* Tablet */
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

/* Mobile */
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
        overflow: hidden;
    }

    .form-row,
    .form-row-2 {
        grid-template-columns: minmax(0, 1fr);
        gap: 12px;
        margin-bottom: 12px;
    }

    .form-group {
        width: 100%;
    }

    .form-group label {
        font-size: 0.9rem;
    }

    .form-group input,
    .form-group select {
        width: 100%;
        font-size: 16px;
        padding: 11px 12px;
        min-height: 44px;
    }

    /* Select2 mobile */
    .select2-container {
        width: 100% !important;
    }

    .select2-container .select2-selection--single {
        height: 44px;
    }

    .select2-container .select2-selection__rendered {
        line-height: 42px;
        font-size: 16px;
    }

    .select2-container .select2-selection__arrow {
        height: 44px;
    }

    /* Page header */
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

    /* Save and Cancel */
    .action-buttons {
        flex-direction: column-reverse !important;
        width: 100%;
        gap: 10px !important;
    }

    .action-buttons .btn {
        width: 100% !important;
        min-height: 44px;
        text-align: center;
        box-sizing: border-box;
    }
}

    </style>
    <script type="text/javascript">
        function calcExpiryDate() {
            var payDate = document.getElementById('<%= txtPaymentDate.ClientID %>').value;
            var ddlValidity = document.getElementById('<%= ddlValidityMonth.ClientID %>');
            var months = parseInt(ddlValidity.value);
            if (payDate && months > 0) {
                var d = new Date(payDate);
                d.setDate(d.getDate() + (months * 30));
                var yyyy = d.getFullYear();
                var mm = String(d.getMonth() + 1).padStart(2, '0');
                var dd = String(d.getDate()).padStart(2, '0');
                document.getElementById('txtExpiryDateDisplay').value = dd + '-' + mm + '-' + yyyy;
                document.getElementById('<%= txtExpiryDate.ClientID %>').value = yyyy + '-' + mm + '-' + dd;
            }
        }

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

        function pageLoad() {
            $('#<%= ddlScheme.ClientID %>').select2({ placeholder: '-- Select Scheme --', allowClear: true, width: '100%' });
            $('#<%= ddlScheme.ClientID %>').on('change', function () {
                if ($(this).val()) __doPostBack('<%= ddlScheme.UniqueID %>', '');
            });
        }
    </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">

    <div class="page-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
        <h2 class="page-title">
            <asp:Label ID="lblPageTitle" runat="server" Text="Add New Order"></asp:Label>
        </h2>
        <asp:HyperLink ID="lnkBack" runat="server" CssClass="btn btn-secondary" Style="width:auto;">Back to Orders</asp:HyperLink>
    </div>

    <div class="card">
        <div class="card-header">Order Information</div>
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

            <!-- Row 2: Location, Mode of Payment, Scheme, Amount -->
            <div class="form-row">
                <div class="form-group">
                    <label>Location</label>
                    <asp:TextBox ID="txtLocation" runat="server" MaxLength="200"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Mode of Payment</label>
                    <asp:TextBox ID="txtModeOfPayment" runat="server" MaxLength="100"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Scheme <span style="color:red;">*</span></label>
                    <asp:DropDownList ID="ddlScheme" runat="server" AutoPostBack="true"
                        OnSelectedIndexChanged="ddlScheme_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Amount</label>
                    <asp:TextBox ID="txtAmount" runat="server" MaxLength="18"
                        oninput="this.value=this.value.replace(/[^0-9.]/g,'')"></asp:TextBox>
                </div>
            </div>

            <!-- Row 3: Validity, Allowed Contact, Additional Contact, Paid Amount -->
            <div class="form-row">
                <div class="form-group">
                    <label>Validity (Month)</label>
                    <asp:DropDownList ID="ddlValidityMonth" runat="server" onchange="calcExpiryDate()">
                        <asp:ListItem Text="-- Select --" Value=""></asp:ListItem>
                        <asp:ListItem Text="3" Value="3"></asp:ListItem>
                        <asp:ListItem Text="6" Value="6"></asp:ListItem>
                        <asp:ListItem Text="9" Value="9"></asp:ListItem>
                        <asp:ListItem Text="12" Value="12"></asp:ListItem>
                        <asp:ListItem Text="16" Value="16"></asp:ListItem>
                        <asp:ListItem Text="24" Value="24"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Allowed Contact</label>
                    <asp:TextBox ID="txtAllowedContact" runat="server" MaxLength="10"
                        oninput="this.value=this.value.replace(/[^0-9]/g,'')"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Additional Contact</label>
                    <asp:TextBox ID="txtAdditionalContact" runat="server" MaxLength="10"
                        oninput="this.value=this.value.replace(/[^0-9]/g,'')"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Paid Amount</label>
                    <asp:TextBox ID="txtPaidAmount" runat="server" MaxLength="18"
                        oninput="this.value=this.value.replace(/[^0-9.]/g,'')"></asp:TextBox>
                </div>
            </div>

            <!-- Row 4: Staff Name, Payment Date, Expiry Date, Status -->
            <div class="form-row">
                <div class="form-group">
                    <label>Staff Name</label>
                    <asp:TextBox ID="txtStaffName" runat="server" MaxLength="100"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Payment Date</label>
                    <asp:TextBox ID="txtPaymentDate" runat="server" TextMode="Date" onchange="calcExpiryDate()"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Expiry Date</label>
                    <input type="text" id="txtExpiryDateDisplay" style="background-color:#e9ecef; padding:10px 12px; border:1px solid #ced4da; border-radius:6px; font-size:0.95rem; width:100%; box-sizing:border-box;" disabled />
                    <asp:HiddenField ID="txtExpiryDate" runat="server" />
                </div>
                <div class="form-group" id="divStatus" runat="server">
                    <label>Status <span style="color:red;">*</span></label>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Text="-- Select Status --" Value=""></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

        </div>
    </div>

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
