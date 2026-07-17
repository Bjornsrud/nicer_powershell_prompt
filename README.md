# Nicer PowerShell Prompt

A two-line PowerShell prompt that makes working in PowerShell a bit nicer, especially with long paths.


### Alternative 1 - `prompt.ps1`:

<img width="284" height="53" alt="Standard version" src="https://github.com/user-attachments/assets/dbf29541-0788-41f5-8c7c-5ae7cb5bfa90" />


### Alternative 2 - `prompt_alt.ps1`:

<img width="200" height="48" alt="Alternative version" src="https://github.com/user-attachments/assets/024d523b-2b78-4105-a0dd-a79f01670758" />

---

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

Append the contents of `prompt.ps1` (or `prompt_alt.ps1`) to the file.  
Then use **File → Save As** and ensure encoding is:

```
UTF-8 with BOM
```

3. If it does not exist:

```powershell
New-Item -ItemType Directory -Force -Path (Split-Path $PROFILE)
New-Item -ItemType File -Force -Path $PROFILE
notepad $PROFILE
```

Paste the contents of `prompt.ps1` (or `prompt_alt.ps1`).  
Then use **File → Save As** and ensure encoding is:

```
UTF-8 with BOM
```

4. Reload:

```powershell
. $PROFILE
```
5. 
If you get the following error when trying to run the script...:
```
. : File C:\Users\CKB78\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 cannot be loaded because running s
cripts is disabled on this system. For more information, see about_Execution_Policies at https:/go.microsoft.com/fwlink
/?LinkID=135170.
At line:1 char:3
+ . 'C:\Users\CKB78\Documents\WindowsPowerShell\Microsoft.PowerShell_pr ...
+   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : SecurityError: (:) [], PS
```

... you need to enable the loading of scripts for current user with this command:

```
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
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
UTF-8 with BOM
```

(Modern Notepad saves as UTF-8 by default.)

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
