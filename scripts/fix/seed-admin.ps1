$sqlcmd = 'C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\170\Tools\Binn\SQLCMD.EXE'

# 插入测试管理员（密码 admin 的 MD5: 21232f297a57a5a743894a0e4a801fc3）
$sql = @"
USE ZTEX;
-- 先检查用户表结构（取前几列名）
SELECT TOP 1 * FROM 用户表;
"@

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = $sqlcmd
$psi.Arguments = '-S "(localdb)\MSSQLLocalDB" -d ZTEX -Q "SELECT TOP 1 COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME=N'"'"'用户表'"'"' ORDER BY ORDINAL_POSITION" -f 65001'
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.UseShellExecute = $false

$proc = [System.Diagnostics.Process]::Start($psi)
$out = $proc.StandardOutput.ReadToEnd()
$proc.WaitForExit()
Write-Host "用户表第一列: $out"

# 查询用户表所有列
$psi2 = New-Object System.Diagnostics.ProcessStartInfo
$psi2.FileName = $sqlcmd
$psi2.Arguments = '-S "(localdb)\MSSQLLocalDB" -d ZTEX -Q "SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME=N'"'"'用户表'"'"' ORDER BY ORDINAL_POSITION" -h -1 -f 65001'
$psi2.RedirectStandardOutput = $true
$psi2.UseShellExecute = $false

$proc2 = [System.Diagnostics.Process]::Start($psi2)
$cols = $proc2.StandardOutput.ReadToEnd()
$proc2.WaitForExit()
Write-Host "用户表列清单:"
Write-Host $cols
