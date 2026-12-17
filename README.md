# incident-runbooks

[![CI](https://github.com/cutterofstones/incident-runbooks/actions/workflows/ci.yml/badge.svg)](https://github.com/cutterofstones/incident-runbooks/actions/workflows/ci.yml)


Markdown **incident response templates** plus a worked backup-failure example.

Not executable production automation — process docs you can rehearse.

## When you’d use this

| Situation | What to open / run |
|-----------|--------------------|
| Live incident: need a calm checklist (declare → triage → communicate → resolve) | `templates/incident-response.md` |
| Backup/restore failed: decide restore vs wait vs escalate | `templates/backup-failure.md` |
| Practice / interview: walk a filled example end-to-end | `examples/worked-example-disk-full.md` |
| Sanity-check the repo still has required docs | PowerShell `Test-Path` … **or** `./scripts/check-runbooks.sh` |

Same habit as real ops: write the runbook before the pager goes off, then follow it under pressure.

## Requirements

- Any Markdown viewer (GitHub, VS Code, Notepad)
- Optional: **bash** (Git Bash / WSL) only if you want the check script

## Test it

### Windows PowerShell (no bash needed)

Open **PowerShell** (not Git Bash), go to the repo folder, then confirm the required files exist:

```powershell
cd $HOME\incident-runbooks

Test-Path .\templates\incident-response.md
Test-Path .\templates\backup-failure.md
Test-Path .\examples\worked-example-disk-full.md
```

Expect: `True` three times.

Then do the manual walkthrough below (open the Markdown files).

### Git Bash / Mac / Linux / WSL

Open a terminal that stays open (Start → **Git Bash** on Windows — don’t double‑click the `.sh` file):

```bash
cd ~/incident-runbooks
# or: cd /c/Users/Matt/incident-runbooks

./scripts/check-runbooks.sh
```

Expect: `All required runbooks present.`

### Manual walkthrough (all platforms)

1. Open `templates/incident-response.md`
2. Fill it using `examples/worked-example-disk-full.md` as a guide
3. Skim `templates/backup-failure.md` decision table

## Contents

| Path | Purpose |
|------|---------|
| `templates/incident-response.md` | General IR checklist |
| `templates/backup-failure.md` | Backup-specific decision tree |
| `examples/worked-example-disk-full.md` | Filled fictional example |
| `scripts/check-runbooks.sh` | Confirms required files exist |

## Author

Matthew Gray (`cutterofstones`) — built for learning and job applications.
