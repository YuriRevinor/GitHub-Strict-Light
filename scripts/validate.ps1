#requires -Version 5.1
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$errors = New-Object System.Collections.Generic.List[string]

function Add-CheckError([string]$Message) {
    $errors.Add($Message)
}

function Strip-CssCommentsAndStrings([string]$Css) {
    $sb = New-Object System.Text.StringBuilder
    $i = 0
    $len = $Css.Length
    while ($i -lt $len) {
        $ch = $Css[$i]
        if ($ch -eq '/' -and ($i + 1) -lt $len -and $Css[$i + 1] -eq '*') {
            $end = $Css.IndexOf('*/', $i + 2)
            if ($end -lt 0) {
                return @{ UnclosedComment = $true; Cleaned = $sb.ToString() }
            }
            $i = $end + 2
            continue
        }
        if ($ch -eq '"' -or $ch -eq "'") {
            $quote = $ch
            $i++
            while ($i -lt $len) {
                if ($Css[$i] -eq '\' -and ($i + 1) -lt $len) {
                    $i += 2
                    continue
                }
                if ($Css[$i] -eq $quote) {
                    $i++
                    break
                }
                $i++
            }
            continue
        }
        [void]$sb.Append($ch)
        $i++
    }
    return @{ UnclosedComment = $false; Cleaned = $sb.ToString() }
}

function Test-CssSyntax([string]$Path, [string]$Label) {
    $content = [IO.File]::ReadAllText($Path, [Text.UTF8Encoding]::new($false))
    $parsed = Strip-CssCommentsAndStrings $content
    if ($parsed.UnclosedComment) {
        Add-CheckError "$Label : unclosed /* comment"
        return
    }
    $depth = 0
    foreach ($ch in $parsed.Cleaned.ToCharArray()) {
        if ($ch -eq '{') { $depth++ }
        elseif ($ch -eq '}') {
            $depth--
            if ($depth -lt 0) {
                Add-CheckError "$Label : unexpected closing brace '}'"
                return
            }
        }
    }
    if ($depth -ne 0) {
        Add-CheckError "$Label : unbalanced braces (remaining depth: $depth)"
    }
}

# 1. Validate manifest.json
$manifestPath = Join-Path $repoRoot 'manifest.json'
if (-not (Test-Path -LiteralPath $manifestPath)) {
    Add-CheckError 'Missing manifest.json'
} else {
    try {
        $manifest = Get-Content -LiteralPath $manifestPath -Raw -Encoding UTF8 | ConvertFrom-Json
        foreach ($field in @('name', 'version', 'minAppVersion', 'author')) {
            if (-not $manifest.PSObject.Properties[$field] -or [string]::IsNullOrWhiteSpace([string]$manifest.$field)) {
                Add-CheckError "manifest.json missing or empty required field: $field"
            }
        }
    } catch {
        Add-CheckError "manifest.json is not valid JSON: $($_.Exception.Message)"
    }
}

# 2. Validate every source CSS module
$srcFiles = Get-ChildItem -Path (Join-Path $repoRoot 'src') -Filter '*.css' -Recurse -File | Sort-Object FullName
foreach ($file in $srcFiles) {
    $rel = $file.FullName.Substring($repoRoot.Length + 1).Replace('\', '/')
    Test-CssSyntax -Path $file.FullName -Label $rel

    $raw = [IO.File]::ReadAllText($file.FullName, [Text.UTF8Encoding]::new($false))
    $stripped = (Strip-CssCommentsAndStrings $raw).Cleaned

    if ($stripped -match '\.theme-dark\b') {
        Add-CheckError "$rel : forbidden .theme-dark selector found (theme is Light Default only)"
    }

    if ($rel -like 'src/ui/*') {
        if ($stripped -match '\.(markdown-rendered|HyperMD-|callout)\b') {
            Add-CheckError "$rel : UI shell module must not contain Markdown/Callout selectors"
        }
    }
}

# 3. Validate root theme.css exists and matches fresh build
$themePath = Join-Path $repoRoot 'theme.css'
if (-not (Test-Path -LiteralPath $themePath)) {
    Add-CheckError 'Missing generated theme.css (run scripts/build.ps1)'
} else {
    Test-CssSyntax -Path $themePath -Label 'theme.css'

    $tempOut = Join-Path ([IO.Path]::GetTempPath()) ("obsidian-gh-theme-check-{0}.css" -f [Guid]::NewGuid().ToString('N'))
    try {
        & (Join-Path $PSScriptRoot 'build.ps1') -OutputPath $tempOut | Out-Null
        $actualText = [IO.File]::ReadAllText($themePath, [Text.UTF8Encoding]::new($false)).Replace("`r`n", "`n")
        $expectedText = [IO.File]::ReadAllText($tempOut, [Text.UTF8Encoding]::new($false)).Replace("`r`n", "`n")
        if ($actualText -ne $expectedText) {
            Add-CheckError 'theme.css is out of sync with src/ (re-run scripts/build.ps1)'
        }
    } finally {
        if (Test-Path -LiteralPath $tempOut) {
            Remove-Item -LiteralPath $tempOut -Force
        }
    }

    # 4. Validate all var(--gh-*) references are declared
    $themeRaw = [IO.File]::ReadAllText($themePath, [Text.UTF8Encoding]::new($false))
    $themeClean = (Strip-CssCommentsAndStrings $themeRaw).Cleaned
    $defined = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($m in [regex]::Matches($themeClean, '(--gh-[a-z0-9-]+)\s*:')) {
        [void]$defined.Add($m.Groups[1].Value)
    }
    $undefined = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($m in [regex]::Matches($themeClean, 'var\(\s*(--gh-[a-z0-9-]+)\b')) {
        $name = $m.Groups[1].Value
        if (-not $defined.Contains($name)) {
            [void]$undefined.Add($name)
        }
    }
    foreach ($u in ($undefined | Sort-Object)) {
        Add-CheckError "Undefined --gh-* CSS variable referenced: $u"
    }
}

if ($errors.Count -gt 0) {
    Write-Error ("Validation failed with {0} issue(s):`n- {1}" -f $errors.Count, ($errors -join "`n- "))
    exit 1
}

Write-Output ("Validation passed: {0} source modules, manifest.json, syntax, boundaries, and --gh-* tokens verified." -f $srcFiles.Count)
exit 0
