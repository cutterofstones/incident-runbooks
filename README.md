# incident-runbooks

Markdown **incident response templates** plus a worked backup-failure example.

Not executable production automation — process docs you can rehearse.

## Test it

```bash
cd incident-runbooks
./scripts/check-runbooks.sh
```

Expect: `All required runbooks present.`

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

## Author

Matthew Gray (`cutterofstones`)
