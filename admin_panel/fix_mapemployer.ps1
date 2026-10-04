$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx.vb'
$content = Get-Content $path -Raw
$old = "ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), `"MapSuccess, alert('Employer Mapped Successfully'); window.location='PostingJob.aspx';, True)"
$new = "ScriptManager.RegisterStartupScript(Me.Page, Me.GetType(), `"MapSuccess`", `"alert('Employer Mapped Successfully'); window.location='PostingJob.aspx';`", True)"
$content = $content.Replace($old, $new)
Set-Content $path $content -NoNewline
Write-Host "Done"
