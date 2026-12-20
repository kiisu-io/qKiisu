# Writes an NSIS header with version defines derived from the latest git tag.
# Called at compile time from installer_windows.nsi via !system.
#   VERSION     - display version: tag without a non-numeric prefix (kiisu-1.3.3-rc1 -> 1.3.3-rc1)
#   VERSION_NUM - exactly four numeric parts for VIProductVersion (kiisu-1.3.3-rc1 -> 1.3.3.0)
param([Parameter(Mandatory = $true)][string]$Out)

$tag = git describe --tags --abbrev=0 2>$null
if (-not $tag) { $tag = 'unknown' }

if ($tag -match '\d+(\.\d+)*') {
    $display = $tag.Substring($tag.IndexOf($Matches[0]))
    $parts = @($Matches[0].Split('.') | Select-Object -First 4)
} else {
    $display = $tag
    $parts = @()
}
while ($parts.Count -lt 4) { $parts += '0' }

Set-Content -Path $Out -Encoding Ascii -Value @(
    "!define VERSION `"$display`""
    "!define VERSION_NUM `"$($parts -join '.')`""
)
