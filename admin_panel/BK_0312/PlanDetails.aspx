<%@ Page Title="Plan Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="PlanDetails.aspx.vb" Inherits="admin_panel_PlanDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Plan Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="page-header" style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1.5rem;">
        <h2 class="page-title">Plan Details</h2>
        <a href="PlanEdit.aspx" class="btn btn-primary" style="width:auto;">+ Add New Plan</a>
    </div>

    <div class="filter-section" style="margin-bottom: 2rem; display: flex; gap: 1rem; align-items: center; flex-wrap: wrap;">
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Status</label>
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" Style="width: 130px;">
                <asp:ListItem Text="Show All" Value="ShowAll" Selected="True"></asp:ListItem>
                <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                <asp:ListItem Text="InActive" Value="InActive"></asp:ListItem>
            </asp:DropDownList>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Search</label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" Style="width: 250px;" placeholder="Plan Name, Description..."></asp:TextBox>
        </div>
        <div style="display: flex; align-items: flex-end; padding-bottom: 2px; margin: 17px 0px 0px 5px;">
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" Style="width: auto; margin-right: 0.5rem;" OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" Style="width: auto; background-color: var(--text-secondary);" OnClick="btnClear_Click" />
        </div>
    </div>

    <div class="table-container">
        <asp:Repeater ID="rptPlans" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Plan Name</th>
                            <th>Description</th>
                            <th>Validity (Months)</th>
                            <th>Allowed Contacts</th>
                            <th>Amount</th>
                            <th>Popular</th>
                            <th>Status</th>
                            <th>Entered On</th>
                            <th style="text-align:center;">Edit</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("Planname") %></td>
                    <td><%# Eval("PlanDesc") %></td>
                    <td><%# Eval("ValidityMonth") %></td>
                    <td><%# Eval("AllowedContact") %></td>
                    <td><%# Eval("Price") %></td>
                    <td><%# If(Eval("Ispouplar").ToString() = "True", "Yes", "No") %></td>
                    <td>
                        <span style='color: <%# If(Eval("Isvalid").ToString() = "True", "#28a745", "#dc3545") %>; font-weight:600;'>
                            <%# If(Eval("Isvalid").ToString() = "True", "Active", "InActive") %>
                        </span>
                    </td>
                    <td><%# Eval("EnteredOn", "{0:dd-MM-yyyy}") %></td>
                    <td style="text-align:center;">
                        <button type="button" class="btn btn-primary" onclick="window.location.href='PlanEdit.aspx?planid=<%# Eval("PlanId") %>'" title="Edit Plan">Edit</button>
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptPlans.Items.Count = 0 %>'
                    Text="<div style='padding: 2rem; text-align: center; color: var(--text-secondary);'>No plans found.</div>">
                </asp:Label>
            </FooterTemplate>
        </asp:Repeater>

        <div class="pagination-footer" style="display: flex; justify-content: space-between; align-items: center; padding: 1rem; background: var(--surface); border-top: 1px solid var(--border);">
            <div class="total-count">
                <asp:Label ID="lblTotalCount" runat="server" Font-Bold="true"></asp:Label>
            </div>
            <div class="pagination-controls" style="display: flex; gap: 0.5rem; align-items: center;">
                <asp:LinkButton ID="btnPrev" runat="server" CssClass="btn" Style="padding: 0.5rem 1rem; width: auto; font-size: 0.85rem;" OnClick="btnPrev_Click"><i class="fas fa-chevron-left"></i> Prev</asp:LinkButton>
                <asp:Label ID="lblPageInfo" runat="server" Style="margin: 0 0.5rem; color: var(--text-secondary); font-size: 0.9rem; font-weight: 500;"></asp:Label>
                <asp:LinkButton ID="btnNext" runat="server" CssClass="btn" Style="padding: 0.5rem 1rem; width: auto; font-size: 0.85rem;" OnClick="btnNext_Click">Next <i class="fas fa-chevron-right"></i></asp:LinkButton>
            </div>
        </div>
    </div>

</asp:Content>
