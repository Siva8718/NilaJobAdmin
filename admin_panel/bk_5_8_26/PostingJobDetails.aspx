<%@ Page Title="Job Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="PostingJobDetails.aspx.vb" Inherits="admin_panel_PostingJobDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Job Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <style>
        /* Hide layout elements on this page since it opens in a new window */
        .sidebar,
        .topbar,
        .logout-btn {
            display: none !important;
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
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="header-action">
        <h2 class="page-title">Job Details</h2>
    </div>
       <asp:Repeater ID="rptemp" runat="server">
             <ItemTemplate>
    <div class="detail-page-wrapper">
        <!-- Core Details -->
        <div class="detail-section">
            <h4 class="detail-title" id="lblJobTitle" style="font-size: 1.1rem; color: var(--primary);"><%# Eval("job_title") %></h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Employment Type</span>
                    <span class="detail-value" id="lblEmploymentType"><%# Eval("job_type") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Industry</span>
                    <span class="detail-value" id="lblIndustry"><%# Eval("industry") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Department / Role</span>
                    <span class="detail-value" id="lblDepartmentRole"><%# Eval("department") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Job Location</span>
                    <span class="detail-value" id="lblJobLocation"><%# Eval("job_location") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Experience Required</span>
                    <span class="detail-value" id="lblExperienceRequired"><%# Eval("experience_min") %> - <%# Eval("experience_max") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Salary Range</span>
                    <span class="detail-value" id="lblSalaryRange"><%# Eval("salary_min") %> - <%# Eval("salary_max") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Number of Vacancies</span>
                    <span class="detail-value" id="lblNumberOfVacancies"><%# Eval("vacancies") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Last Date to Apply</span>
                    <span class="detail-value" id="lblLastDateToApply"><%# Eval("last_date") %></span>
                </div>
            </div>
        </div>

        <!-- Job Description & Skills -->
        <div class="detail-section">
            <h4 class="detail-title">Description & Requirements</h4>
            
            <div style="margin-bottom: 1rem;">
                <span class="detail-label">Job Description</span>
                <p class="detail-value" id="lblJobDescription" style="margin-top: 0.25rem; white-space: pre-wrap;"><%# Eval("job_description") %></p>
            </div>

            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Qualification</span>
                    <span class="detail-value" id="lblQualification"><%# Eval("qualification") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Skills Required</span>
                    <span class="detail-value" id="lblSkillsRequired"><%# Eval("skills_required") %></span>
                </div>
            </div>
        </div>
    </div>
 </ItemTemplate>
    </asp:Repeater>
</asp:Content>
