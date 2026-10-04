<%@ Page Title="Job Postings" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="PostingJob.aspx.vb" Inherits="admin_panel_PostingJob" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Posted Jobs
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script>
        function openModal(id) {      
           newwindow=window.open("JobAdd.aspx?jbid=" + id,"jpprf",'height=2000,width=1500');
           if (window.focus) {newwindow.focus()}
           return false;
        }
    </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
<script type="text/javascript">
        function Confirm() {
            return confirm("Are you sure you want to delete?");
        }
    </script>
    <h2 class="page-title">Posted Jobs</h2>

    <div class="filter-section" style="margin-bottom: 2rem; display: flex; gap: 1rem; align-items: center; flex-wrap: wrap;">
        <!-- Type -->
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Type</label>
            <asp:DropDownList ID="ddlType" runat="server" CssClass="form-control" Style="width: 130px;">
                <asp:ListItem Text="Show All" Value="ShowAll" Selected="True"></asp:ListItem>
                <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                <asp:ListItem Text="InActive" Value="InActive"></asp:ListItem>
            </asp:DropDownList>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">From Date</label>
            <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control" TextMode="Date" style="width: auto;"></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">To Date</label>
            <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" TextMode="Date" style="width: auto;"></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Mobile No</label>
            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" style="width: 160px;" MaxLength="10" placeholder="Mobile No..."></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" style="width: 200px;" placeholder="Email..."></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Search</label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" style="width: 250px;" placeholder="Company, Job Title, Location..."></asp:TextBox>
        </div>
        <div style="display: flex; align-items: flex-end; padding-bottom: 2px;margin: 17px 0px 0px 5px;">
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" style="width: auto; margin-right: 0.5rem;" OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" style="width: auto; background-color: var(--text-secondary);" OnClick="btnClear_Click" />
        </div>
    </div>

    <div class="table-container">
        <asp:Repeater ID="rptPostings" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
			 <th>ID</th>
			 <th>JOB ID</th>
                            <th>Employer Code</th>
                            <th>Company Name</th>
                            <th>Job Title</th>
                            <th>Job Location</th>
                            <th>Posted On</th>
                            <th>Emp Mapped</th>
                            <th>Status</th>
 			 <th>Edit</th>
 			 
                           <th style="text-align: center;">Delete</th> 
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                        <tr>
<td>	 <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("id") %>'></asp:Label> </td>
 <td><%# Eval("Jobid") %></td>
                            <td><%# Eval("employer_code") %></td>
                            <td><%# Eval("Compname") %></td>
                            <td><%# Eval("JobTitle") %></td>
                            <td><%# Eval("Joblocation") %></td>
                             <td><%# Eval("EnteredOn") %></td>
                            <td><%# Eval("EmpMapped") %></td>
                            <td><%# Eval("Status") %></td>
                              <td style="text-align: center;">
                                  <button type="button" class="btn btn-primary" onclick="window.location.href='JobEdit.aspx?jbid=<%# Eval("id") %>&empmapped=<%# Eval("EmpMapped") %>'" title="View Job Details">Edit</button>
                              </td>
<!--
                              <td style="text-align: center;">
                                  <button type="button" class="btn btn-primary" onclick='openModal(<%# Eval("jobid") %>)' title="Edit Details">
                                   Edit Full
                                 </button>
                             </td> -->

 <td style="text-align: center;"> <asp:Button ID="btnDelete" name="btnDelete" runat="server" class="btn btn-primary" Text="Delete" 
 OnClientClick="return Confirm()" onclick="Lnk_but_del_Click" />

                          
                            </td>
                        </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptPostings.Items.Count = 0 %>' Text="<div style='padding: 2rem; text-align: center; color: var(--text-secondary);'>No job postings found.</div>"></asp:Label>
            </FooterTemplate>
        </asp:Repeater>
        
        <div class="pagination-footer" style="display: flex; justify-content: space-between; align-items: center; padding: 1rem; background: var(--surface); border-top: 1px solid var(--border);">
            <div class="total-count">
                <asp:Label ID="lblTotalCount" runat="server" Font-Bold="true"></asp:Label>
            </div>
            <div class="pagination-controls" style="display: flex; gap: 0.5rem; align-items: center;">
                <asp:LinkButton ID="btnPrev" runat="server" CssClass="btn" style="padding: 0.5rem 1rem; width: auto; font-size: 0.85rem;" OnClick="btnPrev_Click"><i class="fas fa-chevron-left"></i> Prev</asp:LinkButton>
                <asp:Label ID="lblPageInfo" runat="server" style="margin: 0 0.5rem; color: var(--text-secondary); font-size: 0.9rem; font-weight: 500;"></asp:Label>
                <asp:LinkButton ID="btnNext" runat="server" CssClass="btn" style="padding: 0.5rem 1rem; width: auto; font-size: 0.85rem;" OnClick="btnNext_Click">Next <i class="fas fa-chevron-right"></i></asp:LinkButton>
            </div>
        </div>
    </div>

</asp:Content>
