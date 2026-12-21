# Leak-check report: ta-open-macro-datasets

Run: Sun Dec 20, 2026, 8:20 PM CT, before publication
Command: `scripts/leak_check.sh .`

```
Scanned 15 files under . with 15 patterns.
RESULT: ZERO hits
```

Exit code: 0

Scope: every file, including README, LICENSE, datapackage.json, explainers, CSVs, scripts, and strings from chart PNGs. Generic pre-publish scan covering private keys, API tokens, hardcoded secrets, local machine paths, consumer-provider email addresses, and phone numbers.
