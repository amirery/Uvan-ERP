$env:PATH = 'C:\Program Files\dotnet;' + $env:PATH
Set-Location 'C:\Users\jenny\Desktop\projects\ERP\ztex-api'

$psi = New-Object System.Diagnostics.ProcessStartInfo
$psi.FileName = 'C:\Program Files\dotnet\dotnet.exe'
$psi.Arguments = 'build'
$psi.WorkingDirectory = 'C:\Users\jenny\Desktop\projects\ERP\ztex-api'
$psi.RedirectStandardOutput = $true
$psi.RedirectStandardError = $true
$psi.UseShellExecute = $false
$psi.EnvironmentVariables['PATH'] = 'C:\Program Files\dotnet;' + $psi.EnvironmentVariables['PATH']

$proc = [System.Diagnostics.Process]::Start($psi)
$stdout = $proc.StandardOutput.ReadToEnd()
$stderr = $proc.StandardError.ReadToEnd()
$proc.WaitForExit()

Write-Host "ExitCode: $($proc.ExitCode)"
($stdout + $stderr) -split "`n" | Where-Object { $_ -match 'error|warning|Error|Warning' } | Select-Object -Last 30
