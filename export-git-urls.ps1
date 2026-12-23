$folders = Get-ChildItem -Directory
$repos = @()

foreach ($folder in $folders) {
    $gitDir = Join-Path $folder.FullName ".git"
    if (Test-Path $gitDir) {
        Push-Location $folder.FullName
        $url = git remote get-url origin
        Pop-Location

        if ($url) {
            Write-Host "$($folder.Name) -> $url" -ForegroundColor Cyan
            $repos += $url
        }
    }
}

$repos | Set-Content repos.txt
Write-Host "`nSaved $($repos.Count) repo URLs to repos.txt"
