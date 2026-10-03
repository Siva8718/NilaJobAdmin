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

    <div class="detail-page-wrapper">
        <!-- Core Details -->
        <div class="detail-section">
            <h4 class="detail-title" id="lblJobTitle" style="font-size: 1.1rem; color: var(--primary);">Senior Software Engineer</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Employment Type</span>
                    <span class="detail-value" id="lblEmploymentType">Full Time</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Industry</span>
                    <span class="detail-value" id="lblIndustry">IT/Software</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Department / Role</span>
                    <span class="detail-value" id="lblDepartmentRole">Engineering / Developer</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Job Location</span>
                    <span class="detail-value" id="lblJobLocation">Chennai</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Experience Required</span>
                    <span class="detail-value" id="lblExperienceRequired">3 - 5 Years</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Salary Range</span>
                    <span class="detail-value" id="lblSalaryRange">&#x20B9; 8,00,000 - &#x20B9; 12,00,000</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Number of Vacancies</span>
                    <span class="detail-value" id="lblNumberOfVacancies">5</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Last Date to Apply</span>
                    <span class="detail-value" id="lblLastDateToApply">15-Aug-2026</span>
                </div>
            </div>
        </div>

        <!-- Job Description & Skills -->
        <div class="detail-section">
            <h4 class="detail-title">Description & Requirements</h4>
            
            <div style="margin-bottom: 1rem;">
                <span class="detail-label">Job Description</span>
                <p class="detail-value" id="lblJobDescription" style="margin-top: 0.25rem; white-space: pre-wrap;">We are looking for a Senior Software Engineer to develop scalable applications and mentor junior developers. Must have experience in full-stack development.</p>
            </div>

            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Qualification</span>
                    <span class="detail-value" id="lblQualification">B.E / B.Tech / MCA</span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Skills Required</span>
                    <span class="detail-value" id="lblSkillsRequired">C#, ASP.NET, React, SQL Server</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
