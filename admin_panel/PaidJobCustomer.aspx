<%@ Page Title="Paid Job Customer" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="PaidJobCustomer.aspx.vb" Inherits="admin_panel_PaidJobCustomer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Paid Job Customer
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

    /* Search Filter */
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

    .filter-group input {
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
            grid-template-columns: minmax(0, 1fr) auto;
            gap: 12px;
            align-items: end;
        }

        .filter-group {
            width: 100%;
        }

        .filter-group input {
            width: 100% !important;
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

        .filter-section {
            grid-template-columns: 1fr;
            gap: 12px;
            margin-bottom: 1.2rem;
        }

        .filter-group input {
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
        <h2 class="page-title">Paid Job Customer</h2>
    </div>

    
<div class="filter-section">

    <div class="filter-group">
        <label>Search</label>

        <asp:TextBox ID="txtSearch" runat="server"
            CssClass="form-control"
            Style="width:250px;"
            placeholder="Employer Code...">
        </asp:TextBox>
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
        <asp:Repeater ID="rptOrders" runat="server">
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
                            <th>Amount</th>
                            <th>Effective Date</th>
                            <th>Expiry Date</th>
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
                    <td><%# Eval("Amount") %></td>
                    <td><%# Eval("EffectiveDate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("Expirydate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("Status") %></td>
                    <td><%# Eval("Enteredon", "{0:dd-MM-yyyy}") %></td>
                    <td style="text-align:center;">
                        <button type="button" class="btn btn-primary" onclick="window.location.href='OrderJobEdit.aspx?jobDetailId=<%# Eval("JobDetailId") %>&from=paid'" title="Edit">Edit</button>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptOrders.Items.Count = 0 %>'
                    Text="<div style='padding:2rem; text-align:center; color:var(--text-secondary);'>No paid job customers found.</div>">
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
