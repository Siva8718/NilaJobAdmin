$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx.vb'
$content = Get-Content $path -Raw

$old = @'
        If Not IsPostBack Then
            Dim jbid As String = Request.QueryString("jbid")
            If Not String.IsNullOrEmpty(jbid) Then
                LoadJobDetails(jbid)
                LoadTestEmployers()
            End If
        End If
'@

$new = @'
        If Not IsPostBack Then
            Dim jbid As String = Request.QueryString("jbid")
            If Not String.IsNullOrEmpty(jbid) Then
                LoadJobDetails(jbid)
                LoadTestEmployers()
            End If
            If Request.QueryString("empmapped") = "Yes" Then
                btnOpenMapEmployer.Enabled = False
                lblAlreadyMapped.Visible = True
            End If
        End If
'@

$content = [regex]::Replace($content, [regex]::Escape($old), $new, [System.Text.RegularExpressions.RegexOptions]::Singleline)
Set-Content $path $content -NoNewline
Write-Host "Done"
