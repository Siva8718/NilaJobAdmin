<%@ Page Title="Employer Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="EmployerDetails.aspx.vb" Inherits="admin_panel_EmployerDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Employer Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script>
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

        function toggleJobModal(show) {
            document.getElementById('addJobModal').style.display = show ? 'block' : 'none';
            if (show) {
                const indSelect = document.getElementById('jobIndustry');
                if (indSelect.options.length <= 1) {
                    for (const ind in jobCategories) {
                        indSelect.add(new Option(ind, ind));
                    }
                }
            }
        }

        function populateRoles() {
            const ind = document.getElementById('jobIndustry').value;
            const roleSelect = document.getElementById('jobRole');
            roleSelect.innerHTML = '<option value="">Select Department / Role</option>';
            if (ind && jobCategories[ind]) {
                jobCategories[ind].forEach(role => {
                    roleSelect.add(new Option(role, role));
                });
            }
        }
    </script>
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

        /* Modal Styles */
        .custom-modal { display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; overflow: auto; background-color: rgba(0,0,0,0.5); }
        .custom-modal-content { background-color: #fff; margin: 5% auto; padding: 25px; border-radius: 8px; width: 90%; max-width: 900px; box-shadow: 0 5px 15px rgba(0,0,0,0.3); }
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
        .action-btns { display: flex; justify-content: flex-end; gap: 10px; flex-wrap: wrap; margin-top: 20px; border-top: 1px solid #eee; padding-top: 20px; }
        
        .table-job { width: 100%; border-collapse: collapse; margin-top: 15px; }
        .table-job th, .table-job td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        .table-job th { background-color: #f8f9fa; font-weight: bold; color: #333; }
        .table-job td { font-size: 0.95rem; }
        
        @media (max-width: 768px) { .col-md-6 { flex: 0 0 100%; max-width: 100%; } }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="header-action">
        <h2 class="page-title">Employer Details</h2>
    </div>
       <asp:Repeater ID="rptemp" runat="server">
             <ItemTemplate>
    <div class="detail-page-wrapper">
        <div style="display: flex; flex-wrap: wrap; gap: 2rem;">
            <!-- Company Information -->
            <div class="detail-section" style="flex: 1; min-width: 300px;">
            <h4 class="detail-title">Company Information</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">Company Name</span>
                    <span class="detail-value" id="lblCompanyName"><%# Eval("company_name") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Company Type</span>
                    <span class="detail-value" id="lblCompanyType"><%# Eval("company_type") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Industry</span>
                    <span class="detail-value" id="lblIndustry"><%# Eval("industry") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Company Size</span>
                    <span class="detail-value" id="lblCompanySize"><%# Eval("company_size") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Company Website</span>
                    <span class="detail-value" id="lblCompanyWebsite"><%# Eval("company_website") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">GST Number</span>
                    <span class="detail-value" id="lblGSTNumber"><%# Eval("gst_number") %></span>
                </div>
            
            </div>
            </div>

        <!-- Contact Person -->
        <div class="detail-section" style="flex: 1; min-width: 300px;">
            <h4 class="detail-title">Contact Person</h4>
            <div class="detail-grid">
                <div class="detail-item">
                    <span class="detail-label">HR Name</span>
                    <span class="detail-value" id="lblHRName"><%# Eval("contact_name") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Designation</span>
                    <span class="detail-value" id="lblDesignation"><%# Eval("designation") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Official Email ID</span>
                    <span class="detail-value" id="lblEmail"><%# Eval("contact_email") %></span>
                </div>
                <div class="detail-item">
                    <span class="detail-label">Mobile Number</span>
                    <span class="detail-value" id="lblPhoneNumber"><%# Eval("contact_mobile") %></span>
                </div>
            </div>
        </div>
        </div>

        <!-- Job Posts Section -->
        <div class="detail-section" style="margin-top: 40px; border-top: 2px solid #eee; padding-top: 20px;">
            <div style="display: flex; justify-content: space-between; align-items: center;">
                <h4 class="detail-title" style="margin: 0; color: #0056b3; font-size: 1.3rem;">Job Posts</h4>
                <button type="button" style="background-color: #0056b3; color: #fff; padding: 8px 15px; border-radius: 4px; border: none; cursor: pointer; font-weight: bold;" onclick="toggleJobModal(true)">+ Add New Job Post</button>
            </div>
            
            <table class="table-job">
                <thead>
                    <tr>
                        <th>Job Title</th>
                        <th>Location</th>
                        <th>Type</th>
                        <th>Vacancies</th>
                        <th>Status</th>
                        <th style="text-align: center;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td colspan="6" style="text-align: center; color: #888; padding: 20px;">No job posts found.</td>
                    </tr>
                    <!-- Backend team to bind job post rows here -->
                </tbody>
            </table>
        </div>
    </div>
 </ItemTemplate>
    </asp:Repeater>

    
    <!-- Add Job Post Modal -->
    <div id="addJobModal" class="custom-modal">
        <div class="custom-modal-content">
            <div class="custom-modal-header" style="margin-bottom: 0 !important; padding-bottom: 5px !important; border-bottom: 1px solid #ddd;">
                <h3>Post a New Job</h3>
                <button type="button" class="close-btn" onclick="toggleJobModal(false)">&times;</button>
            </div>
            
            <div class="modal-body">
                <asp:UpdatePanel ID="upnlJobPost" runat="server">
                    <ContentTemplate>
                        
                    <div class="form-section" style="margin-top: 0 !important; padding-top: 0 !important; border-bottom: none; margin-bottom: 5px;">
                        <h4 style="margin-top: 0; margin-bottom: 0;">Job Details</h4>
                    </div>
                    <div class="row">
                        <div class="col-md-12 form-group">
                            <label>Job Title <span class="mandatory">*</span></label>
                            <input type="text" id="jobTitle" class="form-control-custom" placeholder="e.g. Senior Software Engineer" />
                            <p class="error-msg" id="err-jobTitle" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-12 form-group">
                            <label>Job Description <span class="mandatory">*</span></label>
                            <textarea id="jobDescription" class="form-control-custom" rows="4" placeholder="Job responsibilities, expectations..."></textarea>
                            <p class="error-msg" id="err-jobDescription" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Employment Type <span class="mandatory">*</span></label>
                            <select id="jobType" class="form-control-custom">
                                <option value="">Select Type</option>
                                <option value="Full-time">Full-time</option>
                                <option value="Part-time">Part-time</option>
                                <option value="Contract">Contract</option>
                                <option value="Internship">Internship</option>
                                <option value="Freelance">Freelance</option>
                            </select>
                            <p class="error-msg" id="err-jobType" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Industry <span class="mandatory">*</span></label>
                            <select id="jobIndustry" class="form-control-custom" onchange="populateRoles()">
                                <option value="">Select Industry</option>
                            </select>
                            <p class="error-msg" id="err-jobIndustry" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Department / Role <span class="mandatory">*</span></label>
                            <select id="jobRole" class="form-control-custom">
                                <option value="">Select Department / Role</option>
                            </select>
                            <p class="error-msg" id="err-jobRole" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Job Location <span class="mandatory">*</span></label>
                            <input type="text" id="jobLocation" class="form-control-custom" placeholder="e.g. Chennai / Remote" />
                            <p class="error-msg" id="err-jobLocation" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>

                        <div class="col-md-6 form-group">
                            <label>District <span class="mandatory">*</span></label>
                            <select id="jobDistrict" class="form-control-custom" onchange="localPopulateTaluks()">
                                <option value="">Select District</option>
                            </select>
                            <p class="error-msg" id="err-jobDistrict" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Taluk</label>
                            <select id="jobTaluk" class="form-control-custom">
                                <option value="">Select Taluk</option>
                            </select>
                        </div>

                        <div class="col-md-6 form-group">
                            <label>Working Time</label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <input type="time" id="shiftStart" step="900" class="form-control-custom" />
                                <span>to</span>
                                <input type="time" id="shiftEnd" step="900" class="form-control-custom" />
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-section">
                        <h4>Requirements</h4>
                    </div>
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <label>Experience Required <span class="mandatory">*</span></label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <input type="number" id="expMin" class="form-control-custom" placeholder="Min (e.g. 1)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                                <span>to</span>
                                <input type="number" id="expMax" class="form-control-custom" placeholder="Max (e.g. 3)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                            </div>
                            <p class="error-msg" id="err-expMin" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                            <p class="error-msg" id="err-expMax" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Salary Package (Monthly) <span class="mandatory">*</span></label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <input type="number" id="salaryMin" class="form-control-custom" placeholder="Min (Rs.)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                                <span>to</span>
                                <input type="number" id="salaryMax" class="form-control-custom" placeholder="Max (Rs.)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                            </div>
                            <p class="error-msg" id="err-salaryMin" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                            <p class="error-msg" id="err-salaryMax" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-12 form-group">
                            <label>Benefits</label>
                            <input type="text" id="benefits" class="form-control-custom" placeholder="e.g. PF, ESI, Transport" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>No. of Vacancies <span class="mandatory">*</span></label>
                            <input type="number" id="vacancies" class="form-control-custom" placeholder="e.g. 5" min="1" />
                            <p class="error-msg" id="err-vacancies" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>

                        <div class="col-md-6 form-group">
                            <label>Age limit</label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <select id="ageMin" class="form-control-custom" onchange="if(document.getElementById('ageMax').value && parseInt(this.value) > parseInt(document.getElementById('ageMax').value)) document.getElementById('ageMax').value = this.value;">
                                    <option value="">From</option>
                                </select>
                                <span>to</span>
                                <select id="ageMax" class="form-control-custom" onchange="if(document.getElementById('ageMin').value && parseInt(this.value) < parseInt(document.getElementById('ageMin').value)) document.getElementById('ageMin').value = this.value;">
                                    <option value="">To</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Qualification <span class="mandatory">*</span></label>
                            <select id="qualification" class="form-control-custom">
                                <option value="">Select Qualification</option>
                                <option value="10th">10th</option>
                                <option value="12th">12th</option>
                                <option value="Diploma">Diploma</option>
                                <option value="UG Degree">UG Degree</option>
                                <option value="PG Degree">PG Degree</option>
                                <option value="Any Degree">Any Degree</option>
                                <option value="Others">Others</option>
                            </select>
                            <p class="error-msg" id="err-qualification" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Computer Knowledge</label>
                            <input type="text" id="computerQualification" class="form-control-custom" placeholder="e.g. MS Office, Tally" />
                        </div>
                        
                        <div class="col-md-12 form-group">
                            <label>Skills Required <span class="mandatory">*</span></label>
                            <textarea id="skillsRequired" rows="2" class="form-control-custom" placeholder="e.g. Good Communication"></textarea>
                            <p class="error-msg" id="err-skillsRequired" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Mobile</label>
                            <input type="text" id="mobile" class="form-control-custom" maxlength="10" placeholder="Contact Mobile" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>WhatsApp No</label>
                            <input type="text" id="whatsapp" class="form-control-custom" maxlength="10" placeholder="WhatsApp Number" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Contact Time</label>
                            <input type="text" id="contactTime" class="form-control-custom" placeholder="e.g. 10 AM to 5 PM" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Last Date to Apply <span class="mandatory">*</span></label>
                            <input type="date" id="lastDate" class="form-control-custom" />
                            <p class="error-msg" id="err-lastDate" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                    </div>
                    
                    <div class="action-btns" style="display: flex; flex-direction: row; gap: 10px; justify-content: flex-end; align-items: center; margin-top: 20px;">
                        <button type="button" onclick="toggleJobModal(false)" style="width: auto !important; flex: 0 0 auto !important; display: inline-block !important; padding: 8px 16px !important; border-radius: 4px; border: 1px solid #ccc; cursor: pointer; background-color: #f8f9fa; color: #333; min-width: 100px; font-weight: bold;">Cancel</button>
                        <asp:Button ID="btnSaveJob" runat="server" Text="Submit Job" OnClientClick="return validateJobForm();" style="width: auto !important; flex: 0 0 auto !important; display: inline-block !important; background-color: #0056b3 !important; color: white !important; padding: 8px 16px !important; border-radius: 4px; border: none; cursor: pointer; min-width: 120px; font-weight: bold;" />
                    </div>
                    
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </div>
    <script>
        const localTaluksData = {"Ariyalur":["Ariyalur","Sendurai","Udayarpalayam","Andimadam"],"Coimbatore":["Coimbatore South","Madukkarai","Perur","Sulur","Coimbatore North","Annur","Mettupalayam","Pollachi","Anaimalai","Kinathukadavu","Valparai"],"Chennai":["Ambattur","Aminjikarai","Ayanavaram","Egmore","Kolathur","Maduravoyal","Mambalam","Madhavaram","Perambur","Purasawalkam","Tiruvottiyur","Tondiarpet","Alandur","Guindy","Mylapore","Sholinganallur"],"Chengalpattu":["Chengalpattu","Thiruporur","Tirukalukundram","Tambaram","Pallavaram","Vandalur","Madurantakam","Cheyyur"],"Cuddalore":["Bhuvanagiri","Chidambaram","Cuddalore","Kattumannarkoil","Kurinjipadi","Panruti","Srimushnam","Thittakudi","Veppur","Virudhachalam"],"Dharmapuri":["Dharmapuri","Nallampalli","Palacode","Karimangalam","Pennagaram","Harur","Pappireddipatti","Eriyur"],"Dindigul":["Dindigul East","Dindigul West","Athoor","Gujiliamparai","Kodaikanal","Natham","Nilakkottai","Oddanchatram","Palani","Vedasandur"],"Erode":["Erode","Perundurai","Modakkurichi","Kodumudi","Gobichettipalayam","Sathyamangalam","Bhavani","Anthiyur","Thalavadi","Nambiyur"],"Kallakurichi":["Kallakurichi","Sankarapuram","Chinnasalem","Kalvarayan Hills","Vanapuram","Tirukoilur","Ulundurpet"],"Kanchipuram":["Kancheepuram","Uthiramerur","Walajabad","Sriperumbudur","Kundrathur"],"Kanyakumari":["Agasteeswaram","Thovalai","Kalkulam","Vilavancode","Thiruvattar","Killiyoor"],"Karur":["Karur","Aravakurichi","Manmangalam","Pugalur","Kulithalai","Krishnarayapuram","Kadavur"],"Krishnagiri":["Krishnagiri","Bargur","Pochampalli","Uthangarai","Hosur","Anchetty","Denkanikottai","Shoolagiri","Thally"],"Madurai":["Madurai North","Madurai West","Madurai East","Madurai South","Vadipatti","Melur","Usilampatti","Peraiyur","Thirumangalam","Thirupparankundram","Kallikudi"],"Mayiladuthurai":["Mayiladuthurai","Kuthalam","Sirkali","Tharangambadi"],"Nagapattinam":["Nagapattinam","Vedaranyam","Thirukkuvalai","Kilvelur"],"Namakkal":["Namakkal","Rasipuram","Tiruchengode","Paramathi Velur","Sendamangalam","Kumarapalayam","Kolli Hills","Mohanur"],"Nilgiris":["Ooty","Kundah","Coonoor","Kotagiri","Gudalur","Pandalur"],"Perambalur":["Perambalur","Kunnam","Veppanthattai","Alathur"],"Pudukkottai":["Alangudi","Aranthangi","Avudaiyarkoil","Gandarvakottai","Illuppur","Karambakkudi","Kulathur","Manamelkudi","Ponnamaravathi","Pudukkottai","Thirumayam","Viralimalai"],"Ramanathapuram":["Ramanathapuram","Rameswaram","Tiruvadanai","Keelakarai","Rajasingamangalam","Paramakudi","Mudukulathur","Kamuthi","Kadaladi"],"Ranipet":["Arcot","Kalavai","Walajapet","Sholinghur","Arakkonam","Nemili"],"Salem":["Salem","Salem West","Salem South","Yercaud","Valapady","Attur","Pethanaickenpalayam","Gangavalli","Thalaivasal","Sankari","Edapadi","Mettur","Omalur","Kadayampatti"],"Sivaganga":["Sivagangai","Manamadurai","Kalaiyarkovil","Thiruppuvanam","Ilayangudi","Devakottai","Karaikudi","Tiruppathur","Singampunari"],"Tenkasi":["Alangulam","Kadayanallur","Sankarankoil","Shencottai","Sivagiri","Tenkasi","Tiruvengadam","Veerakeralampudur"],"Thanjavur":["Thanjavur","Budalur","Kumbakonam","Orathanadu","Papanasam","Pattukkottai","Peravurani","Thiruvaiyaru","Thiruvidaimarudur","Thiruvonam"],"Theni":["Andipatti","Bodinayakanur","Periyakulam","Theni","Uthamapalayam"],"Thoothukudi":["Thoothukudi","Srivaikuntam","Tiruchendur","Sathankulam","Eral","Kovilpatti","Ettayapuram","Vilathikulam","Ottapidaram","Kayatharu"],"Tiruchirappalli":["Lalgudi","Manachanallur","Manapparai","Marungapuri","Musiri","Srirangam","Thiruverumbur","Thottiyam","Thuraiyur","Trichy East","Trichy West"],"Tirunelveli":["Ambasamudram","Cheranmahadevi","Manur","Nanguneri","Palayamkottai","Radhapuram","Tisaiyanvilai","Tirunelveli"],"Tirupattur":["Tirupattur","Natrampalli","Vaniyambadi","Ambur"],"Tiruppur":["Tiruppur North","Tiruppur South","Avinashi","Uthukuli","Palladam","Dharapuram","Kangeyam","Udumalaipettai","Madathukulam"],"Tiruvallur":["Tiruvallur","Avadi","Poonamallee","Uthukottai","Ponneri","Gummidipoondi","Tiruttani","Pallipet","R.K. Pet"],"Tiruvannamalai":["Tiruvannamalai","Chengam","Thandarampattu","Kilpennathur","Cheyyar","Vandavasi","Chetpet","Vembakkam","Arni","Polur","Kalasapakkam","Jamunamarathur"],"Tiruvarur":["Tiruvarur","Kudavasal","Nannilam","Valangaiman","Mannargudi","Thiruthuraipoondi","Needamangalam","Koothanallur","Muthupettai"],"Vellore":["Vellore","Katpadi","Anaicut","Gudiyatham","Peranambattu","K.V. Kuppam"],"Viluppuram":["Gingee","Kandachipuram","Marakkanam","Melmalayanur","Thiruvennainallur","Tindivanam","Vanur","Vikravandi","Viluppuram"],"Virudhunagar":["Aruppukottai","Kariapatti","Rajapalayam","Sattur","Sivakasi","Srivilliputhur","Tiruchuli","Vembakottai","Wathirairuppu"]};
        const localDistrictsList = [
          "Ariyalur", "Chengalpattu", "Chennai", "Coimbatore", "Cuddalore", "Dharmapuri", "Dindigul",
          "Erode", "Kallakurichi", "Kanchipuram", "Kanyakumari", "Karur", "Krishnagiri", "Madurai",
          "Mayiladuthurai", "Nagapattinam", "Namakkal", "Nilgiris", "Perambalur", "Pudukkottai",
          "Ramanathapuram", "Ranipet", "Salem", "Sivaganga", "Tenkasi", "Thanjavur", "Theni",
          "Thoothukudi", "Tiruchirappalli", "Tirunelveli", "Tirupattur", "Tiruppur", "Tiruvallur",
          "Tiruvannamalai", "Tiruvarur", "Vellore", "Viluppuram", "Virudhunagar"
        ];

        function localPopulateTaluks() {
            const d = document.getElementById('jobDistrict').value;
            const select = document.getElementById('jobTaluk');
            if (!select) return;
            select.innerHTML = '<option value="">Select Taluk</option>';
            if (d && localTaluksData[d]) {
                localTaluksData[d].forEach(t => select.add(new Option(t, t)));
            }
        }

        function toggleJobModal(show) {
            document.getElementById('addJobModal').style.display = show ? 'block' : 'none';
            if (show) {
                const indSelect = document.getElementById('jobIndustry');
                if (indSelect && indSelect.options.length <= 1 && typeof globalJobCategories !== 'undefined') {
                    for (const ind in globalJobCategories) {
                        indSelect.add(new Option(ind, ind));
                    }
                }
                
                const distSelect = document.getElementById('jobDistrict');
                if (distSelect && distSelect.options.length <= 1) {
                    localDistrictsList.forEach(d => distSelect.add(new Option(d, d)));
                }

                const ageMin = document.getElementById('ageMin');
                if (ageMin && ageMin.options.length <= 1) {
                    for(let i=18; i<=65; i++) ageMin.add(new Option(i, i));
                }
                const ageMax = document.getElementById('ageMax');
                if (ageMax && ageMax.options.length <= 1) {
                    for(let i=18; i<=65; i++) ageMax.add(new Option(i, i));
                }
            }
        }

        function validateJobForm() {
            let isValid = true;
            
            const clearError = (id) => {
                const errEl = document.getElementById('err-' + id);
                if (errEl) errEl.style.display = 'none';
                const inputEl = document.getElementById(id);
                if (inputEl) inputEl.style.borderColor = '#ccc';
            };
            
            const showError = (id, msg) => {
                const errEl = document.getElementById('err-' + id);
                if (errEl) {
                    errEl.innerText = msg;
                    errEl.style.display = 'block';
                }
                const inputEl = document.getElementById(id);
                if (inputEl) inputEl.style.borderColor = 'red';
                isValid = false;
            };

            const requiredFields = [
                { id: 'jobTitle', msg: 'Job title is required' },
                { id: 'jobDescription', msg: 'Job description is required' },
                { id: 'jobType', msg: 'Employment type is required' },
                { id: 'jobIndustry', msg: 'Industry is required' },
                { id: 'jobRole', msg: 'Department/Role is required' },
                { id: 'jobLocation', msg: 'Job location is required' },
                { id: 'jobDistrict', msg: 'District is required' },
                { id: 'expMin', msg: 'Minimum experience is required' },
                { id: 'expMax', msg: 'Maximum experience is required' },
                { id: 'salaryMin', msg: 'Minimum salary is required' },
                { id: 'salaryMax', msg: 'Maximum salary is required' },
                { id: 'vacancies', msg: 'Vacancies are required' },
                { id: 'qualification', msg: 'Qualification is required' },
                { id: 'skillsRequired', msg: 'Skills are required' },
                { id: 'lastDate', msg: 'Last date is required' }
            ];

            requiredFields.forEach(f => clearError(f.id));

            requiredFields.forEach(f => {
                const el = document.getElementById(f.id);
                if (el) {
                    const val = el.value.trim();
                    if (!val) {
                        showError(f.id, f.msg);
                    }
                }
            });
            
            return isValid;
        }
    </script>
</asp:Content>
