<%@ Page Title="Job Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="JobDetails.aspx.vb" Inherits="admin_panel_JobDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Job Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <style>
        .back-btn {
            background-color: var(--surface);
            border: 1px solid var(--border);
            color: var(--text);
            padding: 0.5rem 1rem;
            border-radius: var(--radius);
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 1.5rem;
            font-weight: 500;
            transition: all 0.2s ease;
        }
        .back-btn:hover {
            background-color: var(--border);
        }
        .detail-page-wrapper {
            background: var(--surface);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-bottom: 2rem;
        }
        .header-action {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .custom-datagrid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        .custom-datagrid th,
        .custom-datagrid tr:first-child td {
            background-color: #f1f5f9 !important;
            color: #334155 !important;
            padding: 12px;
            text-align: left;
            font-weight: 600;
            border: 1px solid #cbd5e1;
            white-space: nowrap;
        }
        .custom-datagrid td {
            padding: 12px;
            border: 1px solid #cbd5e1;
            color: #475569;
        }
        .custom-datagrid tr:not(:first-child):hover td {
            background-color: #f8fafc;
        }
        .table-container {
            width: 100%;
            overflow-x: auto;
        }
        /* Hide layout elements on this page since it opens in a new window */
        .sidebar,
        .topbar,
        .logout-btn {
            display: none !important;
        }





.password-container {
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.password-text {
    color: #333;
    font-weight: 500;
}

.password-eye-btn {
    border: none;
    background: transparent;
    cursor: pointer;
    padding: 0;
    color: #555;
    margin-left: 10px;
}

.password-eye-btn:hover {
    color: #007bff;
}


    </style>
    <script>
        function togglePassword(button) {

            var container = button.parentElement;
            var passwordText = container.querySelector(".password-text");
            var icon = button.querySelector("i");

            var password = passwordText.getAttribute("data-password");

            if (passwordText.innerText.trim() === "••••••••••") {

                // Show actual password
                passwordText.innerText = password;

                icon.classList.remove("fa-eye");
                icon.classList.add("fa-eye-slash");

                button.title = "Hide Password";

            } else {

                // Hide password
                passwordText.innerText = "••••••••••";

                icon.classList.remove("fa-eye-slash");
                icon.classList.add("fa-eye");

                button.title = "Show Password";
            }
        }


    </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="header-action">
        <h2 class="page-title">Registration Details</h2>
    </div>

        <asp:Repeater ID="rptJobs" runat="server">
             <ItemTemplate>
    <div class="detail-page-wrapper">
        <!-- Personal Details -->
        <div class="detail-section">
            <div style="display:flex;">
            <h4 style="width: 80%;margin-top: 24px;" class="detail-title">Personal Details</h4>
             <!-- Password -->
                <div style=" margin-bottom: 12px; width: 20%;border-bottom: 1px solid var(--border);" class="detail-item">
                    <span class="detail-label">Password</span>

                    <span class="detail-value password-container">

                        <span class="password-text"
                  id="passwordText_<%# Container.ItemIndex %>"
                  data-password="<%# Eval("Password") %>">
                ••••••••••
            </span>

            <button type="button"
                    class="password-eye-btn"
                    onclick="togglePassword(this)"
                    title="Show Password">
                <i class="fas fa-eye"></i>
            </button>

                    </span>
                </div>
                </div>
            <div class="detail-grid">
 	 
                <div class="detail-item">
                    <span class="detail-label">Full Name</span>
                    <span class="detail-value" id="lblFullName"><%# Eval("full_Name") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Father Name</span>
                    <span class="detail-value" id="lblFatherName"><%# Eval("Father_name") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Gender</span>
                    <span class="detail-value" id="lblGender"><%# Eval("Gender") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Date of Birth</span>
                    <span class="detail-value" id="lblDOB"><%# Eval("DOB") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Age</span>
                    <span class="detail-value" id="lblAge"><%# Eval("age") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Marital Status</span>
                    <span class="detail-value" id="lblMaritalStatus"><%# Eval("marital_status") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Religion</span>
                    <span class="detail-value" id="lblReligion"><%# Eval("religion") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Email Address</span>
                    <span class="detail-value" id="lblEmail"><%# Eval("email") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Address</span>
                    <span class="detail-value" id="lblAddress"><%# Eval("address") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Mobile Number</span>
                    <span class="detail-value" id="lblMobile"><%# Eval("mobile") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Whatsapp Number</span>
                    <span class="detail-value" id="lblWhatsappNumber"><%# Eval("whatsapp") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Current City</span>
                    <span class="detail-value" id="lblCurrentCity"><%# Eval("current_city") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Current District</span>
                    <span class="detail-value" id="lblCurrentDistrict"><%# Eval("district") %></span>
                </div>
            </div>
        </div>

        <!-- Skills & Languages -->
        <div class="detail-section">
            <h4 class="detail-title">Skills & Languages</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Languages Known (Speak)</span>
                    <span class="detail-value" id="lblLanguagesKnown"><%# Eval("lang") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Basic Computer Knowledge</span>
                    <span class="detail-value" id="lblComputerKnowledge"><%# Eval("comp") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Typing Skills</span>
                    <span class="detail-value" id="lblTypingSkills"><%# Eval("Typing") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Technical Skills</span>
                    <span class="detail-value" id="lblTechnicalSkills"><%# Eval("technical_skills") %></span>
                </div>
            </div>
        </div>
</ItemTemplate>
    </asp:Repeater>

        <!-- Education -->
        <div class="detail-section">
            <h4 class="detail-title">Education</h4>
            <div id="educationContainer">
                <div style="margin-bottom: 1rem; padding-bottom: 1rem; border-bottom: 1px dashed var(--border);">
                  
                    <div class="table-container">
		<asp:DataGrid id="dgedu" CssClass="custom-datagrid" BorderWidth="0" CellPadding="0"
      		     AutoGenerateColumns="true"    name="dgedu"   runat="server">
	      </asp:DataGrid>
                    </div>
                </div>
            </div>
        </div>
  
        <!-- Experience -->
        <div class="detail-section">
            <h4 class="detail-title">Experience</h4>
            <div id="experienceContainer">
             
                <div style="margin-top: 1rem; padding-top: 1rem; border-top: 1px dashed var(--border);"> 
                    <div class="table-container">
                       <asp:DataGrid id="dgexp" CssClass="custom-datagrid" BorderWidth="0" CellPadding="0"
      		     AutoGenerateColumns="true"    name="dgexp"   runat="server">
	      </asp:DataGrid>
                    </div>
                </div>
            </div>
        </div>
 <asp:Repeater ID="rptpre" runat="server">
             <ItemTemplate>
        <!-- Preference -->
        <div class="detail-section">
            <h4 class="detail-title">Preferences & Expectations</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Current Job Status</span>
                    <span class="detail-value" id="lblCurrentJobStatus"><%# Eval("current_job_status") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Preferred Job Type</span>
                    <span class="detail-value" id="lblPreferredJobType"><%# Eval("preferred_job_type") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Job Category</span>
                    <span class="detail-value" id="lblJobCategory"><%# Eval("job_category")%></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Expected Job Roles</span>
                    <span class="detail-value" id="lblExpectedJobRoles"><%# Eval("expected_job_roles") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Last Drawn Salary (Monthly)</span>
                    <span class="detail-value" id="lblLastDrawnSalary"><%# Eval("last_drawn_salary") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Expected Salary (Monthly)</span>
                    <span class="detail-value" id="lblExpectedSalary"><%# Eval("expected_salary") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Preferred Locations</span>
                    <span class="detail-value" id="lblPreferredLocations"><%# Eval("preferred_locations") %></span>
                </div>
            </div>
        </div>
    </div>
 </ItemTemplate>
    </asp:Repeater>
</asp:Content>
