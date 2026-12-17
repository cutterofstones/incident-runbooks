# Runbook: Backup job failed

## Symptoms
- Backup job status ≠ Success
- Low free disk on backup target
- Alerts from backup monitor

## Immediate checks
1. Read job status artefact / console result
2. Check free space on target volume
3. Confirm last successful backup timestamp
4. Check application logs around failure time

## Decision tree
| Finding | Action |
|---------|--------|
| Disk full / low | Free space or expand volume; re-run backup |
| Permissions / path error | Fix ACL/path; re-run |
| Corruption on restore test | Escalate; do not overwrite last good backup |
| Transient network | Retry once; if repeat, escalate network path |

## Restore validation (after fix)
- [ ] Backup job Success
- [ ] Free space above threshold
- [ ] Sample restore / checksum if available
- [ ] Alert cleared

## Escalate when
- Cannot free space safely
- Production data at risk
- Repeated failures after fix
