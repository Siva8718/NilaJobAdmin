$aspxPath = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx'
$vbPath   = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx.vb'

# --- Fix ASPX ---
$aspx = Get-Content $aspxPath -Raw

$oldBtn = '<button type="button"
    class="nav-item test-nav-btn"
    onclick="openTestPopup();">
    <i class="fas fa-vial"></i>Map Employer
</button>

        <div>
            <a href="PostingJob.aspx" class="btn btn-secondary" style="margin-right: 10px;">Back to Jobs</a>
        </div>'

$newBtn = '<div style="display:flex; align-items:center; gap:10px;">
            <button type="button" id="btnOpenMapEmployer" class="btn btn-primary" onclick="openTestPopup();">Map Employer</button>
            <span id="lblAlreadyMapped" style="color:green; font-weight:bold; display:none;">Already Mapped Employer</span>
            <a href="PostingJob.aspx" class="btn btn-secondary">Back to Jobs</a>
        </div>'

$aspx = [regex]::Replace($aspx, [regex]::Escape($oldBtn), $newBtn, [System.Text.RegularExpressions.RegexOptions]::Singleline)
Set-Content $aspxPath $aspx -NoNewline
Write-Host "ASPX done"

# --- Fix VB: remove btnOpenMapEmployer.Enabled and lblAlreadyMapped.Visible lines ---
$vb = Get-Content $vbPath -Raw
$vb = $vb -replace '(?m)^\s*btnOpenMapEmployer\.Enabled = False\r?\n', ''
$vb = $vb -replace '(?m)^\s*lblAlreadyMapped\.Visible = True\r?\n', ''

# Replace the empmapped block to use JS instead
$oldVbBlock = 'If empmapped = "Yes" Then
            End If'
# Already removed the inner lines above, now clean up empty If block
$vb = [regex]::Replace($vb, 'If empmapped = "Yes" Then\s*End If', 
    'If empmapped = "Yes" Then
                ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), "ShowMapped", "document.getElementById(''btnOpenMapEmployer'').disabled=true; document.getElementById(''lblAlreadyMapped'').style.display=''inline'';", True)
            End If',
    [System.Text.RegularExpressions.RegexOptions]::Singleline)

Set-Content $vbPath $vb -NoNewline
Write-Host "VB done"
