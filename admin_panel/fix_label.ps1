$path = 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx'
$content = Get-Content $path -Raw
$content = $content.Replace('<asp:Label ID="Label1" runat="server"></asp:Label>', '<asp:Label ID="lblMainTitle" runat="server"></asp:Label>')
Set-Content $path $content -NoNewline
Write-Host "Done"
