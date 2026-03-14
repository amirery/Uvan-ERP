$utf8 = New-Object System.Text.UTF8Encoding $false
$base = 'c:\Users\jenny\Desktop\projects\ERP\ztex-web\src\api'

$files = @(
  "$base\salesContracts.ts",
  "$base\cgjght.ts",
  "$base\xsht.ts",
  "$base\xjd.ts"
)

foreach ($f in $files) {
  $c = [System.IO.File]::ReadAllText($f, $utf8)
  $c = $c.Replace("import api from './axios'", "import apiClient from './client'")
  $c = $c.Replace(" api.get<", " apiClient.get<")
  $c = $c.Replace(" api.post<", " apiClient.post<")
  $c = $c.Replace(" api.put<", " apiClient.put<")
  $c = $c.Replace(" api.delete(", " apiClient.delete(")
  # Remove /api/ prefix from route strings (template literals)
  $c = $c.Replace("`'/api/wxht/next-no'", "'/wxht/next-no'")
  $c = $c.Replace("`'/api/cgjght/next-no'", "'/cgjght/next-no'")
  $c = $c.Replace("`'/api/xsht/next-no'", "'/xsht/next-no'")
  $c = $c.Replace("`'/api/xjd/next-no'", "'/xjd/next-no'")
  $c = $c.Replace("'/api/wxht'", "'/wxht'")
  $c = $c.Replace("'/api/cgjght'", "'/cgjght'")
  $c = $c.Replace("'/api/xsht'", "'/xsht'")
  $c = $c.Replace("'/api/xjd'", "'/xjd'")
  $c = $c.Replace('`/api/wxht/', '`/wxht/')
  $c = $c.Replace('`/api/cgjght/', '`/cgjght/')
  $c = $c.Replace('`/api/xsht/', '`/xsht/')
  $c = $c.Replace('`/api/xjd/', '`/xjd/')
  [System.IO.File]::WriteAllText($f, $c, $utf8)
  Write-Host "Fixed: $f"
}
Write-Host "Done."
