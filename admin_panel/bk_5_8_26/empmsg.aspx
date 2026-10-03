<%@ Page Title="Employer Message" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="empmsg.aspx.vb" Inherits="admin_panel_JobAdd" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Post a New Job
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
     
    <style>
        .add-page-wrapper {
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
            border-bottom: 1px solid #ddd;
            padding-bottom: 15px;
            margin-bottom: 20px;
        }
        .header-action h3 { margin: 0; font-size: 1.5rem; color: #333; }
        .form-section { border-bottom: 2px solid #f0f0f0; padding-bottom: 10px; margin-bottom: 20px; margin-top: 30px; }
        .form-section h4 { color: #0056b3; margin: 0; font-size: 1.2rem; }
        .row { display: flex; flex-wrap: wrap; margin-right: -10px; margin-left: -10px; }
        .col-md-6 { flex: 0 0 50%; max-width: 50%; padding-right: 10px; padding-left: 10px; box-sizing: border-box; margin-bottom: 15px; }
        .col-md-12 { flex: 0 0 100%; max-width: 100%; padding-right: 10px; padding-left: 10px; box-sizing: border-box; margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; font-size: 0.9rem; color: #555; }
        .form-group .mandatory { color: red; }
        .form-control-custom { width: 100%; padding: 10px; font-size: 1rem; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; }
        .form-control-custom:focus { border-color: #0056b3; outline: none; }
        .action-btns { text-align: right; margin-top: 20px; border-top: 1px solid #eee; padding-top: 20px; }
        @media (max-width: 768px) { .col-md-6 { flex: 0 0 100%; max-width: 100%; } }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    
    <div class="add-page-wrapper">
        <div class="header-action">
            <h3>Employer Mail message</h3>
        </div>
        
        <div id="addJobForm">
               <div class="row">
                <div class="col-md-12 form-group">
                    <label>Message <span class="mandatory">*</span></label>
                    <input type="text" id="employerName" class="form-control-custom" placeholder="Enter Company Name" /> 
                    <p   id="err-employerName" style="color: red; font-size: 0.8rem; font-weight: bold;  margin-top: 5px;">
Nila Jobs – Employer Calling Script  <br><br>

Staff: <br><br>


Good morning/afternoon, Sir/Madam. Am I speaking with the HR department or the person responsible for recruitment? <br><br>

My name is ________ from Nila Jobs, a part of the Nila Matrimony Group, which has been serving Tamil Nadu for over 20 years through our 20 branch offices. <br><br>

We are currently offering FREE job posting for employers. There are no charges to post your vacancies. <br><br>

Key Selling Points: <br><br>

✅ Posting your job vacancies is completely FREE. <br><br>

✅ Your vacancies will be displayed on the Nila Jobs website and shared with registered job seekers. <br><br>
✅ Interested candidates will contact you directly, so you can speak with them and schedule interviews. <br><br>

✅ You can recruit according to your own company requirements. <br><br>

✅ We are backed by the trusted Nila Matrimony Group, with over two decades of experience serving people across Tamil Nadu. <br><br>

✅ There is no obligation—you can try our service at no cost. <br><br>

Closing: <br><br>

May I register your current job vacancies? It will only take a couple of minutes. Please tell me: <br><br>

Company name <br><br>

Job title(s) <br><br>

Number of vacancies <br><br>

Location <br><br>

Salary (optional) <br><br>

Contact person and mobile number <br><br>

Thank you, Sir/Madam. We look forward to helping you find suitable candidates through Nila Jobs. <br><br>
			</p>
                </div>
	</div>
         
            
            </div>
        </div>
 
</asp:Content>
