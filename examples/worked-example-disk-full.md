# Worked example: nightly backup failed (disk full)

**Fictional lab scenario** for practising the templates — not a real outage write-up from an employer.

## Detect
- 01:01 UTC — monitoring flagged `nightly-db-backup` result = Failed

## Triage
- Impact: no fresh backup; app still up
- Recent change: none known
- Commander: on-call ops

## Diagnose
- Status JSON: `freeSpaceGb: 1.2`, result Failed
- App log: `ERROR Backup job failed: insufficient disk space`

## Mitigate
1. Cleared old artefacts on volume D:
2. Free space → 42 GB
3. Re-ran backup → Success
4. Confirmed alert cleared

## Follow-up
- Add disk threshold alert at 10 GB
- Document retention cleanup in SOP
