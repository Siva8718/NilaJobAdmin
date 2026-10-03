<%@ Page Title="Post a New Job" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="JobAdd.aspx.vb" Inherits="admin_panel_JobAdd" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Post a New Job
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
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

        const taluksData = {
          "Ariyalur": ["Ariyalur", "Sendurai", "Udayarpalayam", "Andimadam"],
          "Coimbatore": ["Coimbatore South", "Madukkarai", "Perur", "Sulur", "Coimbatore North", "Annur", "Mettupalayam", "Pollachi", "Anaimalai", "Kinathukadavu", "Valparai"],
          "Chennai": ["Ambattur", "Aminjikarai", "Ayanavaram", "Egmore", "Kolathur", "Maduravoyal", "Mambalam", "Madhavaram", "Perambur", "Purasawalkam", "Tiruvottiyur", "Tondiarpet", "Alandur", "Guindy", "Mylapore", "Sholinganallur"],
          "Chengalpattu": ["Chengalpattu", "Thiruporur", "Tirukalukundram", "Tambaram", "Pallavaram", "Vandalur", "Madurantakam", "Cheyyur"],
          "Cuddalore": ["Bhuvanagiri", "Chidambaram", "Cuddalore", "Kattumannarkoil", "Kurinjipadi", "Panruti", "Srimushnam", "Thittakudi", "Veppur", "Virudhachalam"],
          "Dharmapuri": ["Dharmapuri", "Nallampalli", "Palacode", "Karimangalam", "Pennagaram", "Harur", "Pappireddipatti", "Eriyur"],
          "Dindigul": ["Dindigul East", "Dindigul West", "Athoor", "Gujiliamparai", "Kodaikanal", "Natham", "Nilakkottai", "Oddanchatram", "Palani", "Vedasandur"],
          "Erode": ["Erode", "Perundurai", "Modakkurichi", "Kodumudi", "Gobichettipalayam", "Sathyamangalam", "Bhavani", "Anthiyur", "Thalavadi", "Nambiyur"],
          "Kallakurichi": ["Kallakurichi", "Sankarapuram", "Chinnasalem", "Kalvarayan Hills", "Vanapuram", "Tirukoilur", "Ulundurpet"],
          "Kanchipuram": ["Kancheepuram", "Uthiramerur", "Walajabad", "Sriperumbudur", "Kundrathur"],
          "Kanyakumari": ["Agasteeswaram", "Thovalai", "Kalkulam", "Vilavancode", "Thiruvattar", "Killiyoor"],
          "Karur": ["Karur", "Aravakurichi", "Manmangalam", "Pugalur", "Kulithalai", "Krishnarayapuram", "Kadavur"],
          "Krishnagiri": ["Krishnagiri", "Bargur", "Pochampalli", "Uthangarai", "Hosur", "Anchetty", "Denkanikottai", "Shoolagiri", "Thally"],
          "Madurai": ["Madurai North", "Madurai West", "Madurai East", "Madurai South", "Vadipatti", "Melur", "Usilampatti", "Peraiyur", "Thirumangalam", "Thirupparankundram", "Kallikudi"],
          "Mayiladuthurai": ["Mayiladuthurai", "Kuthalam", "Sirkali", "Tharangambadi"],
          "Nagapattinam": ["Nagapattinam", "Vedaranyam", "Thirukkuvalai", "Kilvelur"],
          "Namakkal": ["Namakkal", "Rasipuram", "Tiruchengode", "Paramathi Velur", "Sendamangalam", "Kumarapalayam", "Kolli Hills", "Mohanur"],
          "Nilgiris": ["Ooty", "Kundah", "Coonoor", "Kotagiri", "Gudalur", "Pandalur"],
          "Perambalur": ["Perambalur", "Kunnam", "Veppanthattai", "Alathur"],
          "Pudukkottai": ["Alangudi", "Aranthangi", "Avudaiyarkoil", "Gandarvakottai", "Illuppur", "Karambakkudi", "Kulathur", "Manamelkudi", "Ponnamaravathi", "Pudukkottai", "Thirumayam", "Viralimalai"],
          "Ramanathapuram": ["Ramanathapuram", "Rameswaram", "Tiruvadanai", "Keelakarai", "Rajasingamangalam", "Paramakudi", "Mudukulathur", "Kamuthi", "Kadaladi"],
          "Ranipet": ["Arcot", "Kalavai", "Walajapet", "Sholinghur", "Arakkonam", "Nemili"],
          "Salem": ["Salem", "Salem West", "Salem South", "Yercaud", "Valapady", "Attur", "Pethanaickenpalayam", "Gangavalli", "Thalaivasal", "Sankari", "Edapadi", "Mettur", "Omalur", "Kadayampatti"],
          "Sivaganga": ["Sivagangai", "Manamadurai", "Kalaiyarkovil", "Thiruppuvanam", "Ilayangudi", "Devakottai", "Karaikudi", "Tiruppathur", "Singampunari"],
          "Tenkasi": ["Alangulam", "Kadayanallur", "Sankarankoil", "Shencottai", "Sivagiri", "Tenkasi", "Tiruvengadam", "Veerakeralampudur"],
          "Thanjavur": ["Thanjavur", "Budalur", "Kumbakonam", "Orathanadu", "Papanasam", "Pattukkottai", "Peravurani", "Thiruvaiyaru", "Thiruvidaimarudur", "Thiruvonam"],
          "Theni": ["Andipatti", "Bodinayakanur", "Periyakulam", "Theni", "Uthamapalayam"],
          "Thoothukudi": ["Thoothukudi", "Srivaikuntam", "Tiruchendur", "Sathankulam", "Eral", "Kovilpatti", "Ettayapuram", "Vilathikulam", "Ottapidaram", "Kayatharu"],
          "Tiruchirappalli": ["Lalgudi", "Manachanallur", "Manapparai", "Marungapuri", "Musiri", "Srirangam", "Thiruverumbur", "Thottiyam", "Thuraiyur", "Trichy East", "Trichy West"],
          "Tirunelveli": ["Ambasamudram", "Cheranmahadevi", "Manur", "Nanguneri", "Palayamkottai", "Radhapuram", "Tisaiyanvilai", "Tirunelveli"],
          "Tirupattur": ["Tirupattur", "Natrampalli", "Vaniyambadi", "Ambur"],
          "Tiruppur": ["Tiruppur North", "Tiruppur South", "Avinashi", "Uthukuli", "Palladam", "Dharapuram", "Kangeyam", "Udumalaipettai", "Madathukulam"],
          "Tiruvallur": ["Tiruvallur", "Avadi", "Poonamallee", "Uthukottai", "Ponneri", "Gummidipoondi", "Tiruttani", "Pallipet", "R.K. Pet"],
          "Tiruvannamalai": ["Tiruvannamalai", "Chengam", "Thandarampattu", "Kilpennathur", "Cheyyar", "Vandavasi", "Chetpet", "Vembakkam", "Arni", "Polur", "Kalasapakkam", "Jamunamarathur"],
          "Tiruvarur": ["Tiruvarur", "Kudavasal", "Nannilam", "Valangaiman", "Mannargudi", "Thiruthuraipoondi", "Needamangalam", "Koothanallur", "Muthupettai"],
          "Vellore": ["Vellore", "Katpadi", "Anaicut", "Gudiyatham", "Peranambattu", "K.V. Kuppam"],
          "Viluppuram": ["Gingee", "Kandachipuram", "Marakkanam", "Melmalayanur", "Thiruvennainallur", "Tindivanam", "Vanur", "Vikravandi", "Viluppuram"],
          "Virudhunagar": ["Aruppukottai", "Kariapatti", "Rajapalayam", "Sattur", "Sivakasi", "Srivilliputhur", "Tiruchuli", "Vembakottai", "Wathirairuppu"]
        };

        window.onload = function() {
            const indSelect = document.getElementById('jobIndustry');
            if (indSelect && indSelect.options.length <= 1) {
                for (const ind in jobCategories) {
                    indSelect.add(new Option(ind, ind));
                }
            }
            
            const distSelect = document.getElementById('jobDistrict');
            if (distSelect && distSelect.options.length <= 1) {
                Object.keys(taluksData).sort().forEach(d => {
                    distSelect.add(new Option(d, d));
                });
            }
            
            // Initialize Select2 for Qualification
            $('#qualification').select2({
                placeholder: "Select Qualification(s)",
                width: '100%'
            });
        };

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

        function populateJobTaluks() {
            const dist = document.getElementById('jobDistrict').value;
            const talukSelect = document.getElementById('jobTaluk');
            talukSelect.innerHTML = '<option value="">Select Taluk</option>';
            if (dist && taluksData[dist]) {
                taluksData[dist].sort().forEach(t => {
                    talukSelect.add(new Option(t, t));
                });
            }
        }

        function validateJobForm() {
            let isValid = true;
            let firstError = null;
            
            const showError = (id, msg) => {
                const errEl = document.getElementById('err-' + id);
                if (errEl) { errEl.innerText = msg; errEl.style.display = 'block'; }
                const inputEl = document.getElementById(id);
                if (inputEl) {
                    inputEl.style.borderColor = 'red';
                    if (!firstError) firstError = inputEl;
                }
                isValid = false;
            };
            const clearError = (id) => {
                const errEl = document.getElementById('err-' + id);
                if (errEl) errEl.style.display = 'none';
                const inputEl = document.getElementById(id);
                if (inputEl) inputEl.style.borderColor = '#ccc';
            };
            
            const requiredFields = [
                { id: 'employerName', msg: 'Company Name is required' },
                { id: 'emailId', msg: 'Email Id is required' },
                { id: 'jobTitle', msg: 'Job Title is required' },
                { id: 'jobDescription', msg: 'Job Description is required' },
                { id: 'jobType', msg: 'Employment type is required' },
                { id: 'jobIndustry', msg: 'Industry is required' },
                { id: 'jobRole', msg: 'Department / Role is required' },
                { id: 'jobLocation', msg: 'Job Location is required' },
                { id: 'jobDistrict', msg: 'District is required' },
                { id: 'expMin', msg: 'Min experience is required' },
                { id: 'expMax', msg: 'Max experience is required' },
                { id: 'salaryMin', msg: 'Min salary is required' },
                { id: 'salaryMax', msg: 'Max salary is required' },
                { id: 'vacancies', msg: 'No. of Vacancies is required' },
                { id: 'qualification', msg: 'Qualification is required' },
                { id: 'skillsRequired', msg: 'Skills Required is required' }
            ];
            
            requiredFields.forEach(f => clearError(f.id));
            requiredFields.forEach(f => {
                const el = document.getElementById(f.id);
                if (el) {
                    if (!el.value.trim()) { showError(f.id, f.msg); }
                }
            });
            
            const minAge = document.getElementById('ageMin') ? document.getElementById('ageMin').value : '';
            const maxAge = document.getElementById('ageMax') ? document.getElementById('ageMax').value : '';
            if(minAge && maxAge && parseInt(minAge) > parseInt(maxAge)) {
                showError('ageMin', 'Min age cannot be greater than max age');
                isValid = false;
            }

            if (firstError) {
                firstError.focus();
                firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }

            return isValid;
        }
    </script>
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
   <script type="text/javascript" src="/scripts/jquery-1.4.1.js"></script>
    <script type="text/javascript">
        $(function () {
            $.ajax({
                type: 'POST',
                url: 'default.aspx/sayhello',
                data: JSON.stringify({ name: 'John' }),
                contentType: 'application/json; charset=utf-8',
                dataType: 'json',
                success: function (msg) {
                    // Notice that msg.d is used to retrieve the result object
                    alert(msg.d);
                }
            });
        });
    </script>
    <div class="add-page-wrapper">
        <div class="header-action">
            <h3>Post a New Job</h3>
        </div>
        
        <div id="addJobForm">
            <div class="form-section" style="margin-top: 0;">
                <h4>Job Details</h4>
            </div>
            <div class="row">
                <div class="col-md-12 form-group">
                    <label>Company Name <span class="mandatory">*</span></label>
                    <input type="text" id="employerName" class="form-control-custom" placeholder="Enter Company Name" />
                    <p class="error-msg" id="err-employerName" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                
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
                    <select id="jobDistrict" class="form-control-custom" onchange="populateJobTaluks()">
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

                <div class="col-md-12 form-group" style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                    <label style="margin: 0; min-width: 100px;">Shift Timings</label>
                    <input type="time" id="shiftStart" step="900" class="form-control-custom" style="width: auto;" />
                    <span>to</span>
                    <input type="time" id="shiftEnd" step="900" class="form-control-custom" style="width: auto;" />
                </div>
            </div>
            
            <div class="form-section">
                <h4>Requirements</h4>
            </div>
            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Experience Required <span class="mandatory">*</span></label>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <input type="number" id="expMin" class="form-control-custom" placeholder="Min (e.g. 1)" min="0" />
                        <span>to</span>
                        <input type="number" id="expMax" class="form-control-custom" placeholder="Max (e.g. 3)" min="0" />
                    </div>
                    <p class="error-msg" id="err-expMin" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                    <p class="error-msg" id="err-expMax" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                
                <div class="col-md-6 form-group">
                    <label>Salary Package (Monthly) <span class="mandatory">*</span></label>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <input type="text" id="salaryMin" class="form-control-custom" placeholder="Min" />
                        <span>to</span>
                        <input type="text" id="salaryMax" class="form-control-custom" placeholder="Max" />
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
                    <input type="text" id="ageLimit" class="form-control-custom" placeholder="e.g. 20-30 Years" />
                </div>
                
                <div class="col-md-6 form-group">
                    <label>Qualification <span class="mandatory">*</span></label>
                    <select id="qualification" name="qualification" class="form-control-custom" multiple="multiple">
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
                    <label>Email Id <span class="mandatory">*</span></label>
                    <input type="email" id="emailId" class="form-control-custom" placeholder="Enter Email Id" />
                    <p class="error-msg" id="err-emailId" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                
                <div class="col-md-12 form-group">
                    <label>Office Address</label>
                    <textarea id="officeAddress" rows="3" class="form-control-custom" placeholder="Enter Office Address"></textarea>
                </div>
            </div>
            
            <div class="action-btns" style="display: flex; flex-direction: row; gap: 10px; justify-content: flex-end; align-items: center; margin-top: 20px;">
                <a href="PostingJob.aspx" class="btn btn-secondary" style="width: auto !important; flex: 0 0 auto !important; display: inline-block !important; padding: 10px 20px; border-radius: 4px; border: 1px solid #ccc; background: #f8f9fa; color: #333; text-decoration: none;">Cancel</a>
                <asp:Button ID="btnSaveJob" runat="server" Text="Save Job Post" OnClientClick="return validateJobForm();" CssClass="btn btn-primary" style="width: auto !important; flex: 0 0 auto !important; display: inline-block !important; background-color: #0056b3 !important; color: white !important; padding: 10px 20px !important; border-radius: 4px; border: none; cursor: pointer;" />
            </div>
        </div>
    </div>
</asp:Content>
