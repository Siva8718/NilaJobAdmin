<%@ Page Title="Order Edit" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="OrderEdit.aspx.vb" Inherits="admin_panel_OrderEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Order Edit
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <style>
        .card { border:1px solid #ddd; border-radius:8px; margin-bottom:20px; box-shadow:0 2px 4px rgba(0,0,0,0.05); background:#fff; }
        .card-header { background:#f8f9fa; padding:15px 20px; border-bottom:1px solid #ddd; font-weight:bold; font-size:1.1em; border-radius:8px 8px 0 0; }
        .card-body { padding:20px; }
        .form-row { display:grid; grid-template-columns:repeat(4, minmax(0,1fr)); gap:20px; margin-bottom:15px; align-items:start; }
        .form-row-2 { display:grid; grid-template-columns:repeat(2, minmax(0,1fr)); gap:20px; margin-bottom:15px; align-items:start; }
        .form-group { display:flex; flex-direction:column; min-width:0; }
        .form-group label { font-weight:600; margin-bottom:6px; color:#444; font-size:0.95rem; }
        .form-group input, .form-group select { padding:10px 12px; border:1px solid #ced4da; border-radius:6px; font-size:0.95rem; width:100%; box-sizing:border-box; }
        .form-group input:focus { border-color:#86b7fe; outline:0; box-shadow:0 0 0 0.25rem rgba(13,110,253,.25); }
        .select2-container { width:100% !important; }
        .select2-container .select2-selection--single { height:42px; border:1px solid #ced4da; border-radius:6px; }
        .select2-container .select2-selection__rendered { line-height:42px; padding-left:12px; }
        .select2-container .select2-selection__arrow { height:42px; }
        @media (max-width:768px) { .form-row { grid-template-columns:repeat(2, minmax(0,1fr)); } }
        @media (max-width:480px) { .form-row { grid-template-columns:1fr; } }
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

        function pageLoad() {
            $('#<%= ddlCompany.ClientID %>').select2({ placeholder: '-- Select Company --', allowClear: true, width: '100%' });
            $('#<%= ddlEmployerCode.ClientID %>').select2({ placeholder: '-- Select Employer Code --', allowClear: true, width: '100%' });
            $('#<%= ddlScheme.ClientID %>').select2({ placeholder: '-- Select Scheme --', allowClear: true, width: '100%' });

            var empVal = $('#<%= ddlEmployerCode.ClientID %>').val();
            if (empVal) document.getElementById('<%= hdnSelectedEmpCode.ClientID %>').value = empVal;

            $('#<%= ddlCompany.ClientID %>').on('change', function () {
                document.getElementById('<%= hdnSelectedEmpCode.ClientID %>').value = $(this).val() || '';
                if ($(this).val()) __doPostBack('<%= ddlCompany.UniqueID %>', '');
            });
            $('#<%= ddlEmployerCode.ClientID %>').on('change', function () {
                document.getElementById('<%= hdnSelectedEmpCode.ClientID %>').value = $(this).val() || '';
                if ($(this).val()) __doPostBack('<%= ddlEmployerCode.UniqueID %>', '');
            });
            $('#<%= ddlScheme.ClientID %>').on('change', function () {
                if ($(this).val()) __doPostBack('<%= ddlScheme.UniqueID %>', '');
            });
        }

        function onJobChange(ddl) {
            var val = ddl.value;
            var parts = val.split('|');
            document.getElementById('<%= txtJobTitle.ClientID %>').value = parts.length >= 2 ? parts[1] : '';
            document.getElementById('<%= hdnSelectedJobValue.ClientID %>').value = val;
        }

        function openJobModal(rowIndex, code, payMode, payDate, effDate, expDate, amount, status) {
            document.getElementById('<%= hdnJobRowIndex.ClientID %>').value = rowIndex;
            document.getElementById('<%= hdnJobModalOpen.ClientID %>').value = '1';
            document.getElementById('<%= hdnJobCodePreset.ClientID %>').value = code;
            document.getElementById('<%= txtEffectiveDate.ClientID %>').value = effDate;
            document.getElementById('<%= txtJobExpiryDate.ClientID %>').value = expDate;
            document.getElementById('<%= txtJobAmount.ClientID %>').value = amount;
            document.getElementById('<%= ddlJobStatus.ClientID %>').value = status;
            document.getElementById('<%= txtJobPaymentMode.ClientID %>').value = payMode;
            document.getElementById('<%= txtJobPaymentDate.ClientID %>').value = payDate;
            document.getElementById('<%= hdnSelectedJobValue.ClientID %>').value = '';
            __doPostBack('<%= btnOpenJobModal.UniqueID %>', '');
        }

        function closeJobModal() {
            document.getElementById('jobModal').style.display = 'none';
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
                    <label>Employer Code</label>
                    <asp:DropDownList ID="ddlEmployerCode" runat="server" AutoPostBack="false"
                        OnSelectedIndexChanged="ddlEmployerCode_SelectedIndexChanged" Style="width:100%;">
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>Company Name <span style="color:red;">*</span></label>
                    <asp:DropDownList ID="ddlCompany" runat="server" AutoPostBack="false"
                        OnSelectedIndexChanged="ddlCompany_SelectedIndexChanged" Style="width:100%;">
                    </asp:DropDownList>
                    <small style="color:#6c757d; font-size:0.8rem; margin-top:5px;">Company Code:
                        <asp:Label ID="lblCompanyCode" runat="server" Text="-"></asp:Label>
                    </small>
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
                    <asp:RequiredFieldValidator ID="rfvStatus" runat="server" ControlToValidate="ddlStatus"
                        InitialValue="" ErrorMessage="Status is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>

        </div>
    </div>

    <asp:HiddenField ID="hdnOrderId" runat="server" Value="0" />
    <asp:HiddenField ID="hdnSelectedEmpCode" runat="server" Value="" />

    <!-- Job Details Section -->
    <div class="card">
        <div class="card-header" style="display:flex; justify-content:space-between; align-items:center;">
            <span>Job Details</span>
            <button type="button" class="btn btn-primary" style="width:auto; font-size:0.85rem;"
                onclick="openJobModal(-1,'','','','','','','');">+ Add Job</button>
        </div>
        <div class="card-body" style="padding:0;">
            <asp:Repeater ID="rptJobDetails" runat="server">
                <HeaderTemplate>
                    <table class="data-table" style="margin:0;">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Job Code</th>
                                <th>Job Title</th>
                                <th>Payment Mode</th>
                                <th>Payment Date</th>
                                <th>Effective Date</th>
                                <th>Expiry Date</th>
                                <th>Amount</th>
                                <th>Status</th>
                                <th style="text-align:center;">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><%# Container.ItemIndex + 1 %></td>
                        <td><%# Eval("Jobcode") %></td>
                        <td><%# Eval("JobTitle") %></td>
                        <td><%# Eval("PaymentMode") %></td>
                        <td><%# Eval("PaymentDate") %></td>
                        <td><%# Eval("EffectiveDate") %></td>
                        <td><%# Eval("ExpiryDate") %></td>
                        <td><%# Eval("Amount") %></td>
                        <td><%# Eval("Status") %></td>
                        <td style="text-align:center;">
                            <button type="button" class="btn btn-primary" style="width:auto; font-size:0.8rem;"
                                onclick="openJobModal('<%# Eval("RowIndex") %>','<%# Eval("Jobcode") %>','<%# Eval("PaymentMode") %>','<%# Eval("PaymentDateRaw") %>','<%# Eval("EffectiveDateRaw") %>','<%# Eval("ExpiryDateRaw") %>','<%# Eval("Amount") %>','<%# Eval("Status") %>');">Edit</button>
                            <asp:LinkButton ID="lnkDeleteJob" runat="server" CssClass="btn"
                                Style="width:auto; font-size:0.8rem; background:#dc3545; color:#fff; margin-left:4px;"
                                CommandArgument='<%# Eval("RowIndex") %>'
                                OnClick="btnDeleteJob_Click"
                                OnClientClick="return confirm('Delete this job?');">Delete</asp:LinkButton>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    <asp:Label ID="lblJobEmpty" runat="server" Visible='<%# rptJobDetails.Items.Count = 0 %>'
                        Text="<div style='padding:1.5rem; text-align:center; color:#6c757d;'>No jobs added yet.</div>">
                    </asp:Label>
                </FooterTemplate>
            </asp:Repeater>
        </div>
    </div>

    <div style="margin-top:20px; display:flex; justify-content:flex-end; gap:10px;">
        <asp:HyperLink ID="lnkCancel" runat="server" CssClass="btn btn-secondary" Style="width:auto;"
            onclick="return confirm('Do you want to cancel?');">Cancel</asp:HyperLink>
        <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary"
            Style="width:auto;" OnClick="btnSave_Click" />
    </div>

    <!-- Job Modal -->
    <asp:Button ID="btnOpenJobModal" runat="server" Style="display:none;" OnClick="btnOpenJobModal_Click" />
    <asp:HiddenField ID="hdnJobModalOpen" runat="server" Value="0" />
    <asp:HiddenField ID="hdnJobCodePreset" runat="server" Value="" />
    <div id="jobModal" style="display:none; position:fixed; inset:0; background:rgba(0,0,0,0.5); z-index:9999; align-items:center; justify-content:center;">
        <div style="background:#fff; border-radius:8px; width:800px; max-width:95%; padding:24px; box-shadow:0 8px 32px rgba(0,0,0,0.2);">
            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
                <h5 style="margin:0; font-weight:700;">Job Details</h5>
                <button type="button" onclick="closeJobModal();" style="background:none; border:none; font-size:1.4rem; cursor:pointer; color:#666;">&times;</button>
            </div>
            <div style="display:grid; grid-template-columns:1fr 1fr 1fr; gap:16px;">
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
                <div class="form-group">
                    <label>Payment Mode</label>
                    <asp:TextBox ID="txtJobPaymentMode" runat="server" MaxLength="100"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Payment Date</label>
                    <asp:TextBox ID="txtJobPaymentDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Effective Date</label>
                    <asp:TextBox ID="txtEffectiveDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Expiry Date</label>
                    <asp:TextBox ID="txtJobExpiryDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Amount</label>
                    <asp:TextBox ID="txtJobAmount" runat="server" MaxLength="18"
                        oninput="this.value=this.value.replace(/[^0-9.]/g,'')"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlJobStatus" runat="server">
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <asp:HiddenField ID="hdnJobRowIndex" runat="server" Value="-1" />
            <div style="margin-top:20px; display:flex; justify-content:flex-end; gap:10px;">
                <button type="button" class="btn btn-secondary" style="width:auto;" onclick="closeJobModal();">Cancel</button>
                <asp:Button ID="btnAddJobToGrid" runat="server" Text="Add to List" CssClass="btn btn-primary"
                    Style="width:auto;" OnClick="btnAddJobToGrid_Click" />
            </div>
        </div>
    </div>

</asp:Content>
