 <%@ Page Title="Job Register" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="JobRegister.aspx.vb" Inherits="admin_panel_JobRegister" EnableEventValidation="true"%>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Job Registrations
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
<script type="text/javascript">
        function Confirm1() {
            return confirm("Are you sure you want to delete?");
        }
    </script>
    <script>
        // Data populated from code-behind
        var jobData = <%= GetJobDataJson() %>;

        function openModal(id) {      
 
  newwindow=window.open("Jobdetails.aspx?id=" + id,"jprf",'height=2000,width=1500');
       if (window.focus) {newwindow.focus()}
       return false;
	window.Open() ;
        }

        function deleprof(id,name) {      
 
   var conf=	confirm('Do you want to delete '+ name +" profile");
	if(conf)
{ 
		return true;
}
	else
		return flase;
return false;
        }


        function closeModal() {
            document.getElementById('jobModal').classList.remove('active');
        }

        function downloadDocument(path) {

            if (!path || path.trim() === "") {
                alert("Document not available.");
                return false;
            }

            var iframe = document.createElement("iframe");

            iframe.style.display = "none";

            iframe.src = window.location.pathname +
                "?downloadFile=" + encodeURIComponent(path);

            document.body.appendChild(iframe);

            // Download request sent
            setTimeout(function () {
                alert("Document downloaded successfully.");
                document.body.removeChild(iframe);
            }, 1000);

            return false;
        }




 </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    
    <h2 class="page-title">Job Registrations</h2>

    <div class="filter-section" style="margin-bottom: 2rem; display: flex; gap: 1rem; align-items: center; flex-wrap: wrap;">
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">From Date</label>
            <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control" TextMode="Date" style="width: auto;"></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">To Date</label>
            <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" TextMode="Date" style="width: auto;"></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Search</label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" style="width: 250px;" placeholder="Name, Mobile..."></asp:TextBox>
        </div>
        <div style="display: flex; align-items: flex-end; padding-bottom: 2px;">
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" style="width: auto; margin-right: 0.5rem;" OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" style="width: auto; background-color: var(--text-secondary);" OnClick="btnClear_Click" />
        </div>
    </div>

    <div class="table-container" style="overflow-x: auto;">
        <asp:Repeater ID="rptJobs" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
			    <th>Reg. No</th>	
                            <th>Name</th>
                            <th>Age</th>
                            <th>Current Job</th>
			 <th>Expected Job</th>				
                       <th>District</th> 
		     <th>Domain</th> 
                            <th style="text-align: center;">Document</th>
                            <th style="text-align: center;">Action</th>
				  <th style="text-align: center;">Delete</th>
			
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                        <tr>
			 <td>            <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("candidate_code") %>'></asp:Label>
 </td>
                            <td><%# Eval("full_Name") %></td>
                            <td><%# Eval("age") %></td>
                            <td><%# Eval("Currentjob") %></td>
                            
                            <td><%# Eval("expected_job_roles") %></td>
 

                            <td><%# Eval("district") %></td> 

                            <td><%# Eval("domain") %></td> 
                            <td style="text-align: center;">
    <%# If(
        String.IsNullOrWhiteSpace(Convert.ToString(Eval("DocumentName"))),
        "-",
        "<button type='button' class='btn-icon' title='Download Document' onclick=""downloadDocument('" &
        HttpUtility.JavaScriptStringEncode(Convert.ToString(Eval("DocumentName"))) &
        "'); return false;""><i class='fas fa-download'></i></button>"
    ) %>
</td>



                            <td style="text-align: center;">
				
                                <button type="button" class="btn-icon" onclick='openModal(<%# Eval("Id") %>)' title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </td>

 <td style="text-align: center;"> <asp:Button ID="btnDelete" name="btnDelete" runat="server" class="btn btn-primary" Text="Delete" 
 OnClientClick="return Confirm1()" onclick="Lnk_but_del_Click" />

                          
                            </td>
                        </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptJobs.Items.Count = 0 %>' Text="<div style='padding: 2rem; text-align: center; color: var(--text-secondary);'>No registrations found.</div>"></asp:Label>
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
