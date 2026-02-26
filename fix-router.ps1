$utf8 = New-Object System.Text.UTF8Encoding $false
$f = 'c:\Users\jenny\Desktop\projects\ERP\ztex-web\src\router\index.tsx'
$lines = [System.IO.File]::ReadAllLines($f, $utf8)

$out = [System.Collections.Generic.List[string]]::new()
foreach ($line in $lines) {
    $out.Add($line)
    # After the last sales lazy import, add purchase imports
    if ($line.TrimEnd() -eq "const XjdList = lazy(() => import('@/modules/sales/XjdList'))") {
        $out.Add('')
        $out.Add('// 采购模块')
        $out.Add("const CgsqList = lazy(() => import('@/modules/purchase/CgsqList'))")
        $out.Add("const GysbjList = lazy(() => import('@/modules/purchase/GysbjList'))")
        $out.Add("const PayreqList = lazy(() => import('@/modules/purchase/PayreqList'))")
    }
    # After the last sales route, add purchase routes
    if ($line.TrimEnd() -eq "      { path: 'sales/xjd', element: wrap(<XjdList />) },") {
        $out.Add("      // 采购模块")
        $out.Add("      { path: 'purchase/cgsq', element: wrap(<CgsqList />) },")
        $out.Add("      { path: 'purchase/gysbj', element: wrap(<GysbjList />) },")
        $out.Add("      { path: 'purchase/payreq', element: wrap(<PayreqList />) },")
    }
}

[System.IO.File]::WriteAllLines($f, $out.ToArray(), $utf8)
Write-Host "Done. Lines: $($out.Count)"
