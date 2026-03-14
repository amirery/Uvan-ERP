$bytes = [System.IO.File]::ReadAllBytes('C:\Users\jenny\Desktop\projects\ERP\ZTEXSource\Values.pas')
$text = [System.Text.Encoding]::GetEncoding('GB2312').GetString($bytes)
$lines = $text -split "`r?`n"
# Print lines 85-100 (around JobBH and role definitions)
Write-Host "=== Lines 80-120 (role/job definitions) ==="
for ($i = 79; $i -lt 125 -and $i -lt $lines.Length; $i++) {
    Write-Host ($i+1).ToString().PadLeft(5) ": " $lines[$i]
}
Write-Host ""
Write-Host "=== HasRight implementations ==="
for ($i = 155; $i -lt 220 -and $i -lt $lines.Length; $i++) {
    Write-Host ($i+1).ToString().PadLeft(5) ": " $lines[$i]
}
