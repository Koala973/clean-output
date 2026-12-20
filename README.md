# Clean Output

<p>
  <a href="README.md">English</a> ·
  <a href="README_ZH.md">简体中文</a>
</p>

A cross-platform Agent Skill that keeps AI-generated web interfaces, incident reports, security assessments, formal docs, and code replies as clean and direct as human work.

No slogans. No secondary badges. No defensive tags. No parenthetical version or scope tails. If a page or paragraph needs helper text to make sense, fix the layout or the sentence instead.

![Before and after enabling clean-output](img/before-after.png)

## Before and After

### 1. Web UI

| Before | After |
| :--- | :--- |
| Top badge `v1.0 BETA · AI Powered`, heading `Welcome to Smart Task Hub (Lite Secure Edition)`, subtitle `Empowering seamless team collaboration`, helper line `Tip: Click below to create a task. Changes sync automatically.`, cards stamped with `Status: Active`, `Encrypted`, `Synced` | Top bar shows `Tasks` on the left and a `New` button on the right. Items group cleanly by state with owner and date aligned on the right. Zero taglines, zero pills, zero helper copy. |

### 2. Incident Report

| Before | After |
| :--- | :--- |
| `# Payment Gateway Outage Security Incident Analysis Report (20261209 · Internal Confidential · Defense Review v1.0)`<br>`Note: Based only on currently available logs; for reference only and not for final accountability.` | `# Payment Gateway Outage`<br>`On Dec 9 from 09:12 to 09:38 UTC+8, upstream connection pool exhaustion interrupted payment checkout for 26 minutes, affecting 412 orders with zero fund discrepancies. Findings come from gateway logs; third-party processor logs are pending.` |

### 3. Vulnerability Finding

| Before | After |
| :--- | :--- |
| `### [HIGH] #01 Order Query IDOR Vulnerability (Draft v1.0 · Staging Only)`<br>`> Security Advisory: Attackers may exploit this issue. High priority (P0) fix recommended immediately.` | `### Unauthorized Order Read`<br>`GET /api/v1/orders/{id} does not check order ownership against the authenticated session. Sending a token for account A with an order ID owned by account B returns the full order payload. Bind the query filter to the session user ID.` |

See full side-by-side samples in [examples/before-after.md](examples/before-after.md).

## Install

Works with Google Antigravity, OpenAI Codex CLI, Claude Code, Cursor, and ZCode via a single source directory (`~/.agents/skills/clean-output`) linked into each detected tool.

```bash
git clone https://github.com/Koala973/clean-output.git
cd clean-output
bash scripts/install.sh
```

### Optional Read-Only Lock

Autonomous coding agents running with full disk access can sometimes edit shared skill files by mistake. Pass `--lock` on macOS or Linux to mark `~/.agents/skills/clean-output` read-only (and immutable on macOS) so other agents can read it without modifying it:

```bash
bash scripts/install.sh --lock
```

Unlock when you want to edit it yourself:

```bash
bash scripts/install.sh --unlock
```

## How It Works

The skill lives in [skills/clean-output/SKILL.md](skills/clean-output/SKILL.md) and separates rules by deliverable type rather than leaving vague style hints:

- **Web pages and UI**: Simplify goals, structure, design, and implementation; remove slogans, secondary badges, and helper copy; fix layout when clarity drops.
- **Reports and assessments**: Direct titles without brackets or defensive tags; no invented version on the first report; put time, scope, and gaps once in normal prose.
- **Policies and formal docs**: Natural prose instead of label-colon lists; clean titles and plain hyperlink names.
- **Code and replies**: Self-explanatory naming and direct answers with no filler, disclaimers, or unrequested toggles.

Before delivery, it runs a four-step cut check ending with the cover test: cover any tag, bracket, or hint—delete it if the content still makes sense, or rewrite the layout or sentence if it does not.

## Companion Tools

- [Antigravity Lead Codex](https://github.com/Koala973/antigravity-lead-codex) — visual side-pane console for running and steering OpenAI Codex CLI inside Google Antigravity ([Live Demo](https://koala973.github.io/antigravity-lead-codex/app.html?demo=1)).

[MITNC-1.0 License](LICENSE)
