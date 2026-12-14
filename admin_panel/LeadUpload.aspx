<%@ Page Title="Lead Upload" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="LeadUpload.aspx.vb" Inherits="admin_panel_LeadUpload" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Lead Upload
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <asp:HiddenField ID="hfOpenModal" runat="server" Value="0" />
    <asp:HiddenField ID="hfOpenError" runat="server" Value="0" />
    <asp:HiddenField ID="hfErrorText" runat="server" Value="" />

    <%-- Page Header --%>
    <div style="padding:1.5rem 2rem 0.5rem 2rem;">
        <h2 style="margin:0 0 1.5rem 0; font-size:1.4rem; color:#1a1a2e;">Lead Upload</h2>

        <%-- Upload Section --%>
        <div style="background:#fff; border-radius:8px; padding:1.5rem; margin-bottom:1.5rem; box-shadow:0 1px 4px rgba(0,0,0,0.08);">
            <div style="display:flex; gap:1rem; align-items:flex-end; flex-wrap:wrap;">
                <div style="display:flex; flex-direction:column; gap:0.3rem;">
                    <label style="font-size:0.8rem; color:#666; font-weight:600;">File Name :</label>
                    <asp:FileUpload ID="fuLeads" runat="server" accept=".xlsx"
                        style="border:1px solid #ccc; border-radius:5px; padding:0; font-size:0.9rem; width:300px; background:#fff; height:34px; line-height:34px;" />
                </div>
                <asp:Button ID="btnUpload" runat="server" Text="Upload" OnClick="btnUpload_Click"
                    style="background:#1a73e8; color:#fff; border:none; border-radius:5px; padding:8px 22px; font-size:0.9rem; cursor:pointer; height:36px;    margin: 0px 10px 0px 10px;" />
                <asp:LinkButton ID="btnDownloadTemplate" runat="server" OnClick="btnDownloadTemplate_Click"
                    style="background:#f1f3f4; color:#1a73e8; border:1px solid #dadce0; border-radius:5px; padding:7px 16px; font-size:0.9rem; text-decoration:none; height:36px; display:inline-flex; align-items:center; gap:6px;">
                    <i class="fas fa-download"></i> Download Template
                </asp:LinkButton>
            </div>
            <asp:Label ID="lblMsg" runat="server" style="display:block; margin-top:0.8rem; font-weight:600; font-size:0.9rem;"></asp:Label>
        </div>

        <%-- Upload Summary Grid --%>
        <div style="background:#fff; border-radius:8px; box-shadow:0 1px 4px rgba(0,0,0,0.08); overflow:hidden;">
            <asp:Repeater ID="rptUploads" runat="server" OnItemCommand="rptUploads_ItemCommand">
                <HeaderTemplate>
                    <div style="overflow-x:auto;">
                    <table style="width:100%; border-collapse:collapse; font-size:0.88rem;">
                        <thead>
                            <tr style="background:#f8f9fa;">
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">File ID</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">File Name</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Total Records</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Upload On</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:left; white-space:nowrap; font-weight:600; color:#495057;">Upload By</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:center; white-space:nowrap; font-weight:600; color:#495057;">Errors</th>
                                <th style="padding:10px 14px; border-bottom:2px solid #dee2e6; text-align:center; white-space:nowrap; font-weight:600; color:#495057;">View</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr style="border-bottom:1px solid #f0f0f0;">
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("FileId") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("FileName") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("TotalRecords") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("UploadOn", "{0:dd-MM-yyyy hh:mm tt}") %></td>
                        <td style="padding:9px 14px; white-space:nowrap;"><%# Eval("UploadBy") %></td>
                        <td style="padding:9px 14px; text-align:center; white-space:nowrap;">
                            <asp:LinkButton ID="lbViewError" runat="server"
                                CommandName="ViewError"
                                CommandArgument='<%# Eval("FileId") & "|" & Eval("FileName") %>'
                                Visible='<%# CInt(Eval("SkippedRecords")) > 0 %>'
                                style="background:#fff3cd; color:#856404; border:1px solid #ffc107; border-radius:4px; padding:3px 12px; font-size:0.82rem; text-decoration:none; cursor:pointer;">
                                <%# Eval("SkippedRecords") %> Errors
                            </asp:LinkButton>
                            <asp:Label runat="server" Visible='<%# CInt(Eval("SkippedRecords")) = 0 %>'
                                style="color:#28a745; font-size:0.82rem; font-weight:600;">&#10003; None</asp:Label>
                        </td>
                        <td style="padding:9px 14px; text-align:center; white-space:nowrap;">
                            <asp:LinkButton ID="lbView" runat="server"
                                CommandName="ViewDetail"
                                CommandArgument='<%# Eval("FileId") & "|" & Eval("FileName") %>'
                                style="background:#1a73e8; color:#fff; border:none; border-radius:4px; padding:3px 14px; font-size:0.82rem; text-decoration:none; cursor:pointer;">
                                View
                            </asp:LinkButton>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                    </div>
                    <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptUploads.Items.Count = 0 %>'
                        Text="<div style='padding:2rem; text-align:center; color:#888;'>No uploads found.</div>">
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

    <%-- Lead Details Popup Modal --%>
    <div id="leadDetailModal" style="display:none; position:fixed; z-index:9999; left:0; top:0; width:100%; height:100%; overflow:auto; background:rgba(0,0,0,0.5);">
        <div style="background:#fff; margin:3% auto; border-radius:8px; width:96%; max-width:1300px; box-shadow:0 5px 20px rgba(0,0,0,0.3); display:flex; flex-direction:column; max-height:90vh;">
            <div style="display:flex; justify-content:space-between; align-items:center; padding:1rem 1.5rem; border-bottom:1px solid #ddd; flex-shrink:0;">
                <h3 style="margin:0; font-size:1.1rem; color:#333;">
                    <asp:Label ID="lblModalTitle" runat="server" Text="Lead Details"></asp:Label>
                </h3>

                <div style="display:flex; align-items:center; gap:12px;">
                    <asp:Button ID="btnExportExcel" runat="server"
                        Text="Export Excel"
                        OnClick="btnExportExcel_Click"
                        CausesValidation="false"
                        UseSubmitBehavior="false"
                        style="background:#198754; color:#fff; border:none; border-radius:5px; padding:8px 16px; font-size:0.88rem; cursor:pointer;" />

                    <button type="button"
                        onclick="document.getElementById('leadDetailModal').style.display='none'"
                        style="font-size:1.5rem; font-weight:bold; color:#aaa; cursor:pointer; border:none; background:transparent; line-height:1;">
                        &times;
                    </button>
                </div>
            </div>
            <div style="padding:1rem 1.5rem; overflow:hidden; flex:1; display:flex; flex-direction:column;">
                <div style="flex:1; overflow:auto; border:1px solid #ddd;">
                    <asp:Repeater ID="rptLeadDetails" runat="server">
                        <HeaderTemplate>
                            <table style="width:100%; border-collapse:collapse; font-size:0.85rem;">
                                <thead>
                                    <tr>
                                        <th style="background:#f8f9fa; font-weight:600; color:#333; padding:8px 10px; border:1px solid #ddd; white-space:nowrap; position:sticky; top:0; z-index:2;">Full Name</th>
                                        <th style="background:#f8f9fa; font-weight:600; color:#333; padding:8px 10px; border:1px solid #ddd; white-space:nowrap; position:sticky; top:0; z-index:2;">Date of Birth</th>
                                        <th style="background:#f8f9fa; font-weight:600; color:#333; padding:8px 10px; border:1px solid #ddd; white-space:nowrap; position:sticky; top:0; z-index:2;">WhatsApp</th>
                                        <th style="background:#f8f9fa; font-weight:600; color:#333; padding:8px 10px; border:1px solid #ddd; white-space:nowrap; position:sticky; top:0; z-index:2;">Education</th>
                                        <th style="background:#f8f9fa; font-weight:600; color:#333; padding:8px 10px; border:1px solid #ddd; white-space:nowrap; position:sticky; top:0; z-index:2;">City</th>
                                        <th style="background:#f8f9fa; font-weight:600; color:#333; padding:8px 10px; border:1px solid #ddd; white-space:nowrap; position:sticky; top:0; z-index:2;">CreatedOn</th>
                                    </tr>
                                </thead>
                                <tbody>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td style="padding:7px 10px; border:1px solid #ddd; white-space:nowrap;"><%# Eval("full_name") %></td>
                                <td style="padding:7px 10px; border:1px solid #ddd; white-space:nowrap;"><%# Eval("date_of_birth") %></td>
                                <td style="padding:7px 10px; border:1px solid #ddd; white-space:nowrap;"><%# Eval("whatsapp_number") %></td>
                                <td style="padding:7px 10px; border:1px solid #ddd; white-space:nowrap;"><%# Eval("education_level") %></td>
                                <td style="padding:7px 10px; border:1px solid #ddd; white-space:nowrap;"><%# Eval("city") %></td>
                                <td style="padding:7px 10px; border:1px solid #ddd; white-space:nowrap;"><%# Eval("createdon") %></td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                                </tbody>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </div>
                <div style="padding:0.6rem 0 0 0; flex-shrink:0;">
                    <asp:Label ID="lblPopupCount" runat="server" style="font-weight:600; font-size:0.9rem;"></asp:Label>
                </div>
            </div>
        </div>
    </div>

    <%-- Error Details Popup Modal --%>
    <div id="errorModal" style="display:none; position:fixed; z-index:10000; left:0; top:0; width:100%; height:100%; overflow:auto; background:rgba(0,0,0,0.5);">
        <div style="background:#fff; margin:5% auto; border-radius:8px; width:90%; max-width:700px; box-shadow:0 5px 20px rgba(0,0,0,0.3); display:flex; flex-direction:column; max-height:80vh;">
            <div style="display:flex; justify-content:space-between; align-items:center; padding:1rem 1.5rem; border-bottom:1px solid #ddd; flex-shrink:0;">
                <h3 style="margin:0; font-size:1.1rem; color:#c0392b;">
                    <asp:Label ID="lblErrorTitle" runat="server" Text="Upload Errors"></asp:Label>
                </h3>
                <button type="button" onclick="document.getElementById('errorModal').style.display='none'"
                    style="font-size:1.5rem; font-weight:bold; color:#aaa; cursor:pointer; border:none; background:transparent; line-height:1;">&times;</button>
            </div>
            <div style="padding:1rem 1.5rem; overflow-y:auto; flex:1;">
                <asp:Label ID="lblErrorContent" runat="server"
                    style="display:block; font-size:0.85rem; color:#c0392b; white-space:pre-wrap; font-family:monospace; background:#fff5f5; padding:10px; border:1px solid #fcc; border-radius:4px; line-height:1.6;">
                </asp:Label>
            </div>
        </div>
    </div>

    <script>
        window.onload = function () {
            if ('<%= hfOpenModal.Value %>' === '1') {
                document.getElementById('leadDetailModal').style.display = 'block';
            }
            if ('<%= hfOpenError.Value %>' === '1') {
                document.getElementById('errorModal').style.display = 'block';
            }
        };
        window.onclick = function (e) {
            var m1 = document.getElementById('leadDetailModal');
            var m2 = document.getElementById('errorModal');
            if (e.target === m1) m1.style.display = 'none';
            if (e.target === m2) m2.style.display = 'none';
        };
    </script>

</asp:Content>
