<%@ Page Language="VB" AutoEventWireup="false" CodeFile="Login.aspx.vb" Inherits="admin_panel_Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Login - Nila Jobs</title>
    <link href="admin_panel/Site.css" rel="stylesheet" />
    <!-- Add FontAwesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
</head>
<body>
    <form id="form1" runat="server" class="login-container">
        <div class="login-card">
            <h2>Nila Jobs Admin</h2>
            <p>Enter your credentials to access the panel</p>
            
            <asp:Panel ID="pnlError" runat="server" Visible="false" style="background: rgba(239, 68, 68, 0.1); border: 1px solid var(--danger); color: #FCA5A5; padding: 0.75rem; border-radius: 0.5rem; margin-bottom: 1.5rem; text-align: left; font-size: 0.9rem;">
                <asp:Literal ID="litErrorMsg" runat="server"></asp:Literal>
            </asp:Panel>

            <div class="form-group">
                <label for="txtUsername">Username</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="e.g. admin"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label for="txtPassword">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••"></asp:TextBox>
            </div>
            
            <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn" OnClick="btnLogin_Click" />
        </div>
    </form>
</body>
</html>
