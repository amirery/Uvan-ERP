$dotnetEf = 'C:\Users\jenny\.dotnet\tools\dotnet-ef.exe'
$projDir = 'C:\Users\jenny\Desktop\projects\ERP\ztex-api'
$connStr = 'Server=(localdb)\MSSQLLocalDB;Database=ZTEX;Integrated Security=True;TrustServerCertificate=True'

Write-Host "开始 EF Core Scaffold..." -ForegroundColor Cyan

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = $dotnetEf
# 让 dotnet-ef 能找到 dotnet.exe
$psi.EnvironmentVariables['PATH'] = 'C:\Program Files\dotnet;' + $psi.EnvironmentVariables['PATH']
$psi.Arguments = 'dbcontext scaffold "' + $connStr + '" Microsoft.EntityFrameworkCore.SqlServer --output-dir Models/Generated --context ZtexScaffoldContext --no-onconfiguring --force --project "' + $projDir + '"'
$psi.WorkingDirectory = $projDir
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.UseShellExecute = $false

$proc = [System.Diagnostics.Process]::Start($psi)
$stdout = $proc.StandardOutput.ReadToEnd()
$stderr = $proc.StandardError.ReadToEnd()
$proc.WaitForExit()

Write-Host ("ExitCode: " + $proc.ExitCode)
Write-Host $stdout
if ($proc.ExitCode -ne 0) {
    Write-Host "错误信息:" -ForegroundColor Red
    Write-Host $stderr
}
