#requires -Version 5.1
[CmdletBinding()]
param(
    [string]$OutputPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
if (-not $OutputPath) {
    $OutputPath = Join-Path $repoRoot 'theme.css'
}

$orderedSources = @(
    'src/00-header.css',
    'src/ui/tokens-light.css',
    'src/ui/components.css',
    'src/markdown/tokens.css',
    'src/markdown/base.css',
    'src/markdown/headings.css',
    'src/markdown/code.css',
    'src/markdown/lists-tables.css',
    'src/markdown/quotes-alerts.css',
    'src/markdown/obsidian-extensions.css'
)

# Check for any unlisted CSS files under src/
$srcDir = Join-Path $repoRoot 'src'
$actualFiles = Get-ChildItem -Path $srcDir -Filter '*.css' -Recurse -File |
    ForEach-Object { $_.FullName.Substring($repoRoot.Length + 1).Replace('\', '/') } |
    Sort-Object

$unlisted = $actualFiles | Where-Object { $orderedSources -notcontains $_ }
if ($unlisted) {
    throw "Unlisted CSS files found under src/: $($unlisted -join ', ')"
}

$chunks = New-Object System.Collections.Generic.List[string]
foreach ($relPath in $orderedSources) {
    $fullPath = Join-Path $repoRoot ($relPath.Replace('/', [IO.Path]::DirectorySeparatorChar))
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Missing source CSS file: $relPath"
    }
    $content = [IO.File]::ReadAllText($fullPath, [Text.UTF8Encoding]::new($false))
    $normalized = $content.Replace("`r`n", "`n").TrimEnd()
    $chunks.Add($normalized)
}

$finalCss = ($chunks -join "`n`n") + "`n"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[IO.File]::WriteAllText($OutputPath, $finalCss, $utf8NoBom)

$lineCount = ($finalCss -split "`n").Count - 1
$byteCount = $utf8NoBom.GetByteCount($finalCss)
Write-Output ("Built {0} from {1} modules ({2} lines, {3} bytes)." -f $OutputPath, $orderedSources.Count, $lineCount, $byteCount)
