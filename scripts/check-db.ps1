$sqlcmd = 'C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\170\Tools\Binn\SQLCMD.EXE'
$query = 'SELECT COUNT(*) AS TableCount FROM sys.tables; SELECT COUNT(*) AS ViewCount FROM sys.views; SELECT COUNT(*) AS ProcCount FROM sys.procedures'

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = $sqlcmd
$psi.Arguments = '-S "(localdb)\MSSQLLocalDB" -d ZTEX -Q "' + $query + '" -h -1'
$psi.RedirectStandardOutput = $true
$psi.UseShellExecute = $false

$proc = [System.Diagnostics.Process]::Start($psi)
$out = $proc.StandardOutput.ReadToEnd()
$proc.WaitForExit()
Write-Host $out
