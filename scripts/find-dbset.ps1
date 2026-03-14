$content = [System.IO.File]::ReadAllText(
    'C:\Users\jenny\Desktop\projects\ERP\ztex-api\Models\Generated\ZtexScaffoldContext.cs',
    [System.Text.Encoding]::UTF8)
$lines = $content -split "`n"
$lines | Where-Object { $_ -match '用户' } | ForEach-Object { $_.Trim() }
