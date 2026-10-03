<%@ Page Title="Job Register" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="JobRegister.aspx.vb" Inherits="admin_panel_JobRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Job Registrations
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script>
        // Data populated from code-behind
        var jobData = <%= GetJobDataJson() %>;

        function openModal(id) {
            var data = jobData.find(j => j.Id === id);
            if (!data) return;

            // Populate Personal Details
            document.getElementById('lblFullName').innerText = data.Name;
            document.getElementById('lblEmail').innerText = data.Email;
            document.getElementById('lblMobile').innerText = data.Mobile;
            document.getElementById('lblGender').innerText = data.Gender;
            document.getElementById('lblAddress').innerText = data.Address;
            document.getElementById('lblDOB').innerText = data.DOB;

            // Populate Education
            document.getElementById('lblQualification').innerText = data.Qualification;
            document.getElementById('lblUniversity').innerText = data.University;
            document.getElementById('lblPassedYear').innerText = data.PassedYear;

            // Populate Experience
            document.getElementById('lblExperience').innerText = data.ExperienceText;
            document.getElementById('lblPrevCompany').innerText = data.PrevCompany;

            // Populate Preference
            document.getElementById('lblPreferredRole').innerText = data.PreferredRole;
            document.getElementById('lblExpectedSalary').innerText = data.ExpectedSalary;

            // Show Modal
            document.getElementById('jobModal').classList.add('active');
        }

        function closeModal() {
            document.getElementById('jobModal').classList.remove('active');
        }
    </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    
    <h2 class="page-title">Job Registrations</h2>

    <div class="table-container">
        <asp:Repeater ID="rptJobs" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Gender</th>
                            <th>Mobile Number</th>
                            <th>Email Id</th>
                            <th>Qualification</th>
                            <th style="text-align: center;">Action</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                        <tr>
                            <td><%# Eval("Name") %></td>
                            <td><%# Eval("Gender") %></td>
                            <td><%# Eval("Mobile") %></td>
                            <td><%# Eval("Email") %></td>
                            <td><%# Eval("Qualification") %></td>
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
                            <span class="detail-label">Email Address</span>
                            <span class="detail-value" id="lblEmail"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Mobile Number</span>
                            <span class="detail-value" id="lblMobile"></span>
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
                            <span class="detail-label">Address</span>
                            <span class="detail-value" id="lblAddress"></span>
                        </div>
                    </div>
                </div>

                <!-- Education -->
                <div class="detail-section">
                    <h4 class="detail-title">Education</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Highest Qualification</span>
                            <span class="detail-value" id="lblQualification"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">University / Institute</span>
                            <span class="detail-value" id="lblUniversity"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Year of Passing</span>
                            <span class="detail-value" id="lblPassedYear"></span>
                        </div>
                    </div>
                </div>

                <!-- Experience -->
                <div class="detail-section">
                    <h4 class="detail-title">Experience</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Total Experience</span>
                            <span class="detail-value" id="lblExperience"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Previous Company</span>
                            <span class="detail-value" id="lblPrevCompany"></span>
                        </div>
                    </div>
                </div>

                <!-- Preference -->
                <div class="detail-section">
                    <h4 class="detail-title">Preference</h4>
                    <div class="detail-grid">
                        <div class="detail-item">
                            <span class="detail-label">Preferred Role</span>
                            <span class="detail-value" id="lblPreferredRole"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Expected Salary</span>
                            <span class="detail-value" id="lblExpectedSalary"></span>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
