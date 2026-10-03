<%@ Page Title="Job Register" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="JobRegister.aspx.vb" Inherits="admin_panel_JobRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Job Registrations
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script>
        // Data populated from code-behind
        var jobData = <%= GetJobDataJson() %>;

        function openModal(id) {      
 
  newwindow=window.open("Jobdetails.aspx?id=" + id,"jprf",'height=2000,width=1500');
       if (window.focus) {newwindow.focus()}
       return false;
	window.Open() ;
        }

        function closeModal() {
            document.getElementById('jobModal').classList.remove('active');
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

    <div class="table-container">
        <asp:Repeater ID="rptJobs" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
			    <th>Reg. No</th>	
                            <th>Name</th>
                            <th>Gender</th>
                            <th>Mobile Number</th>
                            
                            <th>DOB</th>
<th>Entered On</th>
                            <th style="text-align: center;">Action</th>
			
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                        <tr>
			 <td><%# Eval("candidate_code") %></td>
                            <td><%# Eval("full_Name") %></td>
                            <td><%# Eval("Gender") %></td>
                            <td><%# Eval("Mobile") %></td>
                            
                            <td><%# Eval("DOB") %></td>
				<td><%# Eval("enteredon") %></td>
                            <td style="text-align: center;">
				
                                <button type="button" class="btn-icon" onclick='openModal(<%# Eval("Id") %>)' title="View Details">
                                    <i class="fas fa-eye"></i>
                                </button>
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

    <!-- Modal Popup -->
    <div id="jobModal" class="modal-overlay">
        <div class="modal-content">
            <div class="modal-header">
                <h3 class="modal-title">Registration Details</h3>
                <button type="button" class="close-btn" onclick="closeModal()"><i class="fas fa-times"></i></button>
            </div>
            <div class="modal-body">
                
                <!-- Personal Details -->
                <div class="detail-section">
                    <h4 class="detail-title">Personal Details</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Full Name</span>
                            <span class="detail-value" id="lblFullName"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Father Name</span>
                            <span class="detail-value" id="lblFatherName"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Gender</span>
                            <span class="detail-value" id="lblGender"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Date of Birth</span>
                            <span class="detail-value" id="lblDOB"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Age</span>
                            <span class="detail-value" id="lblAge"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Marital Status</span>
                            <span class="detail-value" id="lblMaritalStatus"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Religion</span>
                            <span class="detail-value" id="lblReligion"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Email Address</span>
                            <span class="detail-value" id="lblEmail"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Address</span>
                            <span class="detail-value" id="lblAddress"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Mobile Number</span>
                            <span class="detail-value" id="lblMobile"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Whatsapp Number</span>
                            <span class="detail-value" id="lblWhatsappNumber"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Current City</span>
                            <span class="detail-value" id="lblCurrentCity"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Current District</span>
                            <span class="detail-value" id="lblCurrentDistrict"></span>
                        </div>
                    </div>
                </div>

                <!-- Skills & Languages -->
                <div class="detail-section">
                    <h4 class="detail-title">Skills & Languages</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Languages Known (Speak)</span>
                            <span class="detail-value" id="lblLanguagesKnown"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Basic Computer Knowledge</span>
                            <span class="detail-value" id="lblComputerKnowledge"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Typing Skills</span>
                            <span class="detail-value" id="lblTypingSkills"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Technical Skills</span>
                            <span class="detail-value" id="lblTechnicalSkills"></span>
                        </div>
                    </div>
                </div>

                <!-- Education -->
                <div class="detail-section">
                    <h4 class="detail-title">Education</h4>
                    <div id="educationContainer">
                        <!-- Dynamically populated via JS -->
                    </div>
                </div>

                <!-- Experience -->
                <div class="detail-section">
                    <h4 class="detail-title">Experience</h4>
                    <div id="experienceContainer">
                        <!-- Dynamically populated via JS -->
                    </div>
                </div>

                <!-- Preference -->
                <div class="detail-section">
                    <h4 class="detail-title">Preferences & Expectations</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Current Job Status</span>
                            <span class="detail-value" id="lblCurrentJobStatus"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Preferred Job Type</span>
                            <span class="detail-value" id="lblPreferredJobType"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Job Category</span>
                            <span class="detail-value" id="lblJobCategory"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Expected Job Roles</span>
                            <span class="detail-value" id="lblExpectedJobRoles"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Last Drawn Salary (Monthly)</span>
                            <span class="detail-value" id="lblLastDrawnSalary"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Expected Salary (Monthly)</span>
                            <span class="detail-value" id="lblExpectedSalary"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Preferred Locations</span>
                            <span class="detail-value" id="lblPreferredLocations"></span>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
