$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx'
$lines = [System.IO.File]::ReadAllLines($path)

# Lines 583-591 (0-indexed) are the old button + Back to Jobs div
# Replace lines 583..591 with new content
$newLines = @(
    '        <div style="display:flex; align-items:center; gap:10px;">',
    '            <button type="button" id="btnOpenMapEmployer" class="btn btn-primary" onclick="openTestPopup();">Map Employer</button>',
    '            <span id="lblAlreadyMapped" style="color:green; font-weight:bold; display:none;">Already Mapped Employer</span>',
    '            <a href="PostingJob.aspx" class="btn btn-secondary">Back to Jobs</a>',
    '        </div>'
)

$result = $lines[0..582] + $newLines + $lines[592..($lines.Length-1)]
[System.IO.File]::WriteAllLines($path, $result)
Write-Host "Done. Total lines: $($result.Length)"
