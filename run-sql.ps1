param([string]$sqlFile)
$sqlcmd = 'C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\170\Tools\Binn\SQLCMD.EXE'

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = $sqlcmd
$psi.Arguments = '-S "(localdb)\MSSQLLocalDB" -d ZTEX -i "' + $sqlFile + '" -f 65001'
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.UseShellExecute = $false

$proc = [System.Diagnostics.Process]::Start($psi)
$out = $proc.StandardOutput.ReadToEnd()
$err = $proc.StandardError.ReadToEnd()
$proc.WaitForExit()

Write-Host $out
if ($err) { Write-Host "ERRORS: $err" -ForegroundColor Yellow }
