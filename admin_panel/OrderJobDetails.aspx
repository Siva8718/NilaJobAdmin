<%@ Page Title="Order Job Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="OrderJobDetails.aspx.vb" Inherits="admin_panel_OrderJobDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Order Job Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    
<style>
    /* Page Header */
    .page-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 1.5rem;
        gap: 12px;
    }

    /* Search Filters */
    .filter-section {
        display: flex;
        gap: 1rem;
        align-items: flex-end;
        flex-wrap: wrap;
        margin-bottom: 2rem;
    }

    .filter-group {
        display: flex;
        flex-direction: column;
        min-width: 0;
    }

    .filter-group label {
        font-size: 0.8rem;
        color: var(--text-secondary);
        margin-bottom: 5px;
    }

    .filter-group input,
    .filter-group select {
        height: 42px;
        padding: 8px 12px;
        box-sizing: border-box;
    }

    .filter-actions {
        display: flex;
        gap: 8px;
        align-items: center;
    }

    /* Table */
    .table-container {
        width: 100%;
        overflow-x: auto;
        -webkit-overflow-scrolling: touch;
        border-radius: 8px;
    }

    .data-table {
        width: 100%;
        min-width: 1150px;
        border-collapse: collapse;
    }

    .data-table th,
    .data-table td {
        padding: 12px 14px;
        white-space: nowrap;
    }

    .data-table th {
        font-weight: 600;
    }

    .data-table td .btn {
        padding: 6px 14px;
        font-size: 0.85rem;
    }

    /* Pagination */
    .pagination-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 12px;
        padding: 1rem;
        background: var(--surface);
        border-top: 1px solid var(--border);
    }

    .pagination-controls {
        display: flex;
        gap: 0.5rem;
        align-items: center;
    }

    /* Tablet */
    @media screen and (max-width: 768px) {

        .page-header {
            flex-wrap: wrap;
        }

        .filter-section {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 12px;
            align-items: end;
        }

        .filter-group {
            width: 100%;
        }

        .filter-group input,
        .filter-group select {
            width: 100% !important;
        }

        .filter-actions {
            grid-column: 1 / -1;
            margin: 0 !important;
            padding: 0 !important;
        }
    }

    /* Mobile */
    @media screen and (max-width: 576px) {

        .page-header {
            align-items: center;
            margin-bottom: 1rem;
        }

        .page-title {
            font-size: 1.25rem;
            margin: 0;
        }

        .page-header .btn {
            font-size: 0.85rem;
            padding: 9px 12px;
        }

        .filter-section {
            grid-template-columns: 1fr;
            gap: 12px;
            margin-bottom: 1.2rem;
        }

        .filter-group input,
        .filter-group select {
            width: 100% !important;
            font-size: 16px;
        }

        .filter-actions {
            display: flex;
            width: 100%;
            gap: 10px;
        }

        .filter-actions .btn {
            flex: 1;
            width: 50% !important;
            min-height: 42px;
        }

        /* Responsive Table */
        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        .data-table {
            min-width: 1150px;
        }

        .data-table th,
        .data-table td {
            padding: 10px;
            font-size: 0.85rem;
        }

        /* Pagination */
        .pagination-footer {
            flex-direction: column;
            align-items: stretch;
            gap: 12px;
            padding: 12px;
        }

        .total-count {
            text-align: center;
        }

        .pagination-controls {
            justify-content: space-between;
            width: 100%;
            gap: 5px;
        }

        .pagination-controls .btn {
            padding: 8px 12px !important;
            font-size: 0.8rem !important;
        }

        .pagination-controls span {
            font-size: 0.8rem !important;
            text-align: center;
        }
    }
</style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">

    <div class="page-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
        <h2 class="page-title">Order Job Details</h2>
        <a href="OrderJobEdit.aspx" class="btn btn-primary" style="width:auto;">+ Add Job</a>
    </div>

    
<div class="filter-section">

    <div class="filter-group">
        <label>Search</label>

        <asp:TextBox ID="txtSearch" runat="server"
            CssClass="form-control"
            Style="width:250px;"
            placeholder="Employer Code, Job Code...">
        </asp:TextBox>
    </div>

    <div class="filter-group">
        <label>Status</label>

        <asp:DropDownList ID="ddlFilterStatus" runat="server"
            CssClass="form-control"
            Style="width:150px;">

            <asp:ListItem Text="All" Value=""></asp:ListItem>
            <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
            <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>

        </asp:DropDownList>
    </div>

    <div class="filter-actions">

        <asp:Button ID="btnSearch" runat="server"
            Text="Search"
            CssClass="btn"
            Style="width:auto;"
            OnClick="btnSearch_Click" />

        <asp:Button ID="btnClear" runat="server"
            Text="Clear"
            CssClass="btn"
            Style="width:auto; background-color:var(--text-secondary);"
            OnClick="btnClear_Click" />

    </div>

</div>


    <div class="table-container">
        <asp:Repeater ID="rptJobs" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>JobDetail ID</th>
                            <th>Employer Code</th>
                            <th>Job Code</th>
                            <th>Job Title</th>
                            <th>Payment Mode</th>
                            <th>Payment Date</th>
                            <th>Effective Date</th>
                            <th>Expiry Date</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Date</th>
                            <th style="text-align:center;">Edit</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("JobDetailId") %></td>
                    <td><%# Eval("EmployerCode") %></td>
                    <td><%# Eval("Jobcode") %></td>
                    <td><%# Eval("JobTitle") %></td>
                    <td><%# Eval("PaymentMode") %></td>
                    <td><%# Eval("PaymentDate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("EffectiveDate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("Expirydate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("Amount") %></td>
                    <td><%# Eval("Status") %></td>
                    <td><%# Eval("Enteredon", "{0:dd-MM-yyyy}") %></td>
                    <td style="text-align:center;">
                        <button type="button" class="btn btn-primary" style="width:auto; font-size:0.85rem;"
                            onclick="window.location.href='OrderJobEdit.aspx?jobDetailId=<%# Eval("JobDetailId") %>'">Edit</button>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptJobs.Items.Count = 0 %>'
                    Text="<div style='padding:2rem; text-align:center; color:var(--text-secondary);'>No job records found.</div>">
                </asp:Label>
            </FooterTemplate>
        </asp:Repeater>

        <div class="pagination-footer" style="display:flex; justify-content:space-between; align-items:center; padding:1rem; background:var(--surface); border-top:1px solid var(--border);">
            <div class="total-count">
                <asp:Label ID="lblTotalCount" runat="server" Font-Bold="true"></asp:Label>
            </div>
            <div class="pagination-controls" style="display:flex; gap:0.5rem; align-items:center;">
                <asp:LinkButton ID="btnPrev" runat="server" CssClass="btn" Style="padding:0.5rem 1rem; width:auto; font-size:0.85rem;" OnClick="btnPrev_Click"><i class="fas fa-chevron-left"></i> Prev</asp:LinkButton>
                <asp:Label ID="lblPageInfo" runat="server" Style="margin:0 0.5rem; color:var(--text-secondary); font-size:0.9rem; font-weight:500;"></asp:Label>
                <asp:LinkButton ID="btnNext" runat="server" CssClass="btn" Style="padding:0.5rem 1rem; width:auto; font-size:0.85rem;" OnClick="btnNext_Click">Next <i class="fas fa-chevron-right"></i></asp:LinkButton>
            </div>
        </div>
    </div>

</asp:Content>
