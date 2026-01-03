### Daily Tracker Instructions

Use these steps to add today's learning or project notes.

## 1) Open a PowerShell in the tracker folder
- Path: `C:\Users\anand43\daily_project_tracker`

## 2) Allow local scripts for this session (optional)
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

## 3) Create or open today’s entry
```powershell
.\add.ps1 -Open
```
- This creates `entries\YYYY-MM-DD.md` (if missing) and opens it.

## 4) Fill in the sections (example)
Copy/paste and edit:

```markdown
# 2026-01-02 — Today’s Learning

## Learning
- 

## Coding
- 

## Tools
- 

## Notes
- 
```

## Variations
- Custom title (useful for projects):
```powershell
.\add.ps1 -Title "Project: Portfolio Site" -Open
```
- Backfill a specific date:
```powershell
.\add.ps1 -Date 2026-01-01 -Title "Daily" -Open
```

## Optional: push to GitHub
```powershell
git add .
git commit -m "Add daily entry"
git push
```

## Create a learning summary table
- Generates `SUMMARY.md` with a table of everything under each day's `## Learning` section.
```powershell
.\summarize.ps1 -Open
```


