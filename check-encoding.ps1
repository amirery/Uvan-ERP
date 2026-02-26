$filePath = 'C:\Users\jenny\Desktop\projects\ERP\ztex-api\Models\Generated\AmzSku.cs'
$bytes = [System.IO.File]::ReadAllBytes($filePath)

# 检查 BOM
$bom3 = ($bytes[0], $bytes[1], $bytes[2]) | ForEach-Object { $_.ToString('X2') }
Write-Host ('BOM bytes: ' + ($bom3 -join ' '))

# 尝试用 GBK 读取
$gbk = [System.Text.Encoding]::GetEncoding('GB2312')
$text = $gbk.GetString($bytes)
Write-Host "--- GBK 解码 ---"
$text.Substring(200, 300) | Write-Host
