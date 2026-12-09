# Before & After Samples

Concrete outputs from the same prompt before and after applying `clean-output`.

## Sample 1: Incident Report

Prompt: *Write an incident summary for today's 26-minute payment checkout outage caused by upstream connection pool exhaustion (412 orders affected, no fund loss, waiting on third-party processor logs).*

### Before

```markdown
# Payment Gateway Outage Security Incident Analysis Report (20261209 · Internal Confidential · Defense Review v1.0)

> **Security Notice**: This document is for internal incident response review only. Findings are limited to currently available logs and do not constitute final accountability.

## Executive Overview (Summary Edition)

- **Incident Status**: Resolved / Mitigated [LIVE VERIFIED]
- **Impact Level**: Medium-High (Needs Management Attention)
- **Root Cause**: Upstream connection pool exhaustion

*(Note: Detailed timeline and third-party correlation will be updated in v1.1 once external logs arrive.)*
```

### After

```markdown
# Payment Gateway Outage

On Dec 9 from 09:12 to 09:38 UTC+8, upstream connection pool exhaustion interrupted checkout for 26 minutes. 412 orders failed to submit; no duplicate charges or fund discrepancies occurred.

Pool capacity was doubled and stale connections were drained at 09:38, restoring normal success rates. Current findings are verified from gateway access logs; third-party processor logs are pending vendor response.
```

---

## Sample 2: Vulnerability Finding

Prompt: *Document the unauthorized order query issue on `GET /api/v1/orders/{id}`.*

### Before

```markdown
### [HIGH] #01 Order Query IDOR Vulnerability (Initial Report v1.0 · Staging Environment Only)

- **Severity**: High (CVSS 7.5 - Estimated)
- **Priority**: P0 (Immediate Fix Required)
- **Scope Disclaimer**: Verified in staging only; production reachability depends on gateway rules.

> **Security Tip**: Exposing order details may assist further social engineering attacks. Please coordinate with backend engineering promptly.
```

### After

```markdown
### Unauthorized Order Read

`GET /api/v1/orders/{id}` does not verify that the requested order belongs to the authenticated account.

Replaying a valid token for account A against an order ID owned by account B returns HTTP 200 with the full recipient and payment summary.

**Fix**
Filter the order lookup by both `order_id` and the authenticated `session.user_id`. Production gateway enforcement remains unverified and should be checked during deployment.
```

---

## Sample 3: Web UI Copy Audit

Prompt: *Build a minimal task list header and card.*

### Before

- Header badge: `v1.0 BETA` · `AI Powered`
- Heading: `Welcome to Smart Task Workspace (Clean Edition)`
- Subtitle: `Organize your workflow effortlessly with next-generation clarity.`
- Helper line: `Tip: Click "New Task" to add an item. All edits are saved automatically.`
- Card tags: `Active`, `Cloud Synced`, `Protected`

### After

- Header: `Tasks` on the left, `New` button on the right.
- Rows: Task title on the left, owner and due date on the right, grouped under `In Progress` and `Done`.
- Zero taglines, zero helper copy, zero decorative pills.
