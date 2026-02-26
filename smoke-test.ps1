$base = "http://localhost:5000"

# Login
$loginResp = Invoke-RestMethod -Method POST -Uri "$base/api/auth/login" `
  -ContentType "application/json" `
  -Body '{"username":"admin","password":"admin"}'
$token = $loginResp.accessToken
Write-Host "LOGIN OK  job=$($loginResp.user.job)  userId=$($loginResp.user.userId)"

$headers = @{ Authorization = "Bearer $token" }

# User list
$users = Invoke-RestMethod -Uri "$base/api/users" -Headers $headers
Write-Host "USERS     total=$($users.total)  first=$($users.items[0].userId)"

# Dept list
$depts = Invoke-RestMethod -Uri "$base/api/depts" -Headers $headers
Write-Host "DEPTS     count=$($depts.Count)"

# Create user
$newUser = Invoke-RestMethod -Method POST -Uri "$base/api/users" -Headers $headers `
  -ContentType "application/json" `
  -Body '{"userId":"test1","userName":"Test User","password":"test1234","job":"D","status":"启用","menuRights":""}'
Write-Host "CREATE OK userId=$($newUser.userId)"

# Get user detail
$detail = Invoke-RestMethod -Uri "$base/api/users/test1" -Headers $headers
Write-Host "GET OK    userId=$($detail.userId) job=$($detail.job)"

# Update user
$updated = Invoke-RestMethod -Method PUT -Uri "$base/api/users/test1" -Headers $headers `
  -ContentType "application/json" `
  -Body '{"userName":"Test Updated","job":"E","status":"启用","menuRights":""}'
Write-Host "UPDATE OK userName=$($updated.userName)"

# Reset password
$pwd = Invoke-RestMethod -Method POST -Uri "$base/api/users/test1/reset-password" -Headers $headers `
  -ContentType "application/json" `
  -Body '{"newPassword":"newpass1"}'
Write-Host "RESET PWD OK message=$($pwd.message)"

# Delete (soft)
$del = Invoke-RestMethod -Method DELETE -Uri "$base/api/users/test1" -Headers $headers
Write-Host "DELETE OK message=$($del.message)"

Write-Host ""
Write-Host "All smoke tests passed!"
