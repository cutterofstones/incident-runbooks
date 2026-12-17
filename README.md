# incident-runbooks

Markdown **incident response templates** plus a worked backup-failure example.

Not executable production automation — process docs you can rehearse.

## When you’d use this

| Situation | What to open / run |
|-----------|--------------------|
| Live incident: need a calm checklist (declare → triage → communicate → resolve) | `templates/incident-response.md` |
| Backup/restore failed: decide restore vs wait vs escalate | `templates/backup-failure.md` |
| Practice / interview: walk a filled example end-to-end | `examples/worked-example-disk-full.md` |
| Sanity-check the repo still has required docs | `./scripts/check-runbooks.sh` |

Same habit as real ops: write the runbook before the pager goes off, then follow it under pressure.

## Requirements

- Any Markdown viewer (GitHub, VS Code, Notepad)
- For the check script: **bash** (Git Bash / WSL on Windows, or Mac/Linux terminal)

## Test it

### Mac / Linux / Git Bash / WSL

```bash
cd incident-runbooks
./scripts/check-runbooks.sh
```

Expect: `All required runbooks present.`

### Windows (no bash)

Open the three Markdown files below and skim them — that is the real test. Optionally install [Git for Windows](https://git-scm.com/download/win) and run the check script from **Git Bash**.

### Manual walkthrough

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
