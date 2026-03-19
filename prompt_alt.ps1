# Nicer PowerShell prompt by Bjornsrud, alternative version 

function prompt {
    $path = (Get-Location).Path
    $branch = git rev-parse --abbrev-ref HEAD 2>$null

    Write-Host ""

    Write-Host "📁 $path" -ForegroundColor Cyan

    if ($LASTEXITCODE -eq 0 -and $branch) {
        Write-Host -NoNewline "⎇ " -ForegroundColor Yellow
        Write-Host -NoNewline "[" -ForegroundColor White
        Write-Host -NoNewline "$branch" -ForegroundColor Yellow
        Write-Host -NoNewline "] "
        return "› "
    }

    return "› "
}
