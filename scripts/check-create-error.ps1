$base = "http://localhost:5000"

# Login
$loginResp = Invoke-RestMethod -Method POST -Uri "$base/api/auth/login" `
  -ContentType "application/json" `
  -Body '{"username":"admin","password":"admin"}'
$token = $loginResp.accessToken
$headers = @{ Authorization = "Bearer $token" }

# Try create and catch full error
try {
    $newUser = Invoke-RestMethod -Method POST -Uri "$base/api/users" -Headers $headers `
      -ContentType "application/json" `
      -Body '{"userId":"test1","userName":"TestUser","password":"test1234","job":"D","status":"Enable","menuRights":""}'
    Write-Host "CREATE OK: $($newUser | ConvertTo-Json)"
} catch {
    $resp = $_.Exception.Response
    if ($resp) {
        $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
        $body = $reader.ReadToEnd()
        Write-Host "ERROR STATUS: $($resp.StatusCode)"
        Write-Host "ERROR BODY: $body"
    } else {
        Write-Host "Exception: $($_.Exception.Message)"
    }
}
