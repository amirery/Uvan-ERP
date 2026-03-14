$bytes = [System.IO.File]::ReadAllBytes('C:\Users\jenny\Desktop\projects\ERP\ZTEXSource\Values.pas')
$text = [System.Text.Encoding]::GetEncoding('GB2312').GetString($bytes)
$lines = $text -split "`r?`n"
for ($i = 0; $i -lt $lines.Length; $i++) {
    if ($lines[$i] -match 'PostMc|HasRight|菜单|MenuRight|职务名|角色') {
        Write-Host ($i+1).ToString().PadLeft(5) ": " $lines[$i]
    }
}
