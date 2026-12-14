<%@ Page Title="Plan Edit" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="PlanEdit.aspx.vb" Inherits="admin_panel_PlanEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Plan Edit
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        .card { border: 1px solid #ddd; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 2px 4px rgba(0,0,0,0.05); background-color: #fff; }
        .card-header { background-color: #f8f9fa; padding: 15px 20px; border-bottom: 1px solid #ddd; font-weight: bold; font-size: 1.1em; border-radius: 8px 8px 0 0; }
        .card-body { padding: 20px; }
        .form-row {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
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
        .form-group select,
        .form-group textarea {
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 0.95rem;
            box-sizing: border-box;
            width: 100%;
        }
        .form-group input:focus, .form-group textarea:focus { border-color: #86b7fe; outline: 0; box-shadow: 0 0 0 0.25rem rgba(13,110,253,.25); }
        .switch { position: relative; display: inline-block; width: 50px; height: 24px; }
        .switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; inset: 0; background-color: #dc3545; transition: .3s; }
        .slider:before { position: absolute; content: ""; height: 18px; width: 18px; left: 3px; bottom: 3px; background-color: white; transition: .3s; }
        input:checked + .slider { background-color: #28a745; }
        input:checked + .slider:before { transform: translateX(24px); }
        .slider.round { border-radius: 26px; }
        .slider.round:before { border-radius: 50%; }
        .toggle-inline { display: flex; align-items: center; gap: 10px; }
        .toggle-inline span { font-weight: 600; color: #444; font-size: 0.95rem; }
        .plan-name-width {
            grid-column: span 1;
        }

        .remarks-width {
            grid-column: span 2;
        }

        .popular-width {
            grid-column: 4;
        }

        .status-row {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 20px;
            align-items: end;
            margin-bottom: 20px;
        }

        @media (max-width: 768px) {
            .form-row,
            .status-row {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .remarks-width {
                grid-column: span 1;
            }

            .popular-width {
                grid-column: auto;
            }
        }

        @media (max-width: 480px) {
            .form-row,
            .status-row {
                grid-template-columns: 1fr;
            }

            .remarks-width,
            .popular-width {
                grid-column: auto;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">

    <div class="page-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
        <h2 class="page-title">
            <asp:Label ID="lblPageTitle" runat="server" Text="Add New Plan"></asp:Label>
        </h2>
        <a href="PlanDetails.aspx" class="btn btn-secondary" style="width:auto;">Back to Plans</a>
    </div>

    <div class="card">
        <div class="card-header">Plan Information</div>
        <div class="card-body">

            <div class="form-row">
                <div class="form-group" style="flex:1;">
                    <label>Plan Name <span style="color:red;">*</span></label>
                    <asp:TextBox ID="txtPlanname" runat="server" MaxLength="50"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPlanname" runat="server" ControlToValidate="txtPlanname"
                        ErrorMessage="Plan Name is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group" style="flex:1;">
                    <label>Validity (Months) <span style="color:red;">*</span></label>
                    <asp:TextBox ID="txtValidityMonth" runat="server" MaxLength="4"
                        oninput="this.value=this.value.replace(/[^0-9]/g,'')"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvValidity" runat="server" ControlToValidate="txtValidityMonth"
                        ErrorMessage="Validity is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group" style="flex:1;">
                    <label>Allowed Contacts <span style="color:red;">*</span></label>
                    <asp:TextBox ID="txtAllowedContact" runat="server" MaxLength="6"
                        oninput="this.value=this.value.replace(/[^0-9]/g,'')"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAllowedContact" runat="server" ControlToValidate="txtAllowedContact"
                        ErrorMessage="Allowed Contacts is required." ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group" style="flex: 1;">
                    <label>Amount <span style="color: red;">*</span></label>
                    <asp:TextBox ID="txtAmount" runat="server" MaxLength="10"
                        oninput="this.value=this.value.replace(/[^0-9.]/g,'')">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvAmount" runat="server"
                        ControlToValidate="txtAmount"
                        ErrorMessage="Amount is required."
                        ForeColor="Red"
                        Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group plan-name-width" style="flex:1;">
                    <label>Description</label>
                    <asp:TextBox ID="txtPlanDesc" runat="server" MaxLength="200" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>
                <div class="form-group remarks-width" style="flex:2;">
                    <label>Remarks</label>
                    <asp:TextBox ID="txtRemarks" runat="server" MaxLength="200" TextMode="MultiLine" Rows="3"></asp:TextBox>
                </div>
                <div class="form-group popular-width">
                        <label>Is Popular</label>
                        <div style="display: flex; gap: 16px; margin-top: 15px;">
                            <label style="font-weight: normal; display: flex; align-items: center; gap: 5px; cursor: pointer;">
                                <asp:RadioButton ID="rbPopularYes" runat="server" GroupName="grpPopular" Text="Yes" />
                            </label>
                            <label style="font-weight: normal; display: flex; align-items: center; gap: 5px; cursor: pointer;">
                                <asp:RadioButton ID="rbPopularNo" runat="server" GroupName="grpPopular" Text="No" Checked="true" />
                            </label>
                        </div>
                    </div>
            </div>

            <div style="display:flex; gap:30px; align-items:flex-end; margin-bottom:20px; flex-wrap:wrap;">
                
                <div style="display:flex; flex-direction:column;">
                    <label style="font-weight:600; margin-bottom:6px; color:#444; font-size:0.95rem;">Is Valid (Active)</label>
                    <div style="margin-top:15px;">
                        <label class="switch" style="margin:0;">
                            <asp:CheckBox ID="chkIsvalid" runat="server" />
                            <span class="slider round"></span>
                        </label>
                    </div>
                </div>
            </div>

            <div style="margin-top:20px; display:flex; justify-content:flex-end; gap:10px;">
                <a href="PlanDetails.aspx"
                   class="btn btn-secondary"
                   style="width:auto;"
                   onclick="return confirm('Do you want to cancel?');">
                    Cancel
                </a>

                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary" Style="width:auto;" OnClick="btnSave_Click" />
            </div>

        </div>
    </div>

    <asp:HiddenField ID="hdnPlanId" runat="server" Value="0" />

</asp:Content>
