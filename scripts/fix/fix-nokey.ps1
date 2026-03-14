$file = 'c:\Users\jenny\Desktop\projects\ERP\ztex-api\Models\Generated\ZtexScaffoldContext.cs'
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$lines = [System.IO.File]::ReadAllLines($file, $utf8NoBom)

# These 12 line numbers (1-based) have HasKey(Id) incorrectly applied
# to tables that don't have an Id property in their model
$badLines = @(1486, 1534, 1598, 1753, 4047, 4076, 4424, 4972, 5230, 5239, 15615, 21663)

foreach ($lineNo in $badLines) {
    $idx = $lineNo - 1   # convert to 0-based
    if ($lines[$idx] -match 'entity\.HasKey\(e => e\.Id\)') {
        $lines[$idx] = '            entity.HasNoKey();'
        Write-Host "Fixed line $lineNo"
    } else {
        Write-Host "WARNING: line $lineNo did not match: $($lines[$idx])"
    }
}

[System.IO.File]::WriteAllLines($file, $lines, $utf8NoBom)
Write-Host "Done."
