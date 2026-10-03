<%@ Page Title="Employer Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="EmployerDetails.aspx.vb" Inherits="admin_panel_EmployerDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Employer Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <style>
        /* Hide layout elements on this page since it opens in a new window */
        .sidebar,
        .topbar,
        .logout-btn {
            display: none !important;
        }
        .detail-page-wrapper {
            background: var(--surface);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-bottom: 2rem;
        }
        .header-action {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="header-action">
        <h2 class="page-title">Employer Details</h2>
    </div>
       <asp:Repeater ID="rptemp" runat="server">
             <ItemTemplate>
    <div class="detail-page-wrapper">
        <!-- Company Information -->
        <div class="detail-section">
            <h4 class="detail-title">Company Information</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Company Name</span>
                    <span class="detail-value" id="lblCompanyName"><%# Eval("company_name") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Company Type</span>
                    <span class="detail-value" id="lblCompanyType"><%# Eval("company_type") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Industry</span>
                    <span class="detail-value" id="lblIndustry"><%# Eval("industry") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Company Size</span>
                    <span class="detail-value" id="lblCompanySize"><%# Eval("company_size") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Company Website</span>
                    <span class="detail-value" id="lblCompanyWebsite"><%# Eval("company_website") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">GST Number</span>
                    <span class="detail-value" id="lblGSTNumber"><%# Eval("gst_number") %></span>
                </div>
            
            </div>
        </div>

        <!-- Contact Person -->
        <div class="detail-section">
            <h4 class="detail-title">Contact Person</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">HR Name</span>
                    <span class="detail-value" id="lblHRName"><%# Eval("contact_name") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Designation</span>
                    <span class="detail-value" id="lblDesignation"><%# Eval("designation") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Official Email ID</span>
                    <span class="detail-value" id="lblEmail"><%# Eval("contact_email") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Mobile Number</span>
                    <span class="detail-value" id="lblPhoneNumber"><%# Eval("contact_mobile") %></span>
                </div>
            </div>
        </div>
    </div>
 </ItemTemplate>
    </asp:Repeater>
</asp:Content>
