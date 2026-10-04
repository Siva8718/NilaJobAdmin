$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx.vb'
$content = Get-Content $path -Raw

$old = 'Dim empmapped As String = Request.QueryString("empmapped")'

$new = 'Dim empmapped As String = Request.QueryString("empmapped")
            If empmapped = "Yes" Then
                btnOpenMapEmployer.Enabled = False
                lblAlreadyMapped.Visible = True
            End If'

$content = $content.Replace($old, $new)
Set-Content $path $content -NoNewline
Write-Host "Done"
