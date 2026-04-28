$root = Split-Path -Parent $MyInvocation.MyCommand.Path

# 启动后端
Start-Process powershell -ArgumentList "-NoExit", "-Command", "
  `$env:PATH = 'C:\dotnet;C:\Program Files\dotnet;' + `$env:PATH;
  `$env:ASPNETCORE_ENVIRONMENT = 'Development';
  Set-Location '$root\ztex-api';
  dotnet run
" -WindowStyle Normal

# 启动前端
Start-Process powershell -ArgumentList "-NoExit", "-Command", "
  Set-Location '$root\ztex-web';
  npm run dev
" -WindowStyle Normal

Write-Host "Started: API http://localhost:5000  Web http://localhost:5174"
