---
name: health-check
description: Audit PM-OS for stale content, security issues, orphaned files, skill quality gaps, and structural problems. Run monthly or after major changes.
disable-model-invocation: true
user-invocable: true
---

# `/health-check` — PM-OS Health Audit

> **Config Resolution:** Read `project-config.md` at workspace root for project-specific skill names and paths. If missing, audit shared skills only.

Comprehensive audit of the PM-OS workspace to identify problems before they cause issues.

## Quick Start

**You provide:** Nothing (or optionally a focus area like "security" or "skills")
**You get:** Health report with issues ranked by severity
**Time:** 5-10 minutes
**Output:** `outputs/analyses/YYYYMMDD-pm-os-health-check.md`

## What Gets Checked

### 1. CLAUDE.md Audit
- [ ] Line count (target: under 150 lines)
- [ ] Critical rules anchored at top AND bottom
- [ ] No stale references (file paths that no longer exist)
- [ ] No inline content that belongs in referenced files
- [ ] Positive framing (no "Don't X" patterns, use "Use Y instead")
- [ ] Compaction instructions present

### 2. Security Scan
- [ ] No plaintext secrets in MEMORY.md or any .md file (grep for API tokens, passwords, keys)
- [ ] `.gitignore` covers: `.env*`, `credentials*.json`, `settings.local.json`, screenshots
- [ ] Deny rules in `.claude/settings.json` protect sensitive files
- [ ] `db_connect.py` not exposing credentials in code
- [ ] No secrets in git history (check recent commits)

### 3. Skill Quality Audit
For each skill in `.claude/skills/*/SKILL.md`:
- [ ] Has YAML frontmatter (name, description)
- [ ] Side-effect skills have `disable-model-invocation: true` (create-tickets, save, connect-mcps, launch-checklist)
- [ ] Has anti-rationalization table (at least for top 5 skills: prd-draft, create-tickets, vitallink-dashboard, meeting-notes, daily-plan)
- [ ] Has red flags section (at least for top 5 skills)
- [ ] Has context routing logic (checks relevant workspace files before execution)
- [ ] Description starts with action verb or "Use when..." (CSO - Claude Search Optimization)
- [ ] Cross-skill links present (suggests related skills)

### 4. Orphan Detection (Isolated Files)
Scan for files that aren't connected to any workflow:

**Orphaned skills:** Skills in `.claude/skills/` not listed in `.claude/skills-index.md`
- Read `skills-index.md`, list all skill directories, diff to find unlisted ones
- For each orphan: suggest where to list it or whether to remove it

**Orphaned context files:** Files in `context-library/` not referenced by any skill's context routing
- Grep all SKILL.md files for `context-library/` references
- List context-library files that no skill references
- For each orphan: suggest which skill(s) should reference it

**Orphaned templates:** Templates in `templates/` not linked from any skill or CLAUDE.md
- Grep all SKILL.md files and CLAUDE.md for `templates/` references
- List templates that nothing references
- For each orphan: suggest which skill should use it

**Orphaned sub-agents:** Sub-agents in `sub-agents/` not invoked by any skill
- Grep all SKILL.md files for `sub-agents/` references
- List sub-agents that no skill invokes
- For each orphan: suggest which skill should use it

**Orphaned outputs:** Files in `outputs/` older than 30 days that may be ready to archive to `context-library/`
- List files by last modified date
- Suggest archival for finalized work

**Orphaned rules:** Rules in `.claude/rules/` with path patterns that don't match any existing directories
- Check each rule's `paths:` frontmatter against actual directory structure

### 5. Memory File Freshness
- [ ] MEMORY.md under 200 lines (truncation threshold)
- [ ] No stale entries (references to completed initiatives, old dates)
- [ ] Topic memory files have accurate descriptions
- [ ] No duplicate information across memory files
- [ ] Feedback memories still applicable (not outdated by system changes)

### 6. Context Library Health
- [ ] `business-info-template.md` has current company info (check dates, MRR, team)
- [ ] `stakeholder-template.md` has current roles (no departed team members)
- [ ] `competitive-analysis.md` synced recently (check date header)
- [ ] `product-pipeline.md` synced recently (check date header)
- [ ] Strategy framework files present and not empty
- [ ] Empty `.gitkeep` directories that should have content by now

### 7. Hooks System
- [ ] `session-context.sh` has current H1 priorities (not outdated)
- [ ] `compact-context.sh` exists and is executable
- [ ] PostToolUse hook for git add is present
- [ ] SessionStart compact hook is configured
- [ ] No broken hook paths in settings.json

### 8. Integration Health
- [ ] Jira MCP: auth instructions current, board ID correct
- [ ] GA4 MCP: property ID correct, filter config current, service account path valid
- [ ] Monday.com MCP: board IDs current
- [ ] DB access: connection helper exists, env list current

## Output Format

```markdown
# PM-OS Health Check — [DATE]

## Summary
- 🟢 X checks passed
- 🟡 X warnings (non-critical)
- 🔴 X issues (needs attention)

## Critical Issues (🔴)
[List with specific file paths and fix instructions]

## Warnings (🟡)
[List with suggestions]

## Passed (🟢)
[Brief list of what looks good]

## Orphan Report
### Orphaned Skills: [count]
### Orphaned Context Files: [count]
### Orphaned Templates: [count]
### Orphaned Sub-Agents: [count]
### Stale Outputs (>30 days): [count]

## Recommendations
[Ranked by impact, with effort estimates]
```

## How to Run

1. Read CLAUDE.md, settings.json, MEMORY.md
2. Glob all skill directories and read their frontmatter
3. Grep for orphaned references
4. Grep for security issues (API tokens, passwords, keys in .md files)
5. Check file dates for staleness
6. Compile report

Run all checks in parallel where possible (security scan, skill audit, orphan detection are independent).

## Anti-Rationalization Table

| Rationalization | Why It's Wrong | What To Do Instead |
|----------------|----------------|---------------------|
| "Everything looks fine, I'll just report clean" | Skipping checks doesn't find problems. The point is systematic verification. | Run every check. Report what you actually found. |
| "I'll skip the orphan detection, it takes too long" | Orphaned files are dead weight that confuses future sessions and wastes tokens when accidentally loaded. | Run the full orphan scan. It's the most valuable check. |
| "The security scan found something but it's probably fine" | Security issues are never "probably fine." A leaked API token can cause real damage. | Report every finding. Let the PM decide severity. |
| "MEMORY.md is at 195 lines, close enough to 200" | At 200 lines, content gets truncated. 195 means 5 lines of buffer. That's not enough if the PM adds context. | Recommend trimming to 180 or moving content to topic files. |
| "The context library dates look recent enough" | "Recent enough" is not a date check. Compare against today's date minus the staleness threshold. | Report actual dates and days since last update. |

## Red Flags (Self-Monitoring)

🚩 **Red Flag:** You're about to skip a check category because "it was fine last time."
→ **Correction:** Run all checks every time. State changes between runs.

🚩 **Red Flag:** You're reporting issues without specific file paths and fix instructions.
→ **Correction:** Every issue must have: file path, what's wrong, how to fix it.

🚩 **Red Flag:** You're about to auto-fix issues without presenting the report first.
→ **Correction:** Present the full report. Let the PM decide what to fix.

🚩 **Red Flag:** You're listing 30+ issues without prioritization.
→ **Correction:** Rank by severity (🔴 > 🟡 > 🟢). The PM fixes critical issues first.
