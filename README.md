### Simple Daily Tracker

Keep it minimal: one command creates a dated Markdown file under `entries/`.

## Quick start (Windows PowerShell)
- Allow scripts for this session (optional):
  ```powershell
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
  ```
- Create/open today’s entry:
  ```powershell
  .\add.ps1 -Open
  ```
- Create a specific date with a custom title:
  ```powershell
  .\add.ps1 -Date 2026-01-02 -Title "Daily Notes" -Open
  ```

## What gets created
- `entries/YYYY-MM-DD.md`

Each file is a plain Markdown note. Edit sections however you like.

## Git (optional)
```powershell
git init
git add .
git commit -m "Add daily entry"
git remote add origin https://github.com/<you>/<repo>.git
git branch -M main
git push -u origin main
```


