$sqlcmd = 'C:\Program Files\Microsoft SQL Server\Client SDK\ODBC\170\Tools\Binn\SQLCMD.EXE'
$sqlFile = 'C:\Users\jenny\Desktop\projects\ERP\ztex_tables.sql'
$outFile = 'C:\Users\jenny\Desktop\projects\ERP\import-log.txt'

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = $sqlcmd
$psi.Arguments = '-S "(localdb)\MSSQLLocalDB" -d ZTEX -i "' + $sqlFile + '" -f 65001 -b'
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.UseShellExecute = $false

$proc = [System.Diagnostics.Process]::Start($psi)
$stdout = $proc.StandardOutput.ReadToEnd()
$stderr = $proc.StandardError.ReadToEnd()
$proc.WaitForExit()

$log = "EXIT: " + $proc.ExitCode + "`nSTDOUT:`n" + $stdout + "`nSTDERR:`n" + $stderr
$log | Out-File -FilePath $outFile -Encoding UTF8

Write-Host ("ExitCode: " + $proc.ExitCode)
$stderr -split "`n" | Select-Object -Last 20 | Write-Host
