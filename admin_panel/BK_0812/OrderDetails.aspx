<%@ Page Title="Order Form" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="OrderDetails.aspx.vb" Inherits="admin_panel_OrderDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Order Form
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="page-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
        <h2 class="page-title">Order Form</h2>
        <a href="OrderEdit.aspx" class="btn btn-primary" style="width:auto;">+ Add New Order</a>
    </div>

    <div class="filter-section" style="margin-bottom:2rem; display:flex; gap:1rem; align-items:center; flex-wrap:wrap;">
        <div style="display:flex; flex-direction:column;">
            <label style="font-size:0.8rem; color:var(--text-secondary); margin-bottom:0.2rem;">Search</label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" Style="width:250px;" placeholder="Company, Job Title..."></asp:TextBox>
        </div>
        <div style="display:flex; flex-direction:column;">
            <label style="font-size:0.8rem; color:var(--text-secondary); margin-bottom:0.2rem;">Status</label>
            <asp:DropDownList ID="ddlFilterStatus" runat="server" CssClass="form-control" Style="width:150px;">
                <asp:ListItem Text="All" Value=""></asp:ListItem>
                <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
            </asp:DropDownList>
        </div>
        <div style="display:flex; align-items:flex-end; padding-bottom:2px; margin:17px 0 0 5px;">
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" Style="width:auto; margin-right:0.5rem;" OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" Style="width:auto; background-color:var(--text-secondary);" OnClick="btnClear_Click" />
        </div>
    </div>

    <div class="table-container">
        <asp:Repeater ID="rptOrders" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Company Code</th>
                            <th>Location</th>
                            <th>Scheme</th>
                            <th>Payment Mode</th>
                            <th>Paid Amount</th>
                            <th>Staff</th>
                            <th>Payment Date</th>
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
                    <td><%# Eval("Companycode") %></td>
                    <td><%# Eval("Location") %></td>
                    <td><%# Eval("Planname") %></td>
                    <td><%# Eval("PaymentMode") %></td>
                    <td><%# Eval("PaidAmount") %></td>
                    <td><%# Eval("Staffname") %></td>
                    <td><%# Eval("PaymentDate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("Expirydate", "{0:dd-MM-yyyy}") %></td>
                    <td><%# Eval("Status") %></td>
                    <td><%# Eval("Enteredon", "{0:dd-MM-yyyy}") %></td>
                    <td style="text-align:center;">
                        <button type="button" class="btn btn-primary" onclick="window.location.href='OrderEdit.aspx?orderid=<%# Eval("Paymentid") %>'" title="Edit">Edit</button>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptOrders.Items.Count = 0 %>'
                    Text="<div style='padding:2rem; text-align:center; color:var(--text-secondary);'>No orders found.</div>">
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
