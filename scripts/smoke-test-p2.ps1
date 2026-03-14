$base = "http://localhost:5000"
$login = Invoke-RestMethod -Method POST -Uri "$base/api/auth/login" -ContentType "application/json" -Body '{"username":"admin","password":"admin"}'
$h = @{ Authorization = "Bearer $($login.accessToken)" }

$cl = Invoke-RestMethod -Uri "$base/api/customers" -Headers $h
Write-Host "CUSTOMERS  total=$($cl.total)"

$cs = Invoke-RestMethod -Uri "$base/api/customers/search?q=" -Headers $h
Write-Host "CUST SEARCH count=$($cs.Count)"

$pl = Invoke-RestMethod -Uri "$base/api/products" -Headers $h
Write-Host "PRODUCTS   total=$($pl.total)"

$el = Invoke-RestMethod -Uri "$base/api/employees" -Headers $h
Write-Host "EMPLOYEES  total=$($el.total)"

Write-Host "Phase 2 endpoints OK"
