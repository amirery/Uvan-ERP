$env:PATH = 'C:\Program Files\dotnet;' + $env:PATH
Set-Location 'C:\Users\jenny\Desktop\projects\ERP\ztex-api'

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = 'C:\Program Files\dotnet\dotnet.exe'
$psi.Arguments = 'run'
$psi.WorkingDirectory = 'C:\Users\jenny\Desktop\projects\ERP\ztex-api'
$psi.UseShellExecute = $false
$psi.EnvironmentVariables['PATH'] = 'C:\Program Files\dotnet;' + $psi.EnvironmentVariables['PATH']
$psi.EnvironmentVariables['ASPNETCORE_ENVIRONMENT'] = 'Development'

$proc = [System.Diagnostics.Process]::Start($psi)
Write-Host "API 启动中... PID: $($proc.Id)"
Write-Host "访问地址: http://localhost:5000/swagger"
$proc.WaitForExit()
