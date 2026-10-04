$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx'
$lines = [System.IO.File]::ReadAllLines($path)

$newLines = @(
    '    <div class="page-header">',
    '        <h2 class="page-title">Job Details: <asp:Label ID="lblMainTitle" runat="server"></asp:Label></h2>',
    '        <div style="display:flex; align-items:center; gap:10px; margin-left:auto;">',
    '            <span id="lblAlreadyMapped" style="color:#dc3545; font-weight:bold; display:none;">Already Mapped Employer</span>',
    '            <button type="button" id="btnOpenMapEmployer" class="btn btn-primary" onclick="openTestPopup();">Map Employer</button>',
    '            <a href="PostingJob.aspx" class="btn btn-secondary">Back to Jobs</a>',
    '        </div>',
    '    </div>'
)

$result = $lines[0..588] + $newLines + $lines[599..($lines.Length-1)]
[System.IO.File]::WriteAllLines($path, $result)
Write-Host "Done"
