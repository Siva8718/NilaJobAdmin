<%@ Page Title="Employer Register" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="EmployerRegister.aspx.vb" Inherits="admin_panel_EmployerRegister" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Employer Registrations
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script>
        function openModal(id) {      
           newwindow=window.open("EmployerDetails.aspx?id=" + id,"eprf",'height=2000,width=1500');
           if (window.focus) {newwindow.focus()}
           return false;
        }
        const jobCategories = {
          "Manufacturing & Engineering": [
            "Mechanical Engineer", "Electrical Engineer", "Civil Engineer", "Production Engineer",
            "Maintenance Technician", "CNC Operator", "Machine Operator", "Quality Inspector",
            "AutoCAD Designer", "Safety Officer", "Production Operator", "Lathe Machine Operator",
            "Assembly Line Worker", "Factory Worker", "Production Supervisor", "Quality Control Executive",
            "Warehouse Associate", "Store Keeper", "Packaging Executive", "Forklift Operator",
            "Inventory Executive", "Mechanical Technician", "Electrical Technician", "Welder",
            "Fitter", "Turner", "Tool & Die Maker", "Boiler Operator", "Shift Incharge",
            "Industrial Engineer", "Plant Supervisor", "Factory Manager", "Dispatch Executive",
            "Loading & Unloading Staff"
          ],
          "Automobile Industry": [
            "Service Advisor", "Automobile Technician", "Two-Wheeler Mechanic", "Car Mechanic",
            "Spare Parts Executive", "Vehicle Inspector"
          ],
          "Telecalling Industry": [
            "Sales-Based Telecalling (Outbound)", "Telecaller (Sales Executive)", "Telesales Executive",
            "Outbound Sales Associate", "Lead Generation Executive", "Telemarketing Executive",
            "Loan Sales Executive (Banking/Fintech)", "Insurance Sales Telecaller", "Credit Card Sales Executive",
            "Real Estate Telecaller", "Education Counsellor (Sales Calls)", "Customer Support (Inbound)",
            "Customer Care Executive", "Call Center Agent", "Inbound Support Executive",
            "Technical Support Associate (Voice)", "Customer Service Representative (CSR)",
            "Help Desk Executive", "Banking Customer Support Executive", "Verification & Process Jobs",
            "Data Verification Executive", "Collection Executive (Loan/EMI follow-up)",
            "KYC Verification Caller", "Appointment Setter", "Survey Executive", "Quality Assurance (Call Monitoring)"
          ],
          "Textile & Garment Industry": [
            "Textile Supervisor", "Textile Designer", "Garment Production Executive", "Tailor",
            "Sewing Machine Operator", "Cutting Master", "Pattern Maker", "Embroidery Operator",
            "Knitting Machine Operator", "Dyeing Operator", "Printing Operator", "Quality Checker",
            "Fabric Inspector", "Ironing Staff", "Packing Staff", "Garment Merchandiser",
            "Sampling Coordinator", "Textile Engineer", "Spinning Mill Operator", "Weaving Machine Operator",
            "Export Documentation Executive", "Fashion Designer", "Boutique Staff", "Garment Store Assistant",
            "Production Helper"
          ],
          "Telecom Engineering": [
            "RF Engineer", "Network Engineer", "Telecom Field Engineer", "NOC Engineer (Network Operations Center)",
            "Fiber Optic Engineer", "5G Engineer", "OSS/BSS Engineer", "Technical Support Engineer",
            "Telecom Project Manager"
          ],
          "Media & Creative": [
            "Graphic Designer", "Video Editor", "Photographer", "Content Writer", "Animator", "YouTube Editor"
          ],
          "Construction & Real Estate": [
            "Site Engineer", "Architect", "Interior Designer", "Mason", "Electrician", "Plumber",
            "Welder", "Carpenter", "Construction Supervisor"
          ],
          "Retail & Shopping": [
            "Store Manager", "Sales Associate", "Billing Executive", "Visual Merchandiser", "Retail Supervisor"
          ],
          "Healthcare & Medical": [
            "Staff Nurse", "Lab Technician", "Pharmacist", "Medical Coder", "Medical Representative",
            "Physiotherapist", "Hospital Administrator", "Ward Assistant", "Caretaker"
          ],
          "Education & Training": [
            "Teacher", "School Coordinator", "Tuition Teacher", "Spoken English Trainer", "Computer Instructor",
            "IELTS Trainer", "College Professor", "Lecturer", "Assistant Professor", "Associate Professor",
            "Teaching Faculty", "Polytechnic Lecturer", "School Principal", "CBSE School Principal",
            "Matriculation School Principal", "State Board School Principal", "Higher Secondary School Principal",
            "Primary School Principal", "Montessori School Principal", "International School Principal",
            "Arts & Science College Principal", "Engineering College Principal", "Polytechnic College Principal",
            "Nursing College Principal", "Pharmacy College Principal", "MBA College Principal", "Law College Principal"
          ],
          "Sales & Marketing": [
            "Sales Executive", "Marketing Executive", "Business Development Executive", "Field Sales Officer",
            "Area Sales Manager", "Territory Sales Officer", "Digital Marketing Specialist", "SEO Analyst",
            "Social Media Manager", "Brand Promoter", "E-commerce Executive"
          ],
          "BPO & Customer Support": [
            "Customer Support Executive", "Voice Process Executive", "Non-Voice Process Executive",
            "Chat Support Agent", "Telecaller", "International BPO Executive", "Technical Support Associate"
          ],
          "HR & Administration": [
            "HR Executive", "Recruiter", "Payroll Executive", "Office Administrator", "Front Office Executive",
            "Receptionist", "Operations Executive"
          ],
          "Hotel & Restaurant": [
            "Chef", "Cook", "Hotel Manager", "Steward", "Waiter", "Housekeeping Staff", "Barista", "Kitchen Helper"
          ],
          "Logistics & Warehouse": [
            "Delivery Executive", "Warehouse Associate", "Picker/Packer", "Logistics Coordinator", "Store Keeper",
            "Inventory Executive", "Forklift Operator", "Driver"
          ],
          "Agriculture & Rural Jobs": [
            "Farm Supervisor", "Dairy Farm Worker", "Poultry Farm Assistant", "Agricultural Officer"
          ],
          "Banking & Finance": [
            "Accountant", "Financial Analyst", "Bank Clerk", "Relationship Manager", "Loan Officer",
            "Insurance Advisor", "GST Executive", "Auditor", "Collection Executive", "Cashier"
          ],
          "IT & Software Jobs": [
            "Software Developer", "Full Stack Developer", "Frontend Developer", "Backend Developer",
            "Mobile App Developer", "UI/UX Designer", "Data Analyst", "Data Scientist", "AI/ML Engineer",
            "DevOps Engineer", "Cloud Engineer", "Cybersecurity Analyst", "QA/Test Engineer",
            "System Administrator", "Network Engineer", "Technical Support Executive"
          ],
          "Electronics Industry": [
            "Core Electronics Engineering", "Electronics Design Engineer", "Analog Design Engineer",
            "Digital Design Engineer", "Embedded Systems Engineer", "PCB Design Engineer", "VLSI Engineer",
            "FPGA Engineer", "ASIC Design Engineer", "Hardware Engineer", "Power Electronics Engineer",
            "Control Systems Engineer", "Signal Processing Engineer"
          ],
          "Tourism & Travel": [
            "Travel Agencies & Tour Operations", "Travel Consultant", "Travel Agent", "Tour Coordinator",
            "Holiday Planner", "Ticketing Executive", "Visa Documentation Executive", "International Tour Manager",
            "Domestic Tour Executive", "Travel Sales Executive", "Corporate Travel Consultant",
            "Airlines & Aviation Jobs", "Cabin Crew (Flight Attendant)", "Ground Staff Executive",
            "Airport Customer Service Agent", "Flight Dispatcher", "Airline Ticketing Staff",
            "Baggage Handling Agent", "Aviation Security Officer", "Load & Trim Officer", "Hotels & Hospitality",
            "Front Office Executive / Receptionist", "Hotel Manager", "Guest Relations Executive",
            "Housekeeping Supervisor", "Concierge", "Food & Beverage Manager", "Reservation Executive",
            "Banquet Coordinator", "Cruise & Luxury Travel", "Cruise Staff / Hospitality Crew",
            "Cruise Tour Coordinator", "Entertainment Staff (Cruise)", "Luxury Travel Consultant", "Expedition Guide"
          ]
        };

        function openAddModal() {      
           window.location.href = "EmployerAdd.aspx";
        }
    </script>
    <style>
        .custom-modal { display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; overflow: auto; background-color: rgba(0,0,0,0.5); }
        .custom-modal-content { background-color: #fff; margin: 5% auto; padding: 25px; border-radius: 8px; width: 90%; max-width: 800px; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }
        .custom-modal-header { display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid #ddd; padding-bottom: 15px; margin-bottom: 20px; }
        .custom-modal-header h3 { margin: 0; font-size: 1.5rem; color: #333; }
        .close-btn { font-size: 1.5rem; font-weight: bold; color: #aaa; cursor: pointer; border: none; background: transparent; }
        .close-btn:hover { color: #333; }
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
    <h2 class="page-title">Employer Registrations</h2>
    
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
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" style="width: 250px;" placeholder="Company, HR, Email..."></asp:TextBox>
        </div>
        <div style="display: flex; align-items: flex-end; padding-bottom: 2px;">
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" style="width: auto; margin-right: 0.5rem;" OnClick="btnSearch_Click" />
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn" style="width: auto; background-color: var(--text-secondary); margin-right: 0.5rem;" OnClick="btnClear_Click" />
            <button type="button" class="btn" style="width: auto; background-color: #0056b3;" onclick="openAddModal()">+ Add New Employer</button>
        </div>
    </div>

    <div class="table-container">
        <asp:Repeater ID="rptEmployers" runat="server">
            <HeaderTemplate>
                <table class="data-table">
                    <thead>
                        <tr>
				<th>Employer Code</th>
                            <th>Company Name</th>
                            <th>Company Type</th>
                            <th>Industry</th> 
                           
                            <th>Phone Number</th>
                            <th>Entered On</th>
                            <th style="text-align: center;">Action</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                        <tr>		
				<td><%# Eval("employer_code") %></td>
                            <td><%# Eval("Company") %></td>
                            <td><%# Eval("Type") %></td>
                            <td><%# Eval("Industry") %></td>  
                            <td><%# Eval("Mobile") %></td>
                            <td><%# Eval("EnteredOn") %></td>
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
                <asp:Label ID="lblEmpty" runat="server" Visible='<%# rptEmployers.Items.Count = 0 %>' Text="<div style='padding: 2rem; text-align: center; color: var(--text-secondary);'>No employer registrations found.</div>"></asp:Label>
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
