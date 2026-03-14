$file = 'c:\Users\jenny\Desktop\projects\ERP\ztex-api\Models\Generated\ZtexScaffoldContext.cs'
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
$lines = [System.IO.File]::ReadAllLines($file, $utf8NoBom)

# These are 1-based line numbers from our reads:
# Line 21530: entity.HasKey(e => e.姓名);  -> change to 编号
# Lines 12527-12529: HasNoKey block for 外销合同明细
# Lines 13637-13639: HasNoKey block for 客户询价单明细
# Lines 24140-24142: HasNoKey block for 购销合同明细

# Convert to 0-based index
# Fix 用户表 PK (line 21530 -> index 21529)
$lines[21529] = '            entity.HasKey(e => e.编号);'

# Fix 外销合同明细 (lines 12527-12529 -> index 12526-12528)
# 12527: "            entity"
# 12528: "                .HasNoKey()"
# 12529: "                .ToTable(`"外销合同明细`");"
$lines[12526] = '            entity.HasKey(e => e.Id);'
$lines[12527] = $lines[12528]  # copy the .ToTable() line up
$lines[12528] = ''              # blank out the old .ToTable() line

# Fix 客户询价单明细 (lines 13637-13639 -> index 13636-13638)
$lines[13636] = '            entity.HasKey(e => e.Id);'
$lines[13637] = $lines[13638]
$lines[13638] = ''

# Fix 购销合同明细 (lines 24140-24142 -> index 24139-24141)
$lines[24139] = '            entity.HasKey(e => e.Id);'
$lines[24140] = $lines[24141]
$lines[24141] = ''

[System.IO.File]::WriteAllLines($file, $lines, $utf8NoBom)
Write-Host "Done."
