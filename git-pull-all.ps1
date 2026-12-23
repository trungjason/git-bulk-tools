<#
.SYNOPSIS
  List all git repositories under a root folder and run git pull in each.

.PARAMETER RootPath
  Directory to search. Defaults to the folder containing this script.

.EXAMPLE
  .\git-pull-all.ps1
  .\git-pull-all.ps1 -RootPath D:\HDWEBSOFT\Convoso
#>

param(
    [string]$RootPath = $PSScriptRoot
)

function Get-GitRepositories {
    param([string]$Path)

    $repos = [System.Collections.Generic.List[string]]::new()

    function Search-Repos([string]$Dir) {
        if (Test-Path (Join-Path $Dir ".git")) {
            [void]$repos.Add($Dir)
            return
        }

        Get-ChildItem -Path $Dir -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object {
            if ($_.Name -eq ".git") { return }
            Search-Repos $_.FullName
        }
    }

    Search-Repos $Path
    return ,$repos.ToArray() | Sort-Object
}

$RootPath = (Resolve-Path $RootPath).Path
$repos = Get-GitRepositories -Path $RootPath

if ($repos.Count -eq 0) {
    Write-Host "No git repositories found under $RootPath" -ForegroundColor Yellow
    exit 0
}

Write-Host "Found $($repos.Count) git repositories under $RootPath`n" -ForegroundColor Cyan
$repos | ForEach-Object { Write-Host "  $_" }

Write-Host "`n--- Pulling ---`n" -ForegroundColor Cyan

$failed = @()

foreach ($repo in $repos) {
    Write-Host "[$repo]" -ForegroundColor Green
    Push-Location $repo
    try {
        git pull
        if ($LASTEXITCODE -ne 0) {
            $failed += $repo
        }
    }
    catch {
        Write-Host "Error: $_" -ForegroundColor Red
        $failed += $repo
    }
    finally {
        Pop-Location
    }
    Write-Host ""
}

if ($failed.Count -gt 0) {
    Write-Host "Failed to pull $($failed.Count) repositor$(if ($failed.Count -eq 1) { 'y' } else { 'ies' }):" -ForegroundColor Red
    $failed | ForEach-Object { Write-Host "  $_" -ForegroundColor Red }
    exit 1
}

Write-Host "All repositories pulled successfully." -ForegroundColor Green
