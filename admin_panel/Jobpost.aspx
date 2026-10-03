<%@ Page Title="Job Posting" Language="VB" MasterPageFile="~/admin_panel/AdminMaster.master" enableEventValidation="false"  CodeFile="Jobpost.aspx.vb" 
Inherits="admin_panel_Jobpost"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="Server">
 
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
  
<script>
    function validateGlobalJobForm() {
        let isValid = true;
        const showError = (id, msg) => {
            const errEl = document.getElementById('err-' + id);
            if (errEl) { errEl.innerText = msg; errEl.style.display = 'block'; }
            const inputEl = document.getElementById(id);
            if (inputEl) inputEl.style.borderColor = 'red';
            isValid = false;
        };
        const clearError = (id) => {
            const errEl = document.getElementById('err-' + id);
            if (errEl) errEl.style.display = 'none';
            const inputEl = document.getElementById(id);
            if (inputEl) inputEl.style.borderColor = '#ccc';
        };
        const requiredFields = [
            { id: 'globalEmployerName', msg: 'Employer Name is required... ' },
            { id: 'global_jobTitle', msg: 'Job Title is required' },
            { id: 'global_jobDescription', msg: 'Job Description is required' },
            { id: 'global_jobType', msg: 'Employment type is required' },
            { id: 'global_jobIndustry', msg: 'Industry is required' },
            { id: 'global_jobRole', msg: 'Department / Role is required' },
            { id: 'global_jobLocation', msg: 'Job Location is required' },
            { id: 'global_jobDistrict', msg: 'District is required' },
            { id: 'global_expMin', msg: 'Min experience is required' },
            { id: 'global_expMax', msg: 'Max experience is required' },
            { id: 'global_salaryMin', msg: 'Min salary is required' },
            { id: 'global_salaryMax', msg: 'Max salary is required' },
            { id: 'global_vacancies', msg: 'No. of Vacancies is required' },
            { id: 'global_qualification', msg: 'Qualification is required' },
            { id: 'global_skillsRequired', msg: 'Skills Required is required' },
            { id: 'global_lastDate', msg: 'Last Date is required' }
        ];
        requiredFields.forEach(f => clearError(f.id));
        requiredFields.forEach(f => {
            const el = document.getElementById(f.id);
            if (el) {
                if (!el.value.trim()) { showError(f.id, f.msg); }
            }
        });
        
        // age validation
        const minAge = document.getElementById('global_ageMin') ? document.getElementById('global_ageMin').value : '';
        const maxAge = document.getElementById('global_ageMax') ? document.getElementById('global_ageMax').value : '';
        if(minAge && maxAge && parseInt(minAge) > parseInt(maxAge)) {
            showError('global_ageMin', 'Min age cannot be greater than max age');
            isValid = false;
        }

        return isValid;
    }
</script>
                <h3>Post a New Job</h3>
                <button type="button" class="close-btn" onclick="toggleGlobalJobModal(false, false)">&times;</button>
            </div>
            <div class="custom-modal-body">
                <div id="addJobForm">
                    <div class="form-section" style="margin-top: 0 !important; padding-top: 0 !important; border-bottom: none; margin-bottom: 5px;">
                        <h4 style="margin-top: 0; margin-bottom: 0;">Job Details</h4>
                    </div>
                    <div class="row">
                        <div class="col-md-12 form-group">
                            <label>Employer Name <span class="mandatory">*</span></label>
                           <input type="text" id="txtempname" class="form-control-custom"  runat="server" />
                            <p class="error-msg" id="err-globalEmployerName" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        <div class="col-md-12 form-group">
                            <label>Job Title <span class="mandatory">*</span></label>
                            <input type="text" id="global_jobTitle" class="form-control-custom" placeholder="e.g. Senior Software Engineer" />
                            <p class="error-msg" id="err-global_jobTitle" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-12 form-group">
                            <label>Job Description <span class="mandatory">*</span></label>
                            <textarea id="global_jobDescription" class="form-control-custom" rows="4" placeholder="Job responsibilities, expectations..."></textarea>
                            <p class="error-msg" id="err-global_jobDescription" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Employment Type <span class="mandatory">*</span></label>
                            <select id="global_jobType" class="form-control-custom">
                                <option value="">Select Type</option>
                                <option value="Full-time">Full-time</option>
                                <option value="Part-time">Part-time</option>
                                <option value="Contract">Contract</option>
                                <option value="Internship">Internship</option>
                                <option value="Freelance">Freelance</option>
                            </select>
                            <p class="error-msg" id="err-global_jobType" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Industry <span class="mandatory">*</span></label>
                            <select id="global_jobIndustry" class="form-control-custom" onchange="populateGlobalRoles()">
                                <option value="">Select Industry</option>
                            </select>
                            <p class="error-msg" id="err-global_jobIndustry" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Department / Role <span class="mandatory">*</span></label>
                            <select id="global_jobRole" class="form-control-custom">
                                <option value="">Select Department / Role</option>
                            </select>
                            <p class="error-msg" id="err-global_jobRole" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Job Location <span class="mandatory">*</span></label>
                            <input type="text" id="global_jobLocation" class="form-control-custom" placeholder="e.g. Chennai / Remote" />
                            <p class="error-msg" id="err-global_jobLocation" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>

                        <div class="col-md-6 form-group">
                            <label>District <span class="mandatory">*</span></label>
                            <select id="global_jobDistrict" class="form-control-custom" onchange="globalPopulateTaluks()">
                                <option value="">Select District</option>
                            </select>
                            <p class="error-msg" id="err-global_jobDistrict" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Taluk</label>
                            <select id="global_jobTaluk" class="form-control-custom">
                                <option value="">Select Taluk</option>
                            </select>
                        </div>

                        <div class="col-md-6 form-group">
                            <label>Working Time</label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <input type="time" id="global_shiftStart" step="900" class="form-control-custom" />
                                <span>to</span>
                                <input type="time" id="global_shiftEnd" step="900" class="form-control-custom" />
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
                                <input type="number" id="global_expMin" class="form-control-custom" placeholder="Min (e.g. 1)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                                <span>to</span>
                                <input type="number" id="global_expMax" class="form-control-custom" placeholder="Max (e.g. 3)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                            </div>
                            <p class="error-msg" id="err-global_expMin" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                            <p class="error-msg" id="err-global_expMax" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Salary Package (Monthly) <span class="mandatory">*</span></label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <input type="number" id="global_salaryMin" class="form-control-custom" placeholder="Min (Rs.)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                                <span>to</span>
                                <input type="number" id="global_salaryMax" class="form-control-custom" placeholder="Max (Rs.)" min="0" onkeypress="return event.charCode >= 48 && event.charCode <= 57" oninput="if(this.value < 0) this.value = 0;" />
                            </div>
                            <p class="error-msg" id="err-global_salaryMin" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                            <p class="error-msg" id="err-global_salaryMax" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-12 form-group">
                            <label>Benefits</label>
                            <input type="text" id="global_benefits" class="form-control-custom" placeholder="e.g. PF, ESI, Transport" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>No. of Vacancies <span class="mandatory">*</span></label>
                            <input type="number" id="global_vacancies" class="form-control-custom" placeholder="e.g. 5" min="1" />
                            <p class="error-msg" id="err-global_vacancies" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>

                        <div class="col-md-6 form-group">
                            <label>Age limit</label>
                            <div style="display: flex; gap: 10px; align-items: center;">
                                <select id="global_ageMin" class="form-control-custom" onchange="if(document.getElementById('ageMax').value && parseInt(this.value) > parseInt(document.getElementById('ageMax').value)) document.getElementById('ageMax').value = this.value;">
                                    <option value="">From</option>
                                </select>
                                <span>to</span>
                                <select id="global_ageMax" class="form-control-custom" onchange="if(document.getElementById('ageMin').value && parseInt(this.value) < parseInt(document.getElementById('ageMin').value)) document.getElementById('ageMin').value = this.value;">
                                    <option value="">To</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Qualification <span class="mandatory">*</span></label>
                            <select id="global_qualification" class="form-control-custom">
                                <option value="">Select Qualification</option>
                                <option value="10th">10th</option>
                                <option value="12th">12th</option>
                                <option value="Diploma">Diploma</option>
                                <option value="UG Degree">UG Degree</option>
                                <option value="PG Degree">PG Degree</option>
                                <option value="Any Degree">Any Degree</option>
                                <option value="Others">Others</option>
                            </select>
                            <p class="error-msg" id="err-global_qualification" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Computer Knowledge</label>
                            <input type="text" id="global_computerQualification" class="form-control-custom" placeholder="e.g. MS Office, Tally" />
                        </div>
                        
                        <div class="col-md-12 form-group">
                            <label>Skills Required <span class="mandatory">*</span></label>
                            <textarea id="global_skillsRequired" rows="2" class="form-control-custom" placeholder="e.g. Good Communication"></textarea>
                            <p class="error-msg" id="err-global_skillsRequired" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Mobile</label>
                            <input type="text" id="global_mobile" class="form-control-custom" maxlength="10" placeholder="Contact Mobile" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>WhatsApp No</label>
                            <input type="text" id="global_whatsapp" class="form-control-custom" maxlength="10" placeholder="WhatsApp Number" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Contact Time</label>
                            <input type="text" id="global_contactTime" class="form-control-custom" placeholder="e.g. 10 AM to 5 PM" />
                        </div>
                        
                        <div class="col-md-6 form-group">
                            <label>Last Date to Apply <span class="mandatory">*</span></label>
                            <input type="date" id="global_lastDate" class="form-control-custom" />
                            <p class="error-msg" id="err-global_lastDate" style="color: red; font-size: 0.8rem; font-weight: bold; display: none; margin-top: 5px;"></p>
                        </div>
                    </div>
                    
                    <div class="action-btns" style="display: flex; flex-direction: row; gap: 10px; justify-content: flex-end; align-items: center; margin-top: 20px;">
                        <button type="button" onclick="toggleGlobalJobModal(false, false)" style="width: auto !important; flex: 0 0 auto !important; display: inline-block !important; padding: 8px 16px !important; border-radius: 4px; border: 1px solid #ccc; cursor: pointer; background-color: #f8f9fa; color: #333; min-width: 100px; font-weight: bold;">Cancel</button>
                        <button type="button" onclick="if(validateGlobalJobForm()) { alert('Form submitted! Dynamic integration will be done by backend team.'); toggleGlobalJobModal(false, false); }" style="width: auto !important; flex: 0 0 auto !important; display: inline-block !important; background-color: #0056b3 !important; color: white !important; padding: 8px 16px !important; border-radius: 4px; border: none; cursor: pointer; min-width: 120px; font-weight: bold;">Submit Job</button>
                    </div>
                </div>

 
 
</asp:Content>
