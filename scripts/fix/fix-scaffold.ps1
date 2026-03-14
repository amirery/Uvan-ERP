$file = 'c:\Users\jenny\Desktop\projects\ERP\ztex-api\Models\Generated\ZtexScaffoldContext.cs'
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$content = [System.IO.File]::ReadAllText($file, $utf8NoBom)

# The broken line has literal \n (backslash + n) instead of real newlines.
# Match the pattern: modelBuilder.Entity<...>(entity =>\n        {\n            entity.HasKey(e => e.Id);\n            entity.ToTable("...");
# Replace with proper multi-line version.
$pattern = '(modelBuilder\.Entity<[^>]+>\(entity =>\)\\n        \{\\n            entity\.HasKey\(e => e\.Id\);\\n            entity\.ToTable\("([^"]+)"\);)'
$replacement = 'modelBuilder.Entity<$2>(entity =>' + "`r`n" + '        {' + "`r`n" + '            entity.HasKey(e => e.Id);' + "`r`n" + '            entity.ToTable("$2");'

# Actually, match the broken line more simply by looking for the literal \n chars
# The broken line looks like: modelBuilder.Entity<GARBLED>(entity =>\n        {\n ...
# Use a simpler replacement: find lines with literal \n and fix them

$lines = $content -split "`r?`n"
$fixed = @()
foreach ($line in $lines) {
    if ($line -match '\\n\s+\{\\n\s+entity\.HasKey') {
        # This is the broken line - split it properly
        $newLine = $line -replace '\\n', "`r`n"
        $fixed += $newLine
    } else {
        $fixed += $line
    }
}

$fixedContent = $fixed -join "`r`n"
[System.IO.File]::WriteAllText($file, $fixedContent, $utf8NoBom)
Write-Host "Fixed. Line count was $($lines.Count), now $($fixed.Count)"
