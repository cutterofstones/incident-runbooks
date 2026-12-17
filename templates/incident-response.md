# Incident response runbook (template)

## 1. Detect
- [ ] Alert / symptom recorded (time, source, severity)
- [ ] Who is incident commander?
- [ ] Communications channel opened

**Alert text / screenshot notes:**


## 2. Triage
- [ ] Scope: one host / one tenant / regional / global?
- [ ] Customer impact? (Y/N — details)
- [ ] Recent changes? (deploy, config, infra)

**Working theory:**


## 3. Diagnose
Checklist (adapt per service):
- [ ] Dashboards / health endpoints
- [ ] Application / error logs (last 30–60 min)
- [ ] Dependencies (DB, disk, upstream API)
- [ ] Capacity (disk, memory, connections)

**Evidence collected:**


## 4. Mitigate / restore
- [ ] Immediate mitigation (rollback, scale, failover, restore)
- [ ] Verify service healthy
- [ ] Confirm monitoring quiet / green

**Actions taken:**


## 5. Close & follow-up
- [ ] Timeline written
- [ ] Root cause (or “still investigating”)
- [ ] Action items owners + due dates
- [ ] Blameless notes for next time

**Post-incident link:**
