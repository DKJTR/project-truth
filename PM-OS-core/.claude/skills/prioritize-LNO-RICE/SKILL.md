---
name: prioritize-LNO-RICE
description: Two-pass prioritization — LNO filter first to cut noise, then RICE scoring on Leverage items only. Built for PM-centric, revenue-aware product decisions.
disable-model-invocation: false
user-invocable: true
---

# Prioritization: LNO Filter → RICE Scoring

> **Config Resolution:** Read `project-config.md` at workspace root for team size, sprint cadence, current priorities, and constraints. If missing, ask the PM.

**When to use:** Quarterly planning, sprint prioritization, roadmap decisions, choosing between competing feature requests.

**Why two passes:** RICE applied to everything is noisy — you end up scoring Overhead tasks and wasting effort. LNO first cuts the list to only items worth scoring. Then RICE gives you a ranked order within the things that actually matter.

---

## Context Check (run before starting)

Before scoring, pull relevant context:
- Read `context-library/strategy/product-pipeline.md` for current strategic priorities
- Read `context-library/business-info-template.md` for revenue context and active accounts
- Note: Jessy's directive is PM-centric product lines in NA and JP — **weight revenue and business impact heavily in all scores**
- Check H1 2026 priorities: JuboLink Japan launch (April 2026), VitalLink 4.0 (July 2026, feature freeze in effect)

---

## How to Use

Paste your list of features, initiatives, or tasks. They can be rough — bullet points, Jira tickets, backlog items, meeting notes. I'll run both passes and return a ranked table.

```
/prioritize-LNO-RICE

Here's what we're considering:
[paste your list]
```

Optional: tell me the context — sprint, quarter, specific product (VitalLink / JuboLink), or a constraint (e.g., "Danny's team has 3 weeks of capacity").

---

## Pass 1: LNO Filter

Classify every item as **L**, **N**, or **O**.

### L = Leverage
Disproportionate business or product impact. Compounds over time. Moves metrics, enables revenue, unblocks multiple teams, or addresses a strategic priority.

**PM context examples:**
- Feature that unlocks a new customer segment or closes a deal with Sienna/Genesis
- Infrastructure that unblocks 3 downstream features (e.g., VitalLink 4.0 core)
- Research that invalidates or validates a major bet
- Integration that increases retention or expands to a new EHR (PCC, MatrixCare)

### N = Neutral
Necessary work. Maintains current value. Linear impact — important but won't move the needle meaningfully on its own.

**PM context examples:**
- Bug fixes that affect a small subset of users
- Incremental UI improvements
- Routine documentation
- Features requested by one client that don't generalize

### O = Overhead
Low impact relative to effort. Reactive, political, or vanity work. Feels urgent but doesn't move anything.

**PM context examples:**
- Rebuilding something that already works
- Features with no clear user or business case
- Internal tooling for edge cases
- Work driven purely by "it would be nice"

### After Pass 1:

| Result | Action |
|--------|--------|
| **O items** | Drop them. Flag to stakeholder if needed. Don't score. |
| **N items** | Keep as backlog. Note as "ship if capacity allows" — don't invest in scoring. |
| **L items** | Carry into Pass 2 for RICE scoring. |

---

## Pass 2: RICE Scoring (L items only)

Score each Leverage item on four dimensions.

### R — Reach
**How many users or accounts are affected in the next quarter?**

Count the realistic number of affected users, not the theoretical maximum.

| Score | What it means (VitalLink context) |
|-------|----------------------------------|
| 500+ | All active VitalLink facilities (60+), or a core workflow every user touches |
| 200-500 | Most facilities, majority of daily active users |
| 50-200 | A meaningful segment — e.g., DOS-using facilities, iPad-heavy users |
| 10-50 | A handful of clients, a specific role (e.g., RN only) |
| <10 | One or two accounts |

For JuboLink: market is pre-revenue. Reach = number of 大榮 demo accounts or projected launch clinics.

---

### I — Impact
**How much does this move the needle per person reached?**

Use the standard RICE scale:

| Score | Definition |
|-------|-----------|
| 3 | Massive — directly drives revenue, retention, or a major strategic milestone |
| 2 | High — meaningfully improves a core workflow or metric |
| 1 | Medium — noticeable improvement, users will appreciate it |
| 0.5 | Low — minor improvement, nice to have |
| 0.25 | Minimal — barely perceptible |

**Revenue lens (Jessy directive):** If the feature directly enables a sale (e.g., Sienna threshold alerts), prevents churn, or unlocks upsell — add 0.5 to the Impact score. Business impact is not optional to consider.

---

### C — Confidence
**How sure are you about your Reach and Impact estimates?**

Express as a percentage.

| % | Meaning |
|---|---------|
| 100% | Validated with data or user research — you've seen this problem directly |
| 80% | Strong signal — multiple user conversations or client requests confirm it |
| 50% | Moderate — logical assumption, some signal, but not deeply validated |
| 20% | Low — hypothesis only, no direct evidence |

**Be honest.** Inflated confidence is the #1 way RICE breaks down in practice.

---

### E — Effort
**How many person-weeks does this take end-to-end (design + build + QA)?**

Use Jubo's team context:
- Danny's team: 3 FE devs on 3-week sprints
- Louis's team: 3 BE devs on 3-week sprints
- Mini: 1 designer
- Feature freeze for VitalLink until July 2026 — factor this into feasibility

| Score | Meaning |
|-------|---------|
| 0.5 | Less than 1 week — a quick config change or copy fix |
| 1 | ~1 week — single dev, straightforward |
| 2 | ~2 weeks — cross-functional, some complexity |
| 3 | ~3 weeks — a full sprint |
| 6 | ~6 weeks — spans two sprints, multiple team members |
| 12+ | Quarter-long initiative |

**Rule:** Always confirm with Danny + Louis before treating any estimate as final. Never commit externally without their input.

---

### RICE Formula

```
RICE Score = (Reach × Impact × Confidence) / Effort
```

Higher score = higher priority.

---

## Output Format

### Pass 1 Summary

**Leverage (carry to RICE):** [count] items
**Neutral (backlog):** [count] items — list them briefly
**Overhead (drop):** [count] items — list them briefly with one-line reason

---

### Table 1 — External RICE Ranking
*For stakeholders, sprint planning, roadmap discussions.*

| Rank | Feature / Initiative | R | I | C | E | RICE Score | Revenue angle | Recommended action |
|------|---------------------|---|---|---|---|------------|--------------|-------------------|
| 1 | [name] | [n] | [n] | [%] | [n] | [score] | [yes/no + note] | Ship in [sprint/quarter] |
| 2 | ... | | | | | | | |

**Bold** the top 3. Flag any item where Confidence < 50% with a note: "validate before committing."

---

### Table 2 — Internal GRICE Ranking
*Jack's personal compass. Not for external sharing. G = God-alignment score.*

#### What G Measures

G scores how well a feature aligns with the product's spiritual foundation: Tikkun Olam — repairing the broken relationship between caregivers and elders. Elders should never be tasks.

Ask four questions for each feature:

1. **Dignity** — Does this treat residents/patients as people, not data points or workflow items?
2. **Service** — Does this reduce burden on the caregiver so they can be more present with the people they care for?
3. **Truth** — Is this honest? No dark patterns, no manipulation, no metrics that exploit users.
4. **Stewardship** — Are we building something that lasts and does good, not just something that closes a deal?

| G Score | Meaning |
|---------|---------|
| 3 | Directly embodies Tikkun Olam — reduces suffering, restores dignity, or gives caregivers time back to be human |
| 2 | Clearly good work — supports care quality, honesty, or faithful stewardship of user trust |
| 1 | Neutral — neither helps nor harms from a values perspective |
| 0.5 | Commercially driven, no meaningful human benefit — proceed with discernment |
| 0 | Contrary to values — manipulative, dehumanizing, or harms the vulnerable for business gain. Do not build. |

**GRICE Formula:**
```
GRICE Score = (G × Reach × Impact × Confidence) / Effort
```

| Rank | Feature / Initiative | G | R | I | C | E | GRICE Score | G rationale |
|------|---------------------|---|---|---|---|---|-------------|-------------|
| 1 | [name] | [0-3] | [n] | [n] | [%] | [n] | [score] | [one line — why this G score] |
| 2 | ... | | | | | | | |

---

### Divergence Check

Compare Table 1 and Table 2. If the rankings are similar, proceed with confidence. If they diverge significantly:

| Divergence type | What it means |
|----------------|---------------|
| High RICE, Low G | Business pressure is pulling toward something that doesn't serve people well. Flag it. Pray about it. Don't ship it automatically. |
| Low RICE, High G | The right thing to do may not score well commercially. Consider: is there a way to frame it that surfaces its real value? |
| Both high | Build this first. Business and calling are aligned. |
| Both low | Drop it. |

State the divergence explicitly in the output. Don't smooth it over.

---

### Final Recommendations

3-5 bullet points:
- What to build now (top RICE scores, high confidence)
- What to validate before building (high RICE, low confidence)
- What to park in backlog (N items)
- What to drop entirely (O items, or G=0 items)
- Any divergence between RICE and GRICE worth sitting with before deciding

---

## Calibration Notes

**RICE is a thinking tool, not a verdict.** Two items with similar scores might have different strategic importance that the formula doesn't capture. Always apply judgment:

- A feature that closes the Sienna deal might RICE at 40 but be #1 priority anyway because of strategic timing
- A JuboLink feature might RICE low (small Reach) but be non-negotiable for the April 2026 launch
- VitalLink 4.0 infrastructure items may RICE low individually but unlock everything above them

State these overrides explicitly. Don't hide strategy in the numbers.

---

## Related Skills

- `/prioritize` — LNO only (weekly task classification, not feature roadmap)
- `/impact-sizing` — deeper quantitative sizing for a single feature before RICE scoring
- `/prd-draft` — once top items are chosen, draft the spec
- `/write-prod-strategy` — if the ranking reveals a strategic misalignment worth documenting
