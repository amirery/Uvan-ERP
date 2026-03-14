$dir = 'C:\Users\jenny\Desktop\projects\ERP\ztex-api\Models\Generated'
$files = Get-ChildItem $dir -Filter '*.cs'
foreach ($f in $files) {
    $content = [System.IO.File]::ReadAllText($f.FullName, [System.Text.Encoding]::UTF8)
    if ($content -match '用户表') {
        Write-Host "文件: $($f.Name)"
        Write-Host ($content.Substring(0, [Math]::Min(800, $content.Length)))
        break
    }
}
