# Fancy-ish PowerShell prompt by Bjornsrud

function prompt {
    $path = (Get-Location).Path
    $branch = git rev-parse --abbrev-ref HEAD 2>$null

    Write-Host ""

    Write-Host "📁 $path" -ForegroundColor Cyan -NoNewline

    if ($LASTEXITCODE -eq 0 -and $branch) {
        Write-Host "  ⎇ $branch" -ForegroundColor Yellow
    }
    else {
        Write-Host ""
    }

    return "› "
}
