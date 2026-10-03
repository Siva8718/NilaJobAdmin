<%@ Page Title="Add New Employer" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" enableEventValidation="false"  CodeFile="EmployerAdd.aspx.vb" 
Inherits="admin_panel_EmployerAdd"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    Add New Employer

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

        
const taluksData = {
  "Ariyalur": [
    "Ariyalur",
    "Sendurai",
    "Udayarpalayam",
    "Andimadam"
  ],
  "Coimbatore": [
    "Coimbatore South",
    "Madukkarai",
    "Perur",
    "Sulur",
    "Coimbatore North",
    "Annur",
    "Mettupalayam",
    "Pollachi",
    "Anaimalai",
    "Kinathukadavu",
    "Valparai"
  ],
  "Chennai": [
    "Ambattur",
    "Aminjikarai",
    "Ayanavaram",
    "Egmore",
    "Kolathur",
    "Maduravoyal",
    "Mambalam",
    "Madhavaram",
    "Perambur",
    "Purasawalkam",
    "Tiruvottiyur",
    "Tondiarpet",
    "Alandur",
    "Guindy",
    "Mylapore",
    "Sholinganallur"
  ],
  "Chengalpattu": [
    "Chengalpattu",
    "Thiruporur",
    "Tirukalukundram",
    "Tambaram",
    "Pallavaram",
    "Vandalur",
    "Madurantakam",
    "Cheyyur"
  ],
  "Cuddalore": [
    "Bhuvanagiri",
    "Chidambaram",
    "Cuddalore",
    "Kattumannarkoil",
    "Kurinjipadi",
    "Panruti",
    "Srimushnam",
    "Thittakudi",
    "Veppur",
    "Virudhachalam"
  ],
  "Dharmapuri": [
    "Dharmapuri",
    "Nallampalli",
    "Palacode",
    "Karimangalam",
    "Pennagaram",
    "Harur",
    "Pappireddipatti",
    "Eriyur"
  ],
  "Dindigul": [
    "Dindigul East",
    "Dindigul West",
    "Athoor",
    "Gujiliamparai",
    "Kodaikanal",
    "Natham",
    "Nilakkottai",
    "Oddanchatram",
    "Palani",
    "Vedasandur"
  ],
  "Erode": [
    "Erode",
    "Perundurai",
    "Modakkurichi",
    "Kodumudi",
    "Gobichettipalayam",
    "Sathyamangalam",
    "Bhavani",
    "Anthiyur",
    "Thalavadi",
    "Nambiyur"
  ],
  "Kallakurichi": [
    "Kallakurichi",
    "Sankarapuram",
    "Chinnasalem",
    "Kalvarayan Hills",
    "Vanapuram",
    "Tirukoilur",
    "Ulundurpet"
  ],
  "Kanchipuram": [
    "Kancheepuram",
    "Uthiramerur",
    "Walajabad",
    "Sriperumbudur",
    "Kundrathur"
  ],
  "Kanyakumari": [
    "Agasteeswaram",
    "Thovalai",
    "Kalkulam",
    "Vilavancode",
    "Thiruvattar",
    "Killiyoor"
  ],
  "Karur": [
    "Karur",
    "Aravakurichi",
    "Manmangalam",
    "Pugalur",
    "Kulithalai",
    "Krishnarayapuram",
    "Kadavur"
  ],
  "Krishnagiri": [
    "Krishnagiri",
    "Bargur",
    "Pochampalli",
    "Uthangarai",
    "Hosur",
    "Anchetty",
    "Denkanikottai",
    "Shoolagiri",
    "Thally"
  ],
  "Madurai": [
    "Madurai North",
    "Madurai West",
    "Madurai East",
    "Madurai South",
    "Vadipatti",
    "Melur",
    "Usilampatti",
    "Peraiyur",
    "Thirumangalam",
    "Thirupparankundram",
    "Kallikudi"
  ],
  "Mayiladuthurai": [
    "Mayiladuthurai",
    "Kuthalam",
    "Sirkali",
    "Tharangambadi"
  ],
  "Nagapattinam": [
    "Nagapattinam",
    "Vedaranyam",
    "Thirukkuvalai",
    "Kilvelur"
  ],
  "Namakkal": [
    "Namakkal",
    "Rasipuram",
    "Tiruchengode",
    "Paramathi Velur",
    "Sendamangalam",
    "Kumarapalayam",
    "Kolli Hills",
    "Mohanur"
  ],
  "Nilgiris": [
    "Ooty",
    "Kundah",
    "Coonoor",
    "Kotagiri",
    "Gudalur",
    "Pandalur"
  ],
  "Perambalur": [
    "Perambalur",
    "Kunnam",
    "Veppanthattai",
    "Alathur"
  ],
  "Pudukkottai": [
    "Alangudi",
    "Aranthangi",
    "Avudaiyarkoil",
    "Gandarvakottai",
    "Illuppur",
    "Karambakkudi",
    "Kulathur",
    "Manamelkudi",
    "Ponnamaravathi",
    "Pudukkottai",
    "Thirumayam",
    "Viralimalai"
  ],
  "Ramanathapuram": [
    "Ramanathapuram",
    "Rameswaram",
    "Tiruvadanai",
    "Keelakarai",
    "Rajasingamangalam",
    "Paramakudi",
    "Mudukulathur",
    "Kamuthi",
    "Kadaladi"
  ],
  "Ranipet": [
    "Arcot",
    "Kalavai",
    "Walajapet",
    "Sholinghur",
    "Arakkonam",
    "Nemili"
  ],
  "Salem": [
    "Salem",
    "Salem West",
    "Salem South",
    "Yercaud",
    "Valapady",
    "Attur",
    "Pethanaickenpalayam",
    "Gangavalli",
    "Thalaivasal",
    "Sankari",
    "Edapadi",
    "Mettur",
    "Omalur",
    "Kadayampatti"
  ],
  "Sivaganga": [
    "Sivagangai",
    "Manamadurai",
    "Kalaiyarkovil",
    "Thiruppuvanam",
    "Ilayangudi",
    "Devakottai",
    "Karaikudi",
    "Tiruppathur",
    "Singampunari"
  ],
  "Tenkasi": [
    "Alangulam",
    "Kadayanallur",
    "Sankarankoil",
    "Shencottai",
    "Sivagiri",
    "Tenkasi",
    "Tiruvengadam",
    "Veerakeralampudur"
  ],
  "Thanjavur": [
    "Thanjavur",
    "Budalur",
    "Kumbakonam",
    "Orathanadu",
    "Papanasam",
    "Pattukkottai",
    "Peravurani",
    "Thiruvaiyaru",
    "Thiruvidaimarudur",
    "Thiruvonam"
  ],
  "Theni": [
    "Andipatti",
    "Bodinayakanur",
    "Periyakulam",
    "Theni",
    "Uthamapalayam"
  ],
  "Thoothukudi": [
    "Thoothukudi",
    "Srivaikuntam",
    "Tiruchendur",
    "Sathankulam",
    "Eral",
    "Kovilpatti",
    "Ettayapuram",
    "Vilathikulam",
    "Ottapidaram",
    "Kayatharu"
  ],
  "Trichy": [
    "Lalgudi",
    "Manachanallur",
    "Manapparai",
    "Marungapuri",
    "Musiri",
    "Srirangam",
    "Thiruverumbur",
    "Thottiyam",
    "Thuraiyur",
    "Trichy East",
    "Trichy West"
  ],
  "Tirunelveli": [
    "Ambasamudram",
    "Cheranmahadevi",
    "Manur",
    "Nanguneri",
    "Palayamkottai",
    "Radhapuram",
    "Tisaiyanvilai",
    "Tirunelveli"
  ],
  "Tirupattur": [
    "Tirupattur",
    "Natrampalli",
    "Vaniyambadi",
    "Ambur"
  ],
  "Tiruppur": [
    "Tiruppur North",
    "Tiruppur South",
    "Avinashi",
    "Uthukuli",
    "Palladam",
    "Dharapuram",
    "Kangeyam",
    "Udumalaipettai",
    "Madathukulam"
  ],
  "Tiruvallur": [
    "Tiruvallur",
    "Avadi",
    "Poonamallee",
    "Uthukottai",
    "Ponneri",
    "Gummidipoondi",
    "Tiruttani",
    "Pallipet",
    "R.K. Pet"
  ],
  "Tiruvannamalai": [
    "Tiruvannamalai",
    "Chengam",
    "Thandarampattu",
    "Kilpennathur",
    "Cheyyar",
    "Vandavasi",
    "Chetpet",
    "Vembakkam",
    "Arni",
    "Polur",
    "Kalasapakkam",
    "Jamunamarathur"
  ],
  "Tiruvarur": [
    "Tiruvarur",
    "Kudavasal",
    "Nannilam",
    "Valangaiman",
    "Mannargudi",
    "Thiruthuraipoondi",
    "Needamangalam",
    "Koothanallur",
    "Muthupettai"
  ],
  "Vellore": [
    "Vellore",
    "Katpadi",
    "Anaicut",
    "Gudiyatham",
    "Peranambattu",
    "K.V. Kuppam"
  ],
  "Viluppuram": [
    "Gingee",
    "Kandachipuram",
    "Marakkanam",
    "Melmalayanur",
    "Thiruvennainallur",
    "Tindivanam",
    "Vanur",
    "Vikravandi",
    "Viluppuram"
  ],
  "Virudhunagar": [
    "Aruppukottai",
    "Kariapatti",
    "Rajapalayam",
    "Sattur",
    "Sivakasi",
    "Srivilliputhur",
    "Tiruchuli",
    "Vembakottai",
    "Wathirairuppu"
  ]
};


function testmsg()
{

   populateStates();

            const indSelect = document.getElementById('empIndustry');
            if (indSelect && indSelect.options.length <= 1) {
                for (const ind in jobCategories) {
                    indSelect.add(new Option(ind, ind));
                }
            }
}
 
const indianStates = ["Andhra Pradesh","Arunachal Pradesh","Assam","Bihar","Chhattisgarh","Goa","Gujarat","Haryana","Himachal Pradesh","Jharkhand","Karnataka","Kerala","Madhya Pradesh","Maharashtra","Manipur","Meghalaya","Mizoram","Nagaland","Odisha","Punjab","Rajasthan","Sikkim","Tamil Nadu","Telangana","Tripura","Uttar Pradesh","Uttarakhand","West Bengal","Andaman and Nicobar Islands","Chandigarh","Dadra and Nagar Haveli and Daman and Diu","Lakshadweep","Delhi","Puducherry","Ladakh","Jammu and Kashmir"];


function populateStates() {

    updateDistricts();
}

function updateDistricts() {
    const stateSelect = document.getElementById('MainContent_empState');
    if (!stateSelect) return;
    const state = stateSelect.value;
    const distContainer = document.getElementById('districtContainer');
    const talukGroup = document.getElementById('talukGroup');
    
    if (state === 'Tamil Nadu') {
        distContainer.innerHTML = '<select id="empDistrict" class="form-control-custom" onchange="updateTaluks()"><option value="">Select District</option></select>';
        talukGroup.style.display = 'block';
        const distSelect = document.getElementById('empDistrict');
        Object.keys(taluksData).sort().forEach(d => distSelect.add(new Option(d, d)));
        updateTaluks();
    } else {
        distContainer.innerHTML = '<input type="text" id="empDistrict" class="form-control-custom" placeholder="Enter District" />';
        talukGroup.style.display = 'none';
    }
}

function updateTaluks() {
    const distSelect = document.getElementById('empDistrict');
    const dist = distSelect && distSelect.tagName === 'SELECT' ? distSelect.value : '';
    const talukContainer = document.getElementById('talukContainer');
    if (!talukContainer) return;
    
    if (dist && taluksData[dist]) {
        talukContainer.innerHTML = '<select id="empTaluk" class="form-control-custom"><option value="">Select Taluk</option></select>';
        const talukSelect = document.getElementById('empTaluk');
        taluksData[dist].sort().forEach(t => talukSelect.add(new Option(t, t)));
    } else {
        talukContainer.innerHTML = '<input type="text" id="empTaluk" class="form-control-custom" placeholder="Enter Taluk" />';
    }
} 
       
        function closeWindow() {
            window.close();
        }

        function validateEmployerForm() {
            let isValid = true;
            let firstError = null;
            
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
                if (inputEl) {
                    inputEl.style.borderColor = 'red';
                    if (!firstError) firstError = inputEl;
                }
                isValid = false;
            };

            const requiredFields = [
                { id: 'cmpName', msg: 'Company Name is required' },
                { id: 'cmpType', msg: 'Company Type is required' },
                { id: 'empIndustry', msg: 'Industry is required' },
                { id: 'MainContent_empState', msg: 'State is required' },
                { id: 'empDistrict', msg: 'District is required' },
                { id: 'empTaluk', msg: 'Taluk is required' },
                { id: 'cmpAddress', msg: 'Office Address is required' },
                { id: 'cpName', msg: 'Contact Person Name is required' },
                { id: 'cpDesignation', msg: 'Designation is required' },
                { id: 'cpEmail', msg: 'Email ID is required' },
                { id: 'cpMobile', msg: 'Mobile Number is required' },
                { id: 'cmpPassword', msg: 'Password is required' },
                { id: 'cmpConfirmPassword', msg: 'Confirm Password is required' }
            ];

            requiredFields.forEach(f => clearError(f.id));

            requiredFields.forEach(f => {
                const el = document.getElementById(f.id);
                if (el) {
                    // Skip Taluk validation if state is not Tamil Nadu (hidden)
                    if (f.id === 'empTaluk') {
                        const talukGroup = document.getElementById('talukGroup');
                        if (talukGroup && talukGroup.style.display === 'none') {
                            return; 
                        }
                    }
                    
                    const val = el.value.trim();
                    if (!val) {
                        showError(f.id, f.msg);
                    }
                }
            });
            
            const pass = document.getElementById('cmpPassword');
            const cpass = document.getElementById('cmpConfirmPassword');
            if(pass && cpass && pass.value && cpass.value && pass.value !== cpass.value) {
                showError('cmpConfirmPassword', 'Passwords do not match');
            }

            if (firstError) {
                firstError.focus();
                firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }

            return isValid;
        }
    </script>
    <style>
        /* Layout elements are preserved since this is no longer a popup window */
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
 
 
    <div class="add-page-wrapper">
        <div class="header-action">
            <h3>Add New Employer</h3>
        </div>
        
        <div id="addEmployerForm">
            <!-- Company Information -->
            <div class="form-section" style="margin-top: 0;">
                <h4>Company Information</h4>
            </div>
            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Company Name <span class="mandatory">*</span></label>
                    <input type="text" id="cmpName" class="form-control-custom" placeholder="Enter Company Name" runat="server" />
                    <p class="error-msg" id="err-cmpName" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Company Type <span class="mandatory">*</span></label>
                    <select id="cmpType" class="form-control-custom" runat="server">
                        <option value="">Select Company Type</option>
                        <option value="PrivateLimited">Private Limited</option>
                        <option value="PublicLimited">Public Limited</option>
                        <option value="Partnership">Partnership</option>
                        <option value="Proprietorship">Proprietorship</option>
                        <option value="NGO_NonProfit">NGO / Non-Profit</option>
                        <option value="Government">Government</option>
                        <option value="Other">Other</option>
                    </select>
                    <p class="error-msg" id="err-cmpType" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Industry <span class="mandatory">*</span></label>
                    <select id="empIndustry" class="form-control-custom" runat="server">
                        <option value="">Select Industry</option>
                    </select>
                    <p class="error-msg" id="err-empIndustry" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Website</label>
                    <input type="text" id="cmpWebsite" class="form-control-custom" placeholder="https://www.example.com" runat="server" />
                </div>
                <div class="col-md-6 form-group">
                    <label>State <span class="mandatory">*</span></label>
		<asp:DropDownList ID="empState" runat="server" class="form-control-custom" onchange="updateDistricts()" >
  		 
</asp:DropDownList>

                    <p class="error-msg" id="err-empState" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>District <span class="mandatory">*</span></label>
                    <div id="districtContainer">
<asp:DropDownList ID="empDistrict1" runat="server" class="form-control-custom"  onchange="updateTaluks()" >
  		 
</asp:DropDownList>
                        
                    </div>
                    <p class="error-msg" id="err-empDistrict" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group" id="talukGroup">
                    <label>Taluk <span class="mandatory">*</span></label>
                    <div id="talukContainer">
                        <select id="empTaluk" class="form-control-custom" runat="server">
                            <option value="">Select Taluk</option>
                        </select>
                    </div>
                    <p class="error-msg" id="err-empTaluk" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-12 form-group">
                    <label>Office Address <span class="mandatory">*</span></label>
                    <textarea id="cmpAddress" rows="3" class="form-control-custom" placeholder="Enter Office Address" runat="server"></textarea>
                    <p class="error-msg" id="err-cmpAddress" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
            </div>

            <!-- Contact Person Information -->
            <div class="form-section">
                <h4>Contact Person Information</h4>
            </div>
            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Contact Person Name <span class="mandatory">*</span></label>
                    <input type="text" id="cpName" class="form-control-custom" placeholder="Enter Full Name" runat="server" />
                    <p class="error-msg" id="err-cpName" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Designation <span class="mandatory">*</span></label>
                    <input type="text" id="cpDesignation" class="form-control-custom" placeholder="e.g. HR Manager" runat="server" />
                    <p class="error-msg" id="err-cpDesignation" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Email ID <span class="mandatory">*</span></label>
                    <input type="text" id="cpEmail" class="form-control-custom" placeholder="Enter Official Email" runat="server"/>
                    <p class="error-msg" id="err-cpEmail" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Mobile Number <span class="mandatory">*</span></label>
                    <input type="text" id="cpMobile" runat="server" class="form-control-custom" placeholder="9876543210" onkeypress="return event.charCode >= 48 && event.charCode <= 57" maxlength="10" />
                    <p class="error-msg" id="err-cpMobile" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
            </div>

            <!-- Account Security -->
            <div class="form-section">
                <h4>Account Security</h4>
            </div>
            <div class="row">
                <div class="col-md-6 form-group">
                    <label>Password <span class="mandatory">*</span></label>
                    <input type="password" id="cmpPassword" class="form-control-custom" placeholder="Enter Password" runat="server"/>
                    <p class="error-msg" id="err-cmpPassword" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
                <div class="col-md-6 form-group">
                    <label>Confirm Password <span class="mandatory">*</span></label>
                    <input type="password" id="cmpConfirmPassword" class="form-control-custom" placeholder="Confirm Password" runat="server" runat="server" />
                    <p class="error-msg" id="err-cmpConfirmPassword" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                </div>
            </div>

            <div class="action-btns" style="display: flex; justify-content: flex-end; gap: 10px; flex-wrap: wrap;">
               <asp:Button ID="btnSearch" runat="server" class="btn"   Text="Save" CssClass="btn" style="width: auto; margin-right: 0.5rem;" OnClick="btnSearch_Click" />
                <button type="button" class="btn" style="background-color: #6c757d; width: auto; margin: 0;" onclick="closeWindow()"  runat="Server">Cancel</button>
 
            </div>
        </div>
    </div>
 

</asp:Content>
