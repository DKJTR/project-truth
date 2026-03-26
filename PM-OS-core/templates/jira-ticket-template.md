# PSG Jira Ticket Template

Use this format for all PSG Stories and Tasks. Sections marked **(Agent Generated)** are filled by Claude from codebase assessment. All other sections require PM or designer input.

Reference card: PSG-4032

---

## Template (copy from here)

```
# User Story
[PSG][Module name] As a <type of user>, I want <some goal> so that <some reason>.
Example: [PSG][Reminder] As a PSW user, I want to filter reminders by my role so that I can quickly identify and execute the protocol steps assigned to me.

---

# Context
Parent epic / PRD: [link to epic or PRD]
Related tickets: [e.g. PSG-XXXX (what it did)]
[1–3 sentences explaining why this ticket exists and what led to it. Include any relevant prior decisions or shipped work.]

---

# Objective
[One sentence: what this ticket accomplishes when done. Start with a verb.]
Example: Migrate the iPad app reminder module from the deprecated endpoint to the role-aware endpoint so the existing backend filter takes effect for PSW users.

---

# Design
[Link to Figma or design doc]
[Any design notes or constraints — e.g. "follow existing filter component pattern", "no new UI needed"]

---

# Spec

## Acceptance Criteria
- [Specific, testable outcome — describe the state of the world when this is done]
- [Another outcome — avoid vague phrases like "it works" or "it looks good"]
- [Edge case or negative case — what must NOT break]

## Technical Notes (Agent Generated)
[Endpoint changes, affected files with paths, API contracts, data model notes, cross-team dependencies]

Example:
  Deprecated endpoint (remove): GET /old/path
  New endpoint (use): GET /new/path — does X automatically
  Files to change:
  - src/modules/Foo/request.js — swap endpoint
  - src/modules/Foo/pages/Bar.js — add pagination
  Risk: [anything that could conflict with in-flight work]

## Checklist

| Category / File | Detail task | Checkpoint |
|---|---|---|
| [Service or file name] | [Specific code change] | |
| [Service or file name] | [Specific code change] | |

---

# Testing Requirements
- [Role or scenario]: [What to verify — be specific about the expected outcome]
- [Role or scenario]: [What to verify]
- [Edge case]: [What must not break]

---

# Estimation (Agent Generated)
Complexity: XS / S / M / L / XL | Sprint estimate: [X BE sprints + Y FE sprints]

| Task | Effort | Owner |
|---|---|---|
| [Task description] | [N days] | [Team] |
| [Task description] | [N days] | [Team] |
```

---

## Section Guide

| Section | Owner | Notes |
|---|---|---|
| User Story | PM | Required. Use \[PSG\]\[Module\] prefix. |
| Context | PM | Link the epic. 1–3 sentences max. |
| Objective | PM | One sentence, starts with a verb. |
| Design | Designer / PM | Figma link or "N/A — follow existing pattern." |
| Acceptance Criteria | PM | Min 3 bullets. Must be testable. |
| Technical Notes | Agent (Claude) | Auto-filled from `/codebase-assess`. PM reviews before sprint planning. |
| Checklist | Tech Lead | Filled by Danny / Louis during sprint planning. |
| Testing Requirements | PM / QA | Focus on how to verify, not what to verify. |
| Estimation | Agent (Claude) | Auto-filled from `/codebase-assess`. Confirm with Danny/Louis. |

## Size Reference

| Size | Time | When to use |
|---|---|---|
| XS | < 2 hours | Config change, copy fix |
| S | Half day | Single-file, straightforward logic |
| M | 1–2 days | Multi-file, moderate complexity |
| L | 3–5 days | Cross-component, integration needed |
| XL | 1–2 weeks | Flag for splitting |

## Notes

- **Jira editor template:** The gray hint text in the Jira editor is controlled by a marketplace app and cannot be updated via API. Use PSG-4032 as the reference card when onboarding new PMs.
- **Agent Generated sections:** Claude fills Technical Notes and Estimation automatically after running a codebase assessment. Always review before the ticket goes to sprint planning.
- **Formatting in Jira:** Jira Cloud uses Atlassian Document Format (ADF), not Markdown. Claude sends raw ADF via the Jira REST API directly to ensure headings (`h1`/`h2`), bullet lists, inline code, bold labels, and tables all render correctly. Do not use the MCP `jira_update_issue` tool for description updates — it converts plain text to ADF incorrectly. Use `curl -X PUT /rest/api/3/issue/{key}` with a raw ADF payload instead.
