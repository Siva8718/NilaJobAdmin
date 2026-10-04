$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx'
$content = Get-Content $path -Raw

$old = @'
        <button type="button"
    class="nav-item test-nav-btn"
    onclick="openTestPopup();">
    <i class="fas fa-vial"></i>Map Employer
</button>

        <div>
            <a href="PostingJob.aspx" class="btn btn-secondary" style="margin-right: 10px;">Back to Jobs</a>
        </div>
'@

$new = @'
        <div style="display:flex; align-items:center; gap:10px;">
            <asp:Button ID="btnOpenMapEmployer" runat="server" Text="Map Employer" CssClass="btn btn-primary" OnClientClick="openTestPopup(); return false;" />
            <asp:Label ID="lblAlreadyMapped" runat="server" Text="Already Mapped Employer" ForeColor="Green" Font-Bold="true" Visible="false" />
            <a href="PostingJob.aspx" class="btn btn-secondary">Back to Jobs</a>
        </div>
'@

$content = [regex]::Replace($content, [regex]::Escape($old), $new, [System.Text.RegularExpressions.RegexOptions]::Singleline)
Set-Content $path $content -NoNewline
Write-Host "Done"
