<%@ Page Title="View Job Details" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" AutoEventWireup="false" CodeFile="JobEdit.aspx.vb" Inherits="admin_panel_JobEdit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
    View Job Details
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        .card { border: 1px solid #ddd; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 2px 4px rgba(0,0,0,0.05); background-color: #fff; height: 100%; }
        .card-header { background-color: #f8f9fa; padding: 15px 20px; border-bottom: 1px solid #ddd; font-weight: bold; font-size: 1.1em; border-radius: 8px 8px 0 0; display: flex; justify-content: space-between; align-items: center; }
        .card-body { padding: 20px; }
        .detail-row { display: flex; margin-bottom: 15px; border-bottom: 1px solid #f0f0f0; padding-bottom: 8px; align-items: flex-start; }
        .detail-label { font-weight: 600; width: 40%; color: #555; padding-right: 15px; }
        .detail-value { width: 60%; color: #333; word-wrap: break-word; }
        .page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .btn-edit-sm { padding: 4px 10px; font-size: 0.85rem; background-color: #0d6efd; color: white; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; }
        .btn-edit-sm:hover { background-color: #0b5ed7; color: white; }
        
        /* Custom Modal Styles (in case Bootstrap JS is missing) */
        .custom-modal { display: none; position: fixed; z-index: 9999; left: 0; top: 0; width: 100%; height: 100%; overflow: auto; background-color: rgba(0,0,0,0.4); backdrop-filter: blur(2px); }
        .custom-modal-content { background-color: #fff; margin: 4% auto; border: none; width: 50%; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.2); max-width: 600px; overflow: hidden; animation: modalFadeIn 0.3s ease-out; display: flex; flex-direction: column; }
        .modal-header-custom { background-color: #f8f9fa; padding: 15px 25px; border-bottom: 1px solid #eaeaea; display: flex; justify-content: space-between; align-items: center; }
        .modal-header-custom h3 { margin: 0; font-size: 1.25rem; font-weight: 600; color: #333; }
        .modal-body-custom { padding: 25px; max-height: 70vh; overflow-y: auto; }
        .modal-footer-custom { padding: 15px 25px; border-top: 1px solid #eaeaea; background-color: #f8f9fa; display: flex; justify-content: flex-end; gap: 10px; }
        .close-btn { color: #aaa; font-size: 24px; font-weight: bold; cursor: pointer; line-height: 1; }
        .close-btn:hover, .close-btn:focus { color: #333; text-decoration: none; cursor: pointer; }
        .modal-form-group { margin-bottom: 18px; }
        .modal-form-group label { display: block; font-weight: 600; margin-bottom: 6px; color: #444; font-size: 0.95rem; }
        .modal-form-group input, .modal-form-group select, .modal-form-group textarea { width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px; box-sizing: border-box; font-size: 0.95rem; transition: border-color 0.15s ease-in-out; }
        .modal-form-group input:focus, .modal-form-group textarea:focus { border-color: #86b7fe; outline: 0; box-shadow: 0 0 0 0.25rem rgba(13,110,253,.25); }
        .btn-modal { padding: 8px 20px; font-size: 0.95rem; font-weight: 500; border-radius: 6px; cursor: pointer; border: none; width: auto !important; margin: 0 !important; }
        .btn-modal-secondary { background-color: #6c757d; color: white; }
        .btn-modal-secondary:hover { background-color: #5c636a; }
        .btn-modal-primary { background-color: #0d6efd; color: white; }
        .btn-modal-primary:hover { background-color: #0b5ed7; }
        @keyframes modalFadeIn { from { opacity: 0; transform: translateY(-20px); } to { opacity: 1; transform: translateY(0); } }


         /* Map Employer Button */

        .map-employer-btn {
            border: none;
            background: transparent;
            cursor: pointer;
            font-family: inherit;
            font-size: inherit;
            color: inherit;
            padding: 0 15px;
        }

        .map-employer-btn:hover {
            color: var(--primary);
        }


        /* Map Employer Popup */

        .map-employer-overlay {
            display: none;
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.45);
            z-index: 10000;

            align-items: center;
            justify-content: center;
        }

        .map-employer-overlay.active {
            display: flex;
        }

        .map-employer-popup {
            width: 420px;
            max-width: 90%;
            background: #ffffff;
            border-radius: 10px;

            box-shadow: 0 15px 40px rgba(0,0,0,0.25);

            animation: mapEmployerPopupOpen 0.2s ease;
        }

        @keyframes mapEmployerPopupOpen {
            from {
                opacity: 0;
                transform: scale(0.95);
            }

            to {
                opacity: 1;
                transform: scale(1);
            }
        }


        /* Header */

        .map-employer-popup-header {
            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 15px 18px;
            border-bottom: 1px solid #eee;
        }

        .map-employer-popup-header h3 {
            margin: 0;
            font-size: 18px;
            color: #333;
        }

        .map-employer-popup-close {
            border: none;
            background: transparent;
            font-size: 25px;
            cursor: pointer;
            color: #777;
        }

        .map-employer-popup-close:hover {
            color: #000;
        }


        /* Body */

        .map-employer-popup-body {
            padding: 15px 18px;
        }


        /* Search */

        .map-employer-search-box {
            position: relative;
            margin-bottom: 12px;
        }

        .map-employer-search-box i {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
        }

        .map-employer-search-box input {
            width: 100%;
            box-sizing: border-box;

            padding: 10px 12px 10px 35px;

            border: 1px solid #ccc;
            border-radius: 6px;

            font-size: 14px;
            outline: none;
        }

        .map-employer-search-box input:focus {
            border-color: #0056b3;
        }


        /* Checkbox List */

        .map-employer-list {
            max-height: 250px;
            overflow-y: auto;

            border: 1px solid #eee;
            border-radius: 6px;
            padding: 5px;
        }

        .map-employer-item {
            display: flex;
            align-items: center;

            padding: 9px 10px;
            cursor: pointer;

            border-radius: 5px;
        }

        .map-employer-item:hover {
            background: #f5f7fa;
        }

        .map-employer-item input {
            width: 16px;
            height: 16px;
            margin-right: 10px;
            cursor: pointer;
        }

        .map-employer-item span {
            font-size: 14px;
            color: #333;
        }


        /* Footer */

        .map-employer-popup-footer {
            display: flex;
            justify-content: flex-end;
            gap: 10px;

            padding: 12px 18px;

            border-top: 1px solid #eee;
        }

        .map-employer-cancel-btn,
        .map-employer-ok-btn {
            padding: 8px 18px;

            border-radius: 5px;
            cursor: pointer;

            font-weight: 600;
        }

        .map-employer-cancel-btn {
            background: #f5f5f5;
            border: 1px solid #ccc;
            color: #333;
        }

        .map-employer-ok-btn {
            background: #0056b3;
            border: 1px solid #0056b3;
            color: white;
        }

        .map-employer-ok-btn:hover {
            background: #004494;
        }

        .btn-mapped-disabled {
        background-color: #b5b5b5 !important;
        border-color: #999999 !important;
        color: #ffffff !important;
        cursor: not-allowed !important;
        opacity: 0.7;
    }







        /*Switch*/

        .switch {
        position: relative;
        display: inline-block;
        width: 50px;
        height: 24px;
    }

    .switch input {
        opacity: 0;
        width: 0;
        height: 0;
    }

    .slider {
        position: absolute;
        cursor: pointer;
        inset: 0;
        background-color: #dc3545;
        transition: .3s;
    }

    .slider:before {
        position: absolute;
        content: "";
        height: 18px;
        width: 18px;
        left: 3px;
        bottom: 3px;
        background-color: white;
        transition: .3s;
    }

    input:checked + .slider {
        background-color: #28a745;
    }

    input:checked + .slider:before {
        transform: translateX(24px);
    }

    .slider.round {
        border-radius: 26px;
    }

    .slider.round:before {
        border-radius: 50%;
    }
    </style>
    
    <script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
    <script>
        const jobCategories = {
          "Manufacturing & Engineering": ["Mechanical Engineer", "Electrical Engineer", "Civil Engineer", "Production Engineer", "Maintenance Technician", "CNC Operator", "Machine Operator", "Quality Inspector", "AutoCAD Designer", "Safety Officer", "Production Operator", "Lathe Machine Operator", "Assembly Line Worker", "Factory Worker", "Production Supervisor", "Quality Control Executive", "Warehouse Associate", "Store Keeper", "Packaging Executive", "Forklift Operator", "Inventory Executive", "Mechanical Technician", "Electrical Technician", "Welder", "Fitter", "Turner", "Tool & Die Maker", "Boiler Operator", "Shift Incharge", "Industrial Engineer", "Plant Supervisor", "Factory Manager", "Dispatch Executive", "Loading & Unloading Staff"],
          "Automobile Industry": ["Service Advisor", "Automobile Technician", "Two-Wheeler Mechanic", "Car Mechanic", "Spare Parts Executive", "Vehicle Inspector"],
          "Telecalling Industry": ["Sales-Based Telecalling (Outbound)", "Telecaller (Sales Executive)", "Telesales Executive", "Outbound Sales Associate", "Lead Generation Executive", "Telemarketing Executive", "Loan Sales Executive (Banking/Fintech)", "Insurance Sales Telecaller", "Credit Card Sales Executive", "Real Estate Telecaller", "Education Counsellor (Sales Calls)", "Customer Support (Inbound)", "Customer Care Executive", "Call Center Agent", "Inbound Support Executive", "Technical Support Associate (Voice)", "Customer Service Representative (CSR)", "Help Desk Executive", "Banking Customer Support Executive", "Verification & Process Jobs", "Data Verification Executive", "Collection Executive (Loan/EMI follow-up)", "KYC Verification Caller", "Appointment Setter", "Survey Executive", "Quality Assurance (Call Monitoring)"],
          "Textile & Garment Industry": ["Textile Supervisor", "Textile Designer", "Garment Production Executive", "Tailor", "Sewing Machine Operator", "Cutting Master", "Pattern Maker", "Embroidery Operator", "Knitting Machine Operator", "Dyeing Operator", "Printing Operator", "Quality Checker", "Fabric Inspector", "Ironing Staff", "Packing Staff", "Garment Merchandiser", "Sampling Coordinator", "Textile Engineer", "Spinning Mill Operator", "Weaving Machine Operator", "Export Documentation Executive", "Fashion Designer", "Boutique Staff", "Garment Store Assistant", "Production Helper"],
          "Telecom Engineering": ["RF Engineer", "Network Engineer", "Telecom Field Engineer", "NOC Engineer (Network Operations Center)", "Fiber Optic Engineer", "5G Engineer", "OSS/BSS Engineer", "Technical Support Engineer", "Telecom Project Manager"],
          "Media & Creative": ["Graphic Designer", "Video Editor", "Photographer", "Content Writer", "Animator", "YouTube Editor"],
          "Construction & Real Estate": ["Site Engineer", "Architect", "Interior Designer", "Mason", "Electrician", "Plumber", "Welder", "Carpenter", "Construction Supervisor"],
          "Retail & Shopping": ["Store Manager", "Sales Associate", "Billing Executive", "Visual Merchandiser", "Retail Supervisor"],
          "Healthcare & Medical": ["Staff Nurse", "Lab Technician", "Pharmacist", "Medical Coder", "Medical Representative", "Physiotherapist", "Hospital Administrator", "Ward Assistant", "Caretaker"],
          "Education & Training": ["Teacher", "School Coordinator", "Tuition Teacher", "Spoken English Trainer", "Computer Instructor", "IELTS Trainer", "College Professor", "Lecturer", "Assistant Professor", "Associate Professor", "Teaching Faculty", "Polytechnic Lecturer", "School Principal", "CBSE School Principal", "Matriculation School Principal", "State Board School Principal", "Higher Secondary School Principal", "Primary School Principal", "Montessori School Principal", "International School Principal", "Arts & Science College Principal", "Engineering College Principal", "Polytechnic College Principal", "Nursing College Principal", "Pharmacy College Principal", "MBA College Principal", "Law College Principal"],
          "Sales & Marketing": ["Sales Executive", "Marketing Executive", "Business Development Executive", "Field Sales Officer", "Area Sales Manager", "Territory Sales Officer", "Digital Marketing Specialist", "SEO Analyst", "Social Media Manager", "Brand Promoter", "E-commerce Executive"],
          "BPO & Customer Support": ["Customer Support Executive", "Voice Process Executive", "Non-Voice Process Executive", "Chat Support Agent", "Telecaller", "International BPO Executive", "Technical Support Associate"],
          "HR & Administration": ["HR Executive", "Recruiter", "Payroll Executive", "Office Administrator", "Front Office Executive", "Receptionist", "Operations Executive"],
          "Hotel & Restaurant": ["Chef", "Cook", "Hotel Manager", "Steward", "Waiter", "Housekeeping Staff", "Barista", "Kitchen Helper"],
          "Logistics & Warehouse": ["Delivery Executive", "Warehouse Associate", "Picker/Packer", "Logistics Coordinator", "Store Keeper", "Inventory Executive", "Forklift Operator", "Driver"],
          "Agriculture & Rural Jobs": ["Farm Supervisor", "Dairy Farm Worker", "Poultry Farm Assistant", "Agricultural Officer"],
          "Banking & Finance": ["Accountant", "Financial Analyst", "Bank Clerk", "Relationship Manager", "Loan Officer", "Insurance Advisor", "GST Executive", "Auditor", "Collection Executive", "Cashier"],
          "IT & Software Jobs": ["Software Developer", "Full Stack Developer", "Frontend Developer", "Backend Developer", "Mobile App Developer", "UI/UX Designer", "Data Analyst", "Data Scientist", "AI/ML Engineer", "DevOps Engineer", "Cloud Engineer", "Cybersecurity Analyst", "QA/Test Engineer", "System Administrator", "Network Engineer", "Technical Support Executive"],
          "Electronics Industry": ["Core Electronics Engineering", "Electronics Design Engineer", "Analog Design Engineer", "Digital Design Engineer", "Embedded Systems Engineer", "PCB Design Engineer", "VLSI Engineer", "FPGA Engineer", "ASIC Design Engineer", "Hardware Engineer", "Power Electronics Engineer", "Control Systems Engineer", "Signal Processing Engineer"],
          "Tourism & Travel": ["Travel Agencies & Tour Operations", "Travel Consultant", "Travel Agent", "Tour Coordinator", "Holiday Planner", "Ticketing Executive", "Visa Documentation Executive", "International Tour Manager", "Domestic Tour Executive", "Travel Sales Executive", "Corporate Travel Consultant", "Airlines & Aviation Jobs", "Cabin Crew (Flight Attendant)", "Ground Staff Executive", "Airport Customer Service Agent", "Flight Dispatcher", "Airline Ticketing Staff", "Baggage Handling Agent", "Aviation Security Officer", "Load & Trim Officer", "Hotels & Hospitality", "Front Office Executive / Receptionist", "Hotel Manager", "Guest Relations Executive", "Housekeeping Supervisor", "Concierge", "Food & Beverage Manager", "Reservation Executive", "Banquet Coordinator", "Cruise & Luxury Travel", "Cruise Staff / Hospitality Crew", "Cruise Tour Coordinator", "Entertainment Staff (Cruise)", "Luxury Travel Consultant", "Expedition Guide"]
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
            // Populate Industry dropdown
            const indSelect = document.getElementById('selIndustry');
            if (indSelect) {
                for (const ind in jobCategories) {
                    indSelect.add(new Option(ind, ind));
                }
                indSelect.value = document.getElementById('txtIndustry').value;
                populateRoles();
            }
            
            // Populate District dropdown
            const distSelect = document.getElementById('selDistrict');
            if (distSelect) {
                Object.keys(taluksData).sort().forEach(d => {
                    distSelect.add(new Option(d, d));
                });
                distSelect.value = document.getElementById('txtDistrict').value;
                populateJobTaluks();
            }
            
            // Sync Static dropdowns
            $('#selEmpType').val($('#txtEmpType').val());
            $('#selGender').val($('#txtGender').val());
            $('#selCandidateType').val($('#txtCandidateType').val());
            $('#selSalaryDetails').val($('#txtSalaryType').val());
            if ($('#selSalaryDetails').val() === 'Salary Monthly') {
                $('#salaryRangeContainer').show();
            } else {
                $('#salaryRangeContainer').hide();
            }
        };

        function populateRoles() {
            const ind = document.getElementById('selIndustry').value;
            const roleSelect = document.getElementById('selDept');
            roleSelect.innerHTML = '<option value="">Select Department / Role</option>';
            if (ind && jobCategories[ind]) {
                jobCategories[ind].forEach(role => {
                    roleSelect.add(new Option(role, role));
                });
            }
            roleSelect.value = document.getElementById('txtDept').value;
        }

        function populateJobTaluks() {
            const dist = document.getElementById('selDistrict').value;
            const talukSelect = document.getElementById('selTaluk');
            talukSelect.innerHTML = '<option value="">Select Taluk</option>';
            if (dist && taluksData[dist]) {
                taluksData[dist].sort().forEach(t => {
                    talukSelect.add(new Option(t, t));
                });
            }
            talukSelect.value = document.getElementById('txtTaluk').value;
        }

        function openCustomModal(modalId) {
            document.getElementById(modalId).style.display = "block";
            if (modalId === 'modalReqs') {
                var quals = $('#txtQual').val().split(',').map(function(item) {
                    return item.trim();
                });
                $('.qual-chk').each(function() {
                    $(this).prop('checked', quals.indexOf($(this).val()) !== -1);
                });
            }
        }
        function closeCustomModal(modalId) {
            document.getElementById(modalId).style.display = "none";
        }
        
        $(document).ready(function() {
            $(document).on('change', '.qual-chk', function() {
                var selectedQuals = [];
                $('.qual-chk:checked').each(function() {
                    selectedQuals.push($(this).val());
                });
                $('#txtQual').val(selectedQuals.join(', '));
            });
            
            $('#selSalaryDetails').on('change', function() {
                if ($(this).val() === 'Salary Monthly') {
                    $('#salaryRangeContainer').show();
                } else {
                    $('#salaryRangeContainer').hide();
                    $('#txtSalaryMin').val('');
                    $('#txtSalaryMax').val('');
                }
            });
        });
        
        function saveCompanyDetails() {
            var jbid = '<%= Request.QueryString("jbid") %>';
            var data = {
                jbid: jbid,
                cname: $('#txtCname').val(),
                industry: $('#selIndustry').val(),
                dept: $('#selDept').val(),
                phone: $('#txtPhone').val(),
                mobile: $('#txtMobile').val(),
                whatsapp: $('#txtWhatsapp').val(),
                email: $('#txtEmail').val(),
                address: $('#txtAddress').val()
            };
            
            $.ajax({
                type: "POST",
                url: "JobEdit.aspx/SaveCompanyDetails",
                data: JSON.stringify(data),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    alert("Company Details updated successfully!");
                    location.reload();
                },
                error: function(err) {
                    alert("Error updating details.");
                }
            });
        }
        
        function saveJobDetails() {
            var jbid = '<%= Request.QueryString("jbid") %>';
            
            var salaryType = $('#selSalaryDetails').val();
            if (!salaryType) {
                alert("Please select Salary Details");
                return;
            }
            if (salaryType === "Salary Monthly") {
                if (!$('#txtSalaryMin').val() || !$('#txtSalaryMax').val()) {
                    alert("Please enter Salary Min and Max");
                    return;
                }
            }
            
            var data = {
                jbid: jbid,
                jobTitle: $('#txtJobTitle').val(),
                empType: $('#selEmpType').val(),
                location: $('#txtLocation').val(),
                district: $('#selDistrict').val(),
                taluk: $('#selTaluk').val(),
                salaryType: salaryType,
                salaryMin: $('#txtSalaryMin').val(),
                salaryMax: $('#txtSalaryMax').val(),
                benefits: $('#txtBenefits').val(),
                vacancies: $('#txtVacancies').val(),
                jobDesc: $('#txtJobDesc').val()
            };
            
            $.ajax({
                type: "POST",
                url: "JobEdit.aspx/SaveJobDetails",
                data: JSON.stringify(data),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    alert("Job Details updated successfully!");
                    location.reload();
                },
                error: function(err) {
                    alert("Error updating details.");
                }
            });
        }
        
        function saveJobReqs() {
            var jbid = '<%= Request.QueryString("jbid") %>';
            var ageLimit = ($('#txtAgeMin').val() && $('#txtAgeMax').val()) ? $('#txtAgeMin').val() + " to " + $('#txtAgeMax').val() : "";
            var data = {
                jbid: jbid,
                qual: $('#txtQual').val(),
                compSkills: $('#txtCompSkills').val(),
                otherSkills: $('#txtOtherSkills').val(),
                expMin: $('#txtExpMin').val(),
                expMax: $('#txtExpMax').val(),
                ageLimit: ageLimit,
                gender: $('#selGender').val(),
                candidateType: $('#selCandidateType').val(),
                isFresher: $('#chkIsFresher').is(':checked') ? "1" : "0"
            };
            
            $.ajax({
                type: "POST",
                url: "JobEdit.aspx/SaveJobReqs",
                data: JSON.stringify(data),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function(response) {
                    alert("Job Requirements updated successfully!");
                    location.reload();
                },
                error: function(err) {
                    alert("Error updating details.");
                }
            });
        }


        function openMapEmployerPopup() {

            document.getElementById("mapEmployerOverlay")
                .classList.add("active");

            document.getElementById("mapEmployerSearch").value = "";

            filterMapEmployers();
        }


        function closeMapEmployerPopup() {

            document.getElementById("mapEmployerOverlay")
                .classList.remove("active");
        }


        function closeMapEmployerPopupOutside(event) {

            if (event.target.id === "mapEmployerOverlay") {
                closeMapEmployerPopup();
            }
        }



        function bindMapEmployers(employers) {
            const container = document.getElementById("mapEmployerList");
            if (!container) return;
            container.innerHTML = "";

            employers.forEach(function (employer) {
                const label = document.createElement("label");
                label.className = "map-employer-item";
                label.setAttribute("data-search", (employer.employer_code + " " + employer.company_name).toLowerCase());

                                const radio = document.createElement("input");
                radio.type = "radio";
                radio.name = "mapEmployerRadio";
                radio.className = "map-employer-radio";
                radio.value = employer.employer_code;

                const span = document.createElement("span");
                span.innerHTML = "<strong>" + employer.employer_code + "</strong> - " + employer.company_name;

                label.appendChild(radio);
                label.appendChild(span);
                container.appendChild(label);
            });
        }

        function filterMapEmployers() {
            const searchText = document.getElementById("mapEmployerSearch").value.toLowerCase().trim();
            document.querySelectorAll(".map-employer-item").forEach(function (item) {
                item.style.display = item.getAttribute("data-search").includes(searchText) ? "flex" : "none";
            });
        }

        function getSelectedEmployer() {
            const selected = document.querySelector("#mapEmployerList .map-employer-radio:checked");
            if (!selected) { alert("Please select an employer."); return; }
            document.getElementById("<%= hdnSelectedEmployerCodes.ClientID %>").value = selected.value;
            closeMapEmployerPopup();
            document.getElementById("<%= btnMapEmployer.ClientID %>").click();
        }



       
        function toggleJobActive(element) {

            var jobId = document.getElementById('<%= hdnJobId.ClientID %>').value;
            var isActive = element.checked ? 1 : 0;

            var message = isActive === 1
                ? "Do you want to change the user to Active?"
                : "Do you want to change the user to InActive?";

            if (!confirm(message)) {
                // Cancel → restore previous toggle state
                element.checked = !element.checked;
                return;
            }

            $.ajax({
                type: "POST",
                url: "JobEdit.aspx/UpdateJobStatus",
                data: JSON.stringify({
                    jobId: jobId,
                    isActive: isActive
                }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",

                success: function (response) {

                    var status = document.getElementById("lblJobStatus");

                    if (isActive === 1) {
                        status.innerHTML = "Active";
                        status.style.color = "#28a745";
                    } else {
                        status.innerHTML = "InActive";
                        status.style.color = "#dc3545";
                    }
                },

                error: function (xhr) {

                    // Database update failed - revert toggle
                    element.checked = !element.checked;

                    alert("Unable to update job status.");
                }
            });
        }


        function setJobStatus(isActive) {

            var status = document.getElementById("lblJobStatus");

            if (isActive === true || isActive === 1) {

                status.innerHTML = "Active";
                status.style.color = "#28a745";

            } else {

                status.innerHTML = "InActive";
                status.style.color = "#dc3545";

            }
        }




    </script>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="page-header">
        <h2 class="page-title">Job Details: <asp:Label ID="lblMainTitle" runat="server"></asp:Label>
        </h2>
        <div style="display:flex; align-items:center; gap:10px; margin-left:auto;">
                <!-- Active / Inactive Toggle -->
    <span id="lblJobStatus" style="font-size:18px; margin-left:5px;"></span>
<label class="switch" style="margin-left:15px;margin-right: 20px; vertical-align:middle;">

    <input type="checkbox" id="chkJobActive" runat="server" onchange="toggleJobActive(this)">
    <span class="slider round"></span>
</label>
            <span id="lblAlreadyMapped" style="color:#dc3545; font-weight:bold; display:none;width: 225px;">Employer Already Mapped</span>
            <button type="button" id="btnOpenMapEmployer" class="btn btn-primary" style="width: 150px;" onclick="openMapEmployerPopup();">Map Employer</button>
            <a href="PostingJob.aspx" style="width: 150px;" class="btn btn-secondary">Back to Jobs</a>
        </div>
    </div>
    
    <div class="row">
        <!-- Company Details -->
        <div class="col-md-6 col-lg-4">
            <div class="card">
                <div class="card-header">
                    <span>Company Details</span>
                    <button type="button" class="btn-edit-sm" onclick="openCustomModal('modalCompany');">Edit</button>
                </div>
                <div class="card-body">
                    <div class="detail-row"><div class="detail-label">Company Name</div><div class="detail-value"><asp:Label ID="lblCompanyName" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Industry</div><div class="detail-value"><asp:Label ID="lblIndustry" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Department / Role</div><div class="detail-value"><asp:Label ID="lblDept" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Phone Number</div><div class="detail-value"><asp:Label ID="lblPhone" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Mobile</div><div class="detail-value"><asp:Label ID="lblMobile" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">WhatsApp</div><div class="detail-value"><asp:Label ID="lblWhatsapp" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Email</div><div class="detail-value"><asp:Label ID="lblEmail" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Office Address</div><div class="detail-value"><asp:Label ID="lblOfficeAddress" runat="server"></asp:Label></div></div>
                </div>
            </div>
        </div>

        <!-- Job Details -->
        <div class="col-md-6 col-lg-4">
            <div class="card">
                <div class="card-header">
                    <span>Job Details</span>
                    <button type="button" class="btn-edit-sm" onclick="openCustomModal('modalJob');">Edit</button>
                </div>
                <div class="card-body">
                    <div class="detail-row"><div class="detail-label">Job Title</div><div class="detail-value"><asp:Label ID="lblJobTitle" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Emp Type</div><div class="detail-value"><asp:Label ID="lblEmpType" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Job Location</div><div class="detail-value"><asp:Label ID="lblJobLocation" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">District</div><div class="detail-value"><asp:Label ID="lblDistrict" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Taluk</div><div class="detail-value"><asp:Label ID="lblTaluk" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Salary Details</div><div class="detail-value"><asp:Label ID="lblSalaryDetails" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Benefits</div><div class="detail-value"><asp:Label ID="lblBenefits" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Vacancies</div><div class="detail-value"><asp:Label ID="lblVacancies" runat="server"></asp:Label></div></div>
                    <div class="detail-row" style="border:none; margin-bottom:0;"><div class="detail-label" style="width: 100%;">Job Description</div></div>
                    <div class="detail-row"><div class="detail-value" style="width: 100%;"><asp:Label ID="lblJobDesc" runat="server"></asp:Label></div></div>
                </div>
            </div>
        </div>

        <!-- Job Requirements -->
        <div class="col-md-6 col-lg-4">
            <div class="card">
                <div class="card-header">
                    <span>Job Requirements</span>
                    <button type="button" class="btn-edit-sm" onclick="openCustomModal('modalReqs');">Edit</button>
                </div>
                <div class="card-body">
                    <div class="detail-row"><div class="detail-label">Qualification</div><div class="detail-value"><asp:Label ID="lblQualification" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Computer Skills</div><div class="detail-value"><asp:Label ID="lblComputer" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Other Skills</div><div class="detail-value"><asp:Label ID="lblSkills" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Experience</div><div class="detail-value"><asp:Label ID="lblExperience" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Age Limit</div><div class="detail-value"><asp:Label ID="lblAgeLimit" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Gender</div><div class="detail-value"><asp:Label ID="lblGender" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Candidate Type</div><div class="detail-value"><asp:Label ID="lblCandidateType" runat="server"></asp:Label></div></div>
                    <div class="detail-row"><div class="detail-label">Fresher Allowed</div><div class="detail-value"><asp:Label ID="lblIsFresher" runat="server"></asp:Label></div></div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- MODALS -->
    
    <!-- Company Modal -->
    <div id="modalCompany" class="custom-modal">
      <div class="custom-modal-content">
        <div class="modal-header-custom">
            <h3>Edit Company Details</h3>
            <span class="close-btn" onclick="closeCustomModal('modalCompany')">&times;</span>
        </div>
        <div class="modal-body-custom">
            <div class="modal-form-group"><label>Company Name <span style="color:red;">*</span></label><asp:TextBox ID="txtCname" runat="server" ClientIDMode="Static"></asp:TextBox></div>
            <div class="modal-form-group">
                <label>Industry <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtIndustry" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selIndustry" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;" onchange="populateRoles()">
                    <option value="">Select Industry</option>
                </select>
            </div>
            <div class="modal-form-group">
                <label>Department <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtDept" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selDept" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;">
                    <option value="">Select Department / Role</option>
                </select>
            </div>
            <div class="modal-form-group"><label>Phone Number</label><asp:TextBox ID="txtPhone" runat="server" ClientIDMode="Static" MaxLength="15" oninput="this.value = this.value.replace(/[^0-9+ -]/g, '');"></asp:TextBox></div>
            <div class="modal-form-group"><label>Mobile</label><asp:TextBox ID="txtMobile" runat="server" ClientIDMode="Static" MaxLength="10" oninput="this.value = this.value.replace(/[^0-9]/g, '').slice(0, 10);"></asp:TextBox></div>
            <div class="modal-form-group"><label>WhatsApp</label><asp:TextBox ID="txtWhatsapp" runat="server" ClientIDMode="Static" MaxLength="10" oninput="this.value = this.value.replace(/[^0-9]/g, '').slice(0, 10);"></asp:TextBox></div>
            <div class="modal-form-group"><label>Email <span style="color:red;">*</span></label><asp:TextBox ID="txtEmail" runat="server" ClientIDMode="Static"></asp:TextBox></div>
            <div class="modal-form-group"><label>Office Address</label><asp:TextBox ID="txtAddress" runat="server" ClientIDMode="Static" TextMode="MultiLine" Rows="2"></asp:TextBox></div>
        </div>
        <div class="modal-footer-custom">
            <button type="button" class="btn-modal btn-modal-secondary" onclick="closeCustomModal('modalCompany')">Cancel</button>
            <button type="button" class="btn-modal btn-modal-primary" onclick="saveCompanyDetails()">Save Changes</button>
        </div>
      </div>
    </div>
    
    <!-- Job Modal -->
    <div id="modalJob" class="custom-modal">
      <div class="custom-modal-content">
        <div class="modal-header-custom">
            <h3>Edit Job Details</h3>
            <span class="close-btn" onclick="closeCustomModal('modalJob')">&times;</span>
        </div>
        <div class="modal-body-custom">
            <div class="modal-form-group"><label>Job Title <span style="color:red;">*</span></label><asp:TextBox ID="txtJobTitle" runat="server" ClientIDMode="Static"></asp:TextBox></div>
            <div class="modal-form-group"><label>Job Description</label><asp:TextBox ID="txtJobDesc" runat="server" ClientIDMode="Static" TextMode="MultiLine" Rows="3"></asp:TextBox></div>
            <div class="modal-form-group">
                <label>Emp Type <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtEmpType" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selEmpType" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;">
                    <option value="">Select Type</option>
                    <option value="Full-time">Full-time</option>
                    <option value="Part-time">Part-time</option>
                    <option value="Contract">Contract</option>
                    <option value="Internship">Internship</option>
                    <option value="Freelance">Freelance</option>
                </select>
            </div>
            <div class="modal-form-group"><label>Location <span style="color:red;">*</span></label><asp:TextBox ID="txtLocation" runat="server" ClientIDMode="Static"></asp:TextBox></div>
            <div class="modal-form-group">
                <label>District <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtDistrict" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selDistrict" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;" onchange="populateJobTaluks()">
                    <option value="">Select District</option>
                </select>
            </div>
            <div class="modal-form-group">
                <label>Taluk</label>
                <asp:TextBox ID="txtTaluk" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selTaluk" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;">
                    <option value="">Select Taluk</option>
                </select>
            </div>
            <div class="modal-form-group">
                <label>Salary Details <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtSalaryType" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selSalaryDetails" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;">
                    <option value="">Select Salary Details</option>
                    <option value="Salary Monthly">Salary Monthly</option>
                    <option value="Negotiable">Negotiable</option>
                    <option value="Based on Experience">Based on Experience</option>
                    <option value="Not Disclosed">Not Disclosed</option>
                </select>
            </div>
            <div id="salaryRangeContainer" style="display: none;">
                <div class="modal-form-group" style="display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                    <label style="margin: 0; min-width: 140px;">Salary Package (Monthly) <span style="color:red;">*</span></label>
                    <asp:TextBox ID="txtSalaryMin" runat="server" ClientIDMode="Static" style="width: 120px; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;" placeholder="Min (₹)"></asp:TextBox>
                    <span>to</span>
                    <asp:TextBox ID="txtSalaryMax" runat="server" ClientIDMode="Static" style="width: 120px; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;" placeholder="Max (₹)"></asp:TextBox>
                </div>
            </div>
            <div class="modal-form-group"><label>Benefits</label><asp:TextBox ID="txtBenefits" runat="server" ClientIDMode="Static"></asp:TextBox></div>
            <div class="modal-form-group"><label>Vacancies <span style="color:red;">*</span></label><asp:TextBox ID="txtVacancies" runat="server" ClientIDMode="Static"></asp:TextBox></div>
        </div>
        <div class="modal-footer-custom">
            <button type="button" class="btn-modal btn-modal-secondary" onclick="closeCustomModal('modalJob')">Cancel</button>
            <button type="button" class="btn-modal btn-modal-primary" onclick="saveJobDetails()">Save Changes</button>
        </div>
      </div>
    </div>
    
    <!-- Reqs Modal -->
    <div id="modalReqs" class="custom-modal">
      <div class="custom-modal-content">
        <div class="modal-header-custom">
            <h3>Edit Job Requirements</h3>
            <span class="close-btn" onclick="closeCustomModal('modalReqs')">&times;</span>
        </div>
        <div class="modal-body-custom">
            <div class="modal-form-group">
                <label>Qualification <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtQual" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <div id="qualCheckboxes" style="display: flex; flex-wrap: wrap; gap: 10px; margin-top: 5px;">
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="10th" class="qual-chk"> 10th</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="12th" class="qual-chk"> 12th</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="Diploma" class="qual-chk"> Diploma</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="UG Degree" class="qual-chk"> UG Degree</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="PG Degree" class="qual-chk"> PG Degree</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="Any Degree" class="qual-chk"> Any Degree</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="Any Education" class="qual-chk"> Any Education</label>
                    <label style="display: flex; align-items: center; gap: 5px; font-weight: normal; margin-bottom: 0;"><input type="checkbox" value="Others" class="qual-chk"> Others</label>
                </div>
            </div>
            <div class="modal-form-group"><label>Computer Skills</label><asp:TextBox ID="txtCompSkills" runat="server" ClientIDMode="Static"></asp:TextBox></div>
            <div class="modal-form-group"><label>Other Skills</label><asp:TextBox ID="txtOtherSkills" runat="server" ClientIDMode="Static" TextMode="MultiLine" Rows="2"></asp:TextBox></div>
            <div class="modal-form-group" style="display:flex; gap: 15px;">
                <div style="flex:1;"><label>Exp Min</label><asp:TextBox ID="txtExpMin" runat="server" ClientIDMode="Static" oninput="this.value = this.value.replace(/[^0-9]/g, '');"></asp:TextBox></div>
                <div style="flex:1;"><label>Exp Max</label><asp:TextBox ID="txtExpMax" runat="server" ClientIDMode="Static" oninput="this.value = this.value.replace(/[^0-9]/g, '');"></asp:TextBox></div>
            </div>
            <div class="modal-form-group" style="display:flex; gap: 10px; align-items: center; flex-wrap: wrap;">
                <label style="margin: 0; min-width: 100px;">Age Limit</label>
                <asp:TextBox ID="txtAgeMin" runat="server" ClientIDMode="Static" style="width: 100px;" placeholder="Min"></asp:TextBox>
                <span>to</span>
                <asp:TextBox ID="txtAgeMax" runat="server" ClientIDMode="Static" style="width: 100px;" placeholder="Max"></asp:TextBox>
            </div>
            <div class="modal-form-group">
                <label>Gender <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtGender" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selGender" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;">
                    <option value="">Select Gender</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Any">Any</option>
                </select>
            </div>
            <div class="modal-form-group">
                <label>Candidate Type <span style="color:red;">*</span></label>
                <asp:TextBox ID="txtCandidateType" runat="server" ClientIDMode="Static" style="display:none;"></asp:TextBox>
                <select id="selCandidateType" class="modal-form-group" style="width: 100%; padding: 10px 12px; border: 1px solid #ced4da; border-radius: 6px;">
                    <option value="">Select Candidate Type</option>
                    <option value="Freshers">Freshers</option>
                    <option value="Experienced">Experienced</option>
                    <option value="Any">Any</option>
                </select>
            </div>
            <div class="modal-form-group">
                <label style="display:inline-flex; align-items:center; gap: 8px; cursor: pointer; margin-top: 10px;">
                    <asp:CheckBox ID="chkIsFresher" runat="server" ClientIDMode="Static" style="width: auto; margin: 0; transform: scale(1.1);" /> <span>Fresher Also Can Apply</span>
                </label>
            </div>
        </div>
        <div class="modal-footer-custom">
            <button type="button" class="btn-modal btn-modal-secondary" onclick="closeCustomModal('modalReqs')">Cancel</button>
            <button type="button" class="btn-modal btn-modal-primary" onclick="saveJobReqs()">Save Changes</button>
        </div>
      </div>
    </div>

            <%--MapEmployer--%>
        <div id="mapEmployerOverlay"
     class="map-employer-overlay"
     onclick="closeMapEmployerPopupOutside(event)">

    <div class="map-employer-popup">

        <div class="map-employer-popup-header">
            <h3>Employer Selection</h3>

            <button type="button"
                    class="map-employer-popup-close"
                    onclick="closeMapEmployerPopup();">
                &times;
            </button>
        </div>

        <div class="map-employer-popup-body">

            <div class="map-employer-search-box">
                <i class="fas fa-search"></i>

                <input type="text"
                       id="mapEmployerSearch"
                       placeholder="Search employer..."
                       onkeyup="filterMapEmployers();" />
            </div>

            <div id="mapEmployerList"
                 class="map-employer-list">

                <!-- Employer values will be loaded here -->

            </div>

        </div>

        <div class="map-employer-popup-footer">

            <button type="button"
                    class="map-employer-cancel-btn"
                    onclick="closeMapEmployerPopup();">
                Cancel
            </button>

            <button type="button"
                    class="map-employer-ok-btn"
                    onclick="getSelectedEmployer();">
                Map Employer
            </button>

        </div>

    </div>
</div>
        <asp:HiddenField ID="hdnSelectedEmployerCodes" runat="server" />
    <asp:HiddenField ID="hdnJobId" runat="server" />
    <asp:Button ID="btnMapEmployer" runat="server" style="display:none;" OnClick="btnMapEmployer_Click" />
    
</asp:Content>
