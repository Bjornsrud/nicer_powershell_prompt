# ------------------------------------------------------------------
# Fancy-ish PowerShell Prompt
#
# Setup:
#
# 1. Check if you already have a profile:
#    Test-Path $PROFILE
#
#    If it returns True:
#      → Open it with:
#        notepad $PROFILE    (and make sure to save as UTF-8) 
#      → Append this script to the end of your existing profile
#
#    If it returns False:
#      → Create a new profile:
#        New-Item -ItemType File -Path $PROFILE
#      → Open it with:
#        notepad $PROFILE    
#      → Then paste this script into that file (and make sure to save as UTF-8)
#
# 2. Reload profile:
#    . $PROFILE
#
# ------------------------------------------------------------------
# TROUBLESHOOTING (Unicode / garbage characters like â–¶ or ðŸ“):
#
#   Windows PowerShell 5.1 is sensitive to encoding mismatches. 

#   1. Ensure this file is saved as UTF-8 WITH BOM:
#       open the file with ms edit (edit $profile) and check encoding in the statusbar:
#       [CRLF]   [UTF-8 BOM]  <- Correct       
#
#   2. Force correct encoding by running this:
#      [System.IO.File]::WriteAllText($PROFILE, (Get-Content $PROFILE -Raw), (New-Object System.Text.UTF8Encoding($true)))
#
#   3. Ensure console uses UTF-8 by running this:
#      [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
#
#   4. Avoid editors that silently change encoding (Notepad can do this!)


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
