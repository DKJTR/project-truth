---
name: evolve
description: Scan the web for latest Claude Code best practices, compare against current PM-OS setup, and propose upgrades. Run monthly to keep PM-OS current.
disable-model-invocation: true
user-invocable: true
---

# `/evolve` — PM-OS Self-Evolution

> **Config Resolution:** Read `project-config.md` at workspace root for product context and output preferences. If missing, use defaults.

Automatically research the latest Claude Code best practices and propose targeted upgrades to PM-OS.

## Quick Start

**You provide:** Nothing (or optionally a focus area like "token efficiency" or "security")
**You get:** Comparison table + ranked upgrade plan
**Time:** 10-15 minutes (web research + analysis)
**Output:** `outputs/analyses/YYYYMMDD-pm-os-evolution.md`

## How It Works

### Step 1: Research (Parallel Agents)

Launch 3-4 research agents in parallel:

1. **Web scan agent** — Search for 30+ recent posts/repos:
   - "CLAUDE.md best practices [current year]"
   - "Claude Code optimization"
   - "Claude Code skills system"
   - "Claude Code hooks best practices"
   - "Claude Code context engineering"
   - "Claude Code security"
   - "Claude Code sub-agents patterns"
   - "AI-assisted product management workflow"
   - Fetch top 2-3 results per query for actual content

2. **Superpowers tracker** — Check https://github.com/obra/superpowers for new patterns:
   - Fetch CHANGELOG.md for recent updates
   - Check for new skills or changed patterns
   - Note any innovations PM-OS could adopt

3. **PM skills marketplace scan** — Check for new PM-specific skills:
   - Search Claude Code plugin marketplace
   - Check https://github.com/deanpeters/Product-Manager-Skills
   - Note skills that complement or improve PM-OS

4. **Current PM-OS audit** — Read current state:
   - `CLAUDE.md` (line count, structure)
   - `.claude/settings.json` (hooks, permissions)
   - Sample 5 skills for anti-rationalization tables, red flags, context routing
   - `.claude/rules/` for path-specific rules
   - Memory files for staleness

### Step 2: Compare

Build a comparison table with columns:
| Dimension | Current PM-OS | Best Practice (Source) | Gap | Priority |

Key dimensions to compare:
- CLAUDE.md size and structure
- Token efficiency (deferred tools, MCP scoping, compact instructions)
- Security (secrets management, deny rules, file protection hooks)
- Skill architecture (tiering, anti-rationalization, side-effect guards)
- Context management (path rules, compact hooks, progressive loading)
- Process enforcement (verification gates, red flags, hard gates)
- Memory/learning system
- Hooks system
- Output quality patterns
- Sub-agent patterns

### Step 3: Propose Upgrades

Rank proposed changes by:
- **Impact** (High/Medium/Low) — How much will this improve PM-OS?
- **Effort** (Quick win / Medium / Strategic) — How long to implement?
- **Risk** (Breaking / Safe) — Could this break existing workflows?

Group into:
1. **Quick wins** (< 30 min, safe) — Do now
2. **Medium effort** (1-4 hrs, safe) — Do this week
3. **Strategic** (1+ days, may need testing) — Plan for next month

### Step 4: Present for Approval

Show the PM:
- Top 10 proposed changes with rationale
- What NOT to change (things PM-OS does well)
- Implementation order

Wait for PM approval before making any changes.

### Step 5: Execute Approved Changes

After approval, implement changes and save a changelog entry.

## Anti-Rationalization Table

| Rationalization | Why It's Wrong | What To Do Instead |
|----------------|----------------|---------------------|
| "PM-OS is already well-optimized, no need to check" | The Claude Code ecosystem evolves weekly. New hooks, tools, and patterns emerge constantly. | Run the full scan. Surprises are the point. |
| "I'll just check the official docs, skip the web scan" | Community blog posts often surface patterns before they reach official docs. Real-world usage reveals tricks docs don't cover. | Scan both official docs AND community posts. |
| "The comparison table is too detailed, I'll just summarize" | The PM needs specifics to make decisions. Vague recommendations like "improve token efficiency" are not actionable. | Include specific file paths, line counts, config values. |
| "These changes are obviously good, I'll apply them without asking" | The PM may have reasons for current choices that aren't visible in the code. Breaking changes could disrupt active workflows. | Always present and wait for approval. |
| "I'll skip the Superpowers check since it's an engineering tool" | Superpowers pioneered anti-rationalization tables, TDD for skills, and verification gates. These patterns transfer directly to PM workflows. | Check it every time. |

## Red Flags (Self-Monitoring)

🚩 **Red Flag:** You're about to report "no significant changes needed" without actually scanning 30+ sources.
→ **Correction:** The value of /evolve is discovering what you don't know you're missing. Run the full scan.

🚩 **Red Flag:** You're proposing changes that would remove PM-OS's company-specific customizations (Jubo context, bilingual output, .docx format).
→ **Correction:** PM-OS's strength is deep company integration. Evolve the infrastructure, not the content.

🚩 **Red Flag:** You're listing 20+ changes without prioritization.
→ **Correction:** The PM's time is finite. Rank by impact/effort and highlight the top 5.

🚩 **Red Flag:** You're applying changes without getting explicit PM approval.
→ **Correction:** Present the plan, wait for "go ahead" or specific selections.
