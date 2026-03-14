$utf8 = New-Object System.Text.UTF8Encoding $false
$f = 'C:\Users\jenny\.claude\projects\c--Users-jenny-Desktop-projects-ERP\memory\MEMORY.md'
$lines = [System.IO.File]::ReadAllLines($f, $utf8)

$out = [System.Collections.Generic.List[string]]::new()
$inserted = $false
foreach ($line in $lines) {
    if (-not $inserted -and $line -match '^## ') {
        # Check if this is the Bug section
        $trimmed = $line.Trim()
        if ($trimmed.StartsWith('## ') -and $trimmed.Length -gt 3 -and -not $trimmed.Contains('Phase') -and -not $trimmed.Contains('Context')) {
            if ($trimmed -notmatch 'Phase [0-9]' -and $trimmed -notmatch 'Context' -and $trimmed -notmatch 'ERP') {
                $out.Add('')
                $out.Add('### Phase 4 - 采购管理')
                $out.Add('- `CgsqService.cs` + `CgsqController.cs`: 采购申请 CRUD, PK=Uuid(Guid), /api/cgsq')
                $out.Add('- `GysbjService.cs` + `GysbjController.cs`: 供应商报价 CRUD, prefix "GYS", /api/gysbj')
                $out.Add('- `PayreqService.cs` + `PayreqController.cs`: 付款申请单 CRUD, prefix "FKS", /api/payreq')
                $out.Add('- Frontend: src/api/cgsq.ts, gysbj.ts, payreq.ts; purchase/CgsqList/Edit, GysbjList/Edit, PayreqList/Edit')
                $out.Add('- Routes: /purchase/cgsq, /purchase/gysbj, /purchase/payreq')
                $out.Add('- Note: 采购申请表 PK is Uuid (string not sequential); 付款申请单 has no detail table')
                $out.Add('')
                $inserted = $true
            }
        }
    }
    $out.Add($line)
}

[System.IO.File]::WriteAllLines($f, $out.ToArray(), $utf8)
Write-Host "Done. Lines: $($out.Count), Inserted: $inserted"
