<%@ Page Title="Offline Branch Update" Language="VB" AutoEventWireup="false" CodeFile="BranchAdd.aspx.vb" Inherits="admin_panel_BranchAdd" enableEventValidation="false" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Offline Branch</title>
</head>
 <script language ="javascript" type="text/javascript" src="/../scripts/city.js"></script>
<script language="javascript" type="text/javascript" src="/../scripts/category.js"></script>
<script language ="javascript" type="text/javascript" src="/../scripts/three.js"></script>
<script language="javascript" type="text/javascript" src="/../scripts/regform_js.js"></script> 
    
<style type="text/css">
    .form-row {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 12px;
    }

    .form-row label {
        width: 120px;
        min-width: 120px;
        font-size: 0.85rem;
        font-weight: 600;
        color: #444;
    }

    .form-row input,
    .form-row select,
    .form-row textarea {
        flex: 1;
        min-width: 0;
        width: 100%;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 6px;
        padding: 8px 10px;
        font-size: 0.9rem;
    }

    @media (max-width: 480px) {
        .form-row label {
            width: 100px;
            min-width: 100px;
        }
    }
</style>

     <script language="javascript" type="text/javascript" >
   function Validate()
	{

	    document.getElementById('<%=cast.ClientID %>').value = document.getElementById('<%=category.ClientID %>').value;
 	 
 var branch = document.getElementById('<%= ddlBranch.ClientID %>');

    if (branch.value == "0" || branch.value == "") {
        alert("Please select a Branch Name.");
        branch.focus();
        return false;
    }
	}
	</script>
<body style="margin:0; padding:0; font-family:'Segoe UI',Arial,sans-serif; background:#f0f4f8; display:flex; justify-content:center; align-items:flex-start; min-height:100vh;">
<form id="form1" runat="server">

    <div style="background:#fff; border-radius:12px; box-shadow:0 4px 24px rgba(0,0,0,0.12); width:600px; margin:40px auto; overflow:hidden;">

        <%-- Header --%>
        <div style="background:linear-gradient(135deg,#1a73e8,#0d47a1); padding:1.2rem 1.5rem;">
            <h3 style="margin:0; color:#fff; font-size:1.1rem; font-weight:600; letter-spacing:0.3px;"> BRANCH ADD </h3>
            <p style="margin:4px 0 0 0; color:rgba(255,255,255,0.75); font-size:0.8rem;">
                Enquiry ID: <strong><asp:Label ID="lblEnquiryID" runat="server" style="color:#fff;"></asp:Label></strong>
            </p>
        </div>

        <%-- Body --%>
        <div style="padding:0.5rem;">

            <%-- Branch Name --%>
            <div class="form-row" style="margin-bottom:0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    Branch Name <span style="color:#e53935;">*</span>
                </label>
                <asp:DropDownList ID="ddlBranch" runat="server"
                    style="width:100%; border:1px solid #ccc; border-radius:6px; padding:8px 10px; font-size:0.9rem; color:#333; background:#fff; box-sizing:border-box;">
                </asp:DropDownList>
            </div>
 <%-- Age --%>
            <div class="form-row" style="margin-bottom: 0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    Age
                </label>
                <asp:TextBox ID="txtAge" runat="server" TextMode="Number"
                    placeholder="Enter your age"
                    min="1" max="120"
                    style="width:100%; border:1px solid #ccc; border-radius:6px; padding:8px 10px; font-size:0.9rem; color:#333; box-sizing:border-box;" />
            </div>

            <%-- Education --%>
            <div class="form-row" style="margin-bottom: 0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    Education
                </label>
                <asp:TextBox ID="txtEducation" runat="server"
                    placeholder="Enter your education"
                    MaxLength="100"
                    style="width:100%; border:1px solid #ccc; border-radius:6px; padding:8px 10px; font-size:0.9rem; color:#333; box-sizing:border-box;" />
            </div>

            <%-- City --%>
            <div class="form-row" style="margin-bottom: 0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    City 
                </label>
                <asp:TextBox ID="txtCity" runat="server"
                    placeholder="Enter city"
                    MaxLength="100"
                    style="width:100%; border:1px solid #ccc; border-radius:6px; padding:8px 10px; font-size:0.9rem; color:#333; box-sizing:border-box;" />
            </div>

            <%-- District --%>
            <div class="form-row" style="margin-bottom: 0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    District
                </label>
                <asp:TextBox ID="txtDistrict" runat="server"
                    placeholder="Enter district"
                    MaxLength="100"
                    style="width:100%; border:1px solid #ccc; border-radius:6px; padding:8px 10px; font-size:0.9rem; color:#333; box-sizing:border-box;" />
            </div>



 	<div class="form-row" style="margin-bottom:0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    Religion <span style="color:#e53935;"></span>
                </label>
                <asp:DropDownList ID="cbo_Religion" runat="server" ClientIDMode="Static" 
                                            name="cbo_Religion" option="selected">
                                            <asp:ListItem Selected="True" Value="0">--Select Religion--</asp:ListItem>
                                            <asp:ListItem value="Hindu">Hindu</asp:ListItem>
                                            <asp:ListItem value="Muslim">Muslim</asp:ListItem>
                                            <asp:ListItem value="Christian">Christian</asp:ListItem>
                                            <asp:ListItem value="Adventist">Adventist</asp:ListItem>
                                            <asp:ListItem value="Assyrian">Assyrian</asp:ListItem>
                                            <asp:ListItem value="Assembly of God (A.G)">Assembly of God (A.G)</asp:ListItem>
                                            <asp:ListItem value="Baptist">Baptist</asp:ListItem>
                                            <asp:ListItem value="Born Again">Born Again</asp:ListItem>
                                            <asp:ListItem value="Brethren">Brethren</asp:ListItem>
                                            <asp:ListItem value="Calvinist">Calvinist</asp:ListItem>
                                            <asp:ListItem value="Church Of God">Church Of God</asp:ListItem>
                                            <asp:ListItem value="Church Of South India (CSI)">Church Of South India (CSI)</asp:ListItem>
                                            <asp:ListItem value="Evangelica">Evangelical</asp:ListItem>
                                            <asp:ListItem value="Jacobite">Jacobite</asp:ListItem>
                                            <asp:ListItem value="ehovahâ??s Witnesses">Jehovah’s Witnesses</asp:ListItem>
                                            <asp:ListItem value="Latin Catholic">Latin Catholic</asp:ListItem>
                                            <asp:ListItem value="Lutheran">Lutheran</asp:ListItem>
                                            <asp:ListItem value="Marthoma">Marthoma</asp:ListItem>
                                            <asp:ListItem value="Melkite">Melkite</asp:ListItem>
                                            <asp:ListItem value="Methodist">Methodist</asp:ListItem>
                                            <asp:ListItem value="Orthodox">Orthodox</asp:ListItem>
                                            <asp:ListItem value="Pentecostal">Pentecostal</asp:ListItem>
                                            <asp:ListItem value="Protestant">Protestant</asp:ListItem>
                                            <asp:ListItem value="Roman Catholic (R.C)">Roman Catholic (R.C)</asp:ListItem>
                                            <asp:ListItem value="Seventh day Adventist">Seventh day Adventist</asp:ListItem>
                                            <asp:ListItem value="Syrian Catholic">Syrian Catholic</asp:ListItem>
                                            <asp:ListItem value="Other Christians">Other Christians</asp:ListItem>
                                        </asp:DropDownList>
                 
            </div>

<div class="form-row" style="margin-bottom:0.2rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    Caste <span style="color:#e53935;"> </span>
                </label>
                      <asp:DropDownList ID="category" runat="server" AppendDataBoundItems="True" 
                                            ClientIDMode="Static" option="selected">
                                        </asp:DropDownList>
            </div>
            <%-- Remarks --%>
            <div class="form-row" style="margin-bottom:0.5rem;">
                <label style="display:block; font-size:0.8rem; font-weight:600; color:#444; margin-bottom:0.4rem;">
                    Remarks <span style="color:#e53935;"> </span>
                </label>
                <asp:TextBox ID="txtRemarks" runat="server" TextMode="MultiLine" Rows="2"
                    placeholder="Enter your remarks here..."
                    style="width:100%; border:1px solid #ccc; border-radius:6px; padding:8px 10px; font-size:0.9rem; color:#333; resize:vertical; box-sizing:border-box; font-family:inherit;" />
                
            </div>

            <%-- Message --%>
            <asp:Label ID="lblMsg" runat="server" style="display:block; font-size:0.85rem; font-weight:600; margin-bottom:1rem;"></asp:Label>

            <%-- Save Button --%>
            <div align="end" style="width:100%">
            <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" OnClientClick="return Validate();"
                style="width:25%; background:linear-gradient(135deg,#1a73e8,#0d47a1); color:#fff; border:none; border-radius:6px; padding:10px; font-size:0.95rem; font-weight:600; cursor:pointer; letter-spacing:0.3px;" />
<asp:Button ID="btnDelete" runat="server" Text="Delete"
                    OnClick="btnDelete_Click"
                    CausesValidation="false"
                    OnClientClick="return confirm('Are you sure you want to delete this enquiry?');"
                    style="flex:1; background:#dc3545; color:#fff; border:none; border-radius:6px; padding:10px; font-size:0.95rem; font-weight:600; cursor:pointer;width:25%;"
                />
                </div>
        </div>
    </div>

    <asp:HiddenField ID="cast" ClientIDMode="Static"  runat="server" />

    <asp:HiddenField ID="age" ClientIDMode="Static"  runat="server" />

    <asp:HiddenField ID="city" ClientIDMode="Static"  runat="server" />
    <asp:HiddenField ID="district" ClientIDMode="Static"  runat="server" />
    <asp:HiddenField ID="edu" ClientIDMode="Static"  runat="server" />
</form>
</body>
</html>
