$repos = Get-Content repos.txt

foreach ($url in $repos) {
    Write-Host "`n>>> Cloning $url" -ForegroundColor Cyan
    git clone $url
}
