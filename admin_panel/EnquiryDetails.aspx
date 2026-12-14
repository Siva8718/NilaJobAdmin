<%@ Page Title="Enquiry Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="EnquiryDetails.aspx.vb" Inherits="admin_panel_EnquiryDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Enquiry Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <div style="padding:1.5rem 2rem 0.5rem 2rem;">
        <h2 style="margin:0 0 1.5rem 0; font-size:1.4rem; color:#1a1a2e;">Enquiry Details</h2>

        <%-- Filter Section --%>
        <div style="background:#fff; border-radius:8px; padding:1.5rem; margin-bottom:1.5rem; box-shadow:0 1px 4px rgba(0,0,0,0.08);">
            <div style="display:flex; gap:1rem; align-items:flex-end; flex-wrap:wrap;">
                <div style="display:flex; flex-direction:column; gap:0.3rem;">
                    <label style="font-size:0.8rem; color:#666; font-weight:600;">Enquiry From :</label>
                    <asp:TextBox ID="txtFrom" runat="server" TextMode="Date"
                        style="border:1px solid #ccc; border-radius:5px; padding:6px 10px; font-size:0.9rem; width:160px; height:34px; box-sizing:border-box;" />
                </div>
                <div style="display:flex; flex-direction:column; gap:0.3rem;">
                    <label style="font-size:0.8rem; color:#666; font-weight:600;">Enquiry To :</label>
                    <asp:TextBox ID="txtTo" runat="server" TextMode="Date"
                        style="border:1px solid #ccc; border-radius:5px; padding:6px 10px; font-size:0.9rem; width:160px; height:34px; box-sizing:border-box;" />
                </div>
                <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click"
                    style="background:#1a73e8; color:#fff; border:none; border-radius:5px; padding:8px 22px; font-size:0.9rem; cursor:pointer; height:36px;" />
            </div>
            <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:0.8rem; font-weight:600; font-size:0.9rem;"></asp:Label>
        </div>

        <%-- Grid --%>
        <div style="background:#fff; border-radius:8px; box-shadow:0 1px 4px rgba(0,0,0,0.08); overflow:hidden;">
            <asp:Repeater ID="rptEnquiry" runat="server">
                <HeaderTemplate>
                    <div style="overflow-x:auto;">
                    <table style="width:100%; border-collapse:collapse; font-size:0.88rem;">
                        <thead>
                            <tr style="background:#f8f9fa;">
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">#</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Enquiry ID</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Full Name</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Mobile</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Email</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Course</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Enquiry Date</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr style="border-bottom:1px solid #f0f0f0;">
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Container.ItemIndex + 1 %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("EnquiryID") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("FullName") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("Mobile") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("Email") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("Course") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("EnquiryDate", "{0:dd-MM-yyyy}") %></td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    </div>
                    <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptEnquiry.Items.Count = 0 %>'
                        Text="<div style='padding:2rem; text-align:center; color:#888;'>No records found.</div>">
                    </asp:Label>
                </FooterTemplate>
            </asp:Repeater>

            <%-- Pagination --%>
            <div style="display:flex; justify-content:space-between; align-items:center; padding:0.8rem 1rem; border-top:1px solid #dee2e6; background:#fafafa;">
                <asp:Label ID="lblTotalCount" runat="server" style="font-weight:600; font-size:0.88rem;"></asp:Label>
                <div style="display:flex; gap:0.5rem; align-items:center;">
                    <asp:LinkButton ID="btnPrev" runat="server" OnClick="btnPrev_Click"
                        style="background:#f1f3f4; color:#333; border:1px solid #dadce0; border-radius:4px; padding:5px 14px; font-size:0.85rem; text-decoration:none;">
                        <i class="fas fa-chevron-left"></i> Prev
                    </asp:LinkButton>
                    <asp:Label ID="lblPageInfo" runat="server" style="margin:0 0.4rem; color:#666; font-size:0.88rem; font-weight:500;"></asp:Label>
                    <asp:LinkButton ID="btnNext" runat="server" OnClick="btnNext_Click"
                        style="background:#f1f3f4; color:#333; border:1px solid #dadce0; border-radius:4px; padding:5px 14px; font-size:0.85rem; text-decoration:none;">
                        Next <i class="fas fa-chevron-right"></i>
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
