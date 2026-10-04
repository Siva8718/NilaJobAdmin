$aspxPath = 'D:\GITHUB\admin.nilajobs.com\admin_panel\PostingJob.aspx'
$vbPath   = 'D:\GITHUB\admin.nilajobs.com\admin_panel\PostingJob.aspx.vb'
$sqlPath  = 'D:\GITHUB\Scripts\Admin\Proc_GetJobPosting.sql'

# --- ASPX: add Mobile and Email before Search field ---
$aspx = Get-Content $aspxPath -Raw
$old = @'
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Search</label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" style="width: 250px;" placeholder="Company, Job Title, Location..."></asp:TextBox>
        </div>
'@
$new = @'
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Mobile No</label>
            <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" style="width: 160px;" placeholder="Mobile No..."></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" style="width: 200px;" placeholder="Email..."></asp:TextBox>
        </div>
        <div style="display: flex; flex-direction: column;">
            <label style="font-size: 0.8rem; color: var(--text-secondary); margin-bottom: 0.2rem;">Search</label>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" style="width: 250px;" placeholder="Company, Job Title, Location..."></asp:TextBox>
        </div>
'@
$aspx = [regex]::Replace($aspx, [regex]::Escape($old), $new, [System.Text.RegularExpressions.RegexOptions]::Singleline)
Set-Content $aspxPath $aspx -NoNewline
Write-Host "ASPX done"

# --- VB: add Mobile/Email params in BindData and clear in btnClear_Click ---
$vb = Get-Content $vbPath -Raw

$vb = $vb.Replace(
'  sql1 = "Proc_GetJobPosting"
        Dim cmd2 As New SqlCommand(sql1, con1)
        cmd2.CommandType = CommandType.StoredProcedure
        cmd2.Parameters.AddWithValue("@Mobile", If(String.IsNullOrEmpty(txtMobile.Text), "", txtMobile.Text.Trim()))
        cmd2.Parameters.AddWithValue("@Email", If(String.IsNullOrEmpty(txtEmail.Text), "", txtEmail.Text.Trim()))
        cmd2.Parameters.AddWithValue("@search", If(String.IsNullOrEmpty(txtSearch.Text), "", txtSearch.Text.Trim()))
        Dim da As New SqlDataAdapter(cmd2)
        Dim dt As New DataTable()
        da.Fill(dt)',
'  sql1 = "Proc_GetJobPosting"
        Dim cmd2 As New SqlCommand(sql1, con1)
        cmd2.CommandType = CommandType.StoredProcedure
        cmd2.Parameters.AddWithValue("@Fromdate", If(String.IsNullOrEmpty(txtFromDate.Text), DBNull.Value, CObj(CDate(txtFromDate.Text))))
        cmd2.Parameters.AddWithValue("@Todate", If(String.IsNullOrEmpty(txtToDate.Text), DBNull.Value, CObj(CDate(txtToDate.Text))))
        cmd2.Parameters.AddWithValue("@Mobile", If(String.IsNullOrEmpty(txtMobile.Text), "", txtMobile.Text.Trim()))
        cmd2.Parameters.AddWithValue("@Email", If(String.IsNullOrEmpty(txtEmail.Text), "", txtEmail.Text.Trim()))
        cmd2.Parameters.AddWithValue("@search", If(String.IsNullOrEmpty(txtSearch.Text), "", txtSearch.Text.Trim()))
        Dim da As New SqlDataAdapter(cmd2)
        Dim dt As New DataTable()
        da.Fill(dt)')

$vb = $vb.Replace(
'        txtMobile.Text = ""
        txtEmail.Text = ""
        txtSearch.Text = ""',
'        txtFromDate.Text = ""
        txtToDate.Text = ""
        txtMobile.Text = ""
        txtEmail.Text = ""
        txtSearch.Text = ""')

Set-Content $vbPath $vb -NoNewline
Write-Host "VB done"

# --- SQL: restore date params and add Mobile/Email ---
$newSql = @'
CREATE OR ALTER Proc [dbo].[Proc_GetJobPosting] 
(
@Fromdate datetime = null,
@Todate datetime = null,
@Mobile varchar(20) = '',
@Email varchar(100) = '',
@search varchar(100) = ''
) 
As
begin 
if @Fromdate is null
    set @Fromdate = '01/01/2000'
if @Todate is null
    set @Todate = '12/31/9999'

select a.Jobid id, 'NJP'+FORMAT(Jobid, '00000') JOBID, Compname, JobTitle, EmpType, a.Industry, a.Dept, Joblocation, District, Taluk,
convert(Varchar,a.EnteredOn,103) EnteredOn, Salarymin, Salarymax,
CASE WHEN ISNULL(a.employer_code, '') <> '' THEN 'Yes' ELSE 'No' END AS EmpMapped
from Emp_Jobposting a    
where  
    convert(Date, a.Enteredon) between @Fromdate and @Todate
    AND (@Mobile = '' OR a.Mobile like '%' + @Mobile + '%')
    AND (@Email = '' OR a.email like '%' + @Email + '%')
    AND (@search = '' OR a.Compname like '%' + @search + '%' OR a.JobTitle like '%' + @search + '%' OR a.Joblocation like '%' + @search + '%')
order by Jobid desc

end  
'@
Set-Content $sqlPath $newSql -NoNewline
Write-Host "SQL done"
