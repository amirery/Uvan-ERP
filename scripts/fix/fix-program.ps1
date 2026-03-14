$utf8 = New-Object System.Text.UTF8Encoding $false
$f = 'c:\Users\jenny\Desktop\projects\ERP\ztex-api\Program.cs'
$lines = [System.IO.File]::ReadAllLines($f, $utf8)

# Show line 53 (0-indexed: 52)
Write-Host "Line 53: $($lines[52])"

$out = [System.Collections.Generic.List[string]]::new()
foreach ($line in $lines) {
    # Fix corrupted line: the \n literals were inserted, creating a single long line
    # If the line contains the three new service registrations as literals, split them
    if ($line -match 'AddScoped<XjdService>.*AddScoped<CgsqService>') {
        # Split at the literal \n characters
        $parts = $line -split '\\n'
        foreach ($part in $parts) {
            if ($part.Trim() -ne '') {
                $out.Add($part)
            }
        }
    } else {
        $out.Add($line)
    }
}

# Now insert the 3 new lines after XjdService if not already present
$hasPayreq = $out | Where-Object { $_ -match 'AddScoped<PayreqService>' }
if (-not $hasPayreq) {
    $final = [System.Collections.Generic.List[string]]::new()
    foreach ($line in $out) {
        $final.Add($line)
        if ($line.TrimEnd() -eq 'builder.Services.AddScoped<XjdService>();') {
            $final.Add('builder.Services.AddScoped<CgsqService>();')
            $final.Add('builder.Services.AddScoped<GysbjService>();')
            $final.Add('builder.Services.AddScoped<PayreqService>();')
        }
    }
    $out = $final
}

[System.IO.File]::WriteAllLines($f, $out.ToArray(), $utf8)
Write-Host "Done. Total lines: $($out.Count)"
