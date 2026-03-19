# Nicer PowerShell Prompt

A two-line PowerShell prompt that makes working in PowerShell a bit nicer when working with long paths.

<img width="284" height="53" alt="Screenshot" src="https://github.com/user-attachments/assets/dbf29541-0788-41f5-8c7c-5ae7cb5bfa90" />

## Setup

### Add to your PowerShell profile

1. Check if you already have a profile:

```powershell
Test-Path $PROFILE
```

2. If it exists, open in Notepad (recommended for encoding control):

```powershell
notepad $PROFILE
```

Append the contents of `prompt.ps1` to the file.  
Then use **File → Save As** and ensure encoding is:

```
UTF-8
```

3. If it does not exist:

```powershell
New-Item -ItemType File -Path $PROFILE
notepad $PROFILE
```

Paste the contents of `prompt.ps1`.  
Then use **File → Save As** and ensure encoding is:

```
UTF-8
```

4. Reload:

```powershell
. $PROFILE
```

---

## Troubleshooting Unicode issues

If symbols like `▶`, `⎇`, or `📁` appear as garbage (e.g. `â–¶`):

### 1. Ensure UTF-8 with BOM

Open your profile with Notepad:

```powershell
notepad $PROFILE
```

Then use **File → Save As** and verify encoding:

```
UTF-8
```

(Modern Notepad saves as UTF-8 with BOM by default.)

---

### 2. Fix encoding

```powershell
[System.IO.File]::WriteAllText($PROFILE, (Get-Content $PROFILE -Raw), (New-Object System.Text.UTF8Encoding($true)))
```

---

### 3. Set console encoding

```powershell
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
```

---

### 4. Reload profile

```powershell
. $PROFILE
```

---

## License

MIT (or whatever you prefer)
