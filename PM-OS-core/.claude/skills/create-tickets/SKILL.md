---
name: create-tickets
description: Create tickets via Linear/Jira MCP or generate formatted ticket text
disable-model-invocation: true
---

# Create Tickets Skill

> **Config Resolution:** Read `project-config.md` at workspace root for Jira instance, email, project key, ticket prefix, and design tokens. If missing, ask the PM to provide these values.

Generate engineering tickets from PRDs, feature specs, or task lists. Supports direct creation via Linear/Jira MCP or formatted text output.

## Quick Start

1. Point me to the source: PRD, feature spec, meeting action items, or describe the work
2. I break it down into well-structured tickets with acceptance criteria
3. Each ticket gets an effort estimate, dependencies, and component label
4. If Linear/Jira MCP is connected, I create tickets directly; otherwise, I generate copy-paste text
5. I provide a dependency summary and sprint assignment suggestion

**Example:** "Create tickets from outputs/prds/checkout-redesign.md targeting a March 15 launch"

**Output:** Tickets created in Linear/Jira, or saved to `outputs/analyses/[feature]-tickets.md`

**Time:** 15-30 minutes depending on PRD complexity

## When to Use This Skill

- Breaking down PRDs into implementation tickets
- Converting feature specs into actionable tasks
- Batch ticket creation from roadmap items
- Generating ticket text for manual entry

## Prerequisites

**Optional but Recommended:**
- Linear MCP configured (for direct ticket creation)
- Jira MCP configured (for direct ticket creation)

**Fallback:**
- Generates formatted ticket text for manual copy-paste

## Workflow

### Step 1: Gather Context

Ask the PM:
1. **Source document:** PRD, feature spec, or task list?
2. **Target system:** Linear, Jira, or text output?
3. **Project/Team:** Which project/team should receive tickets?
4. **Ticket type:** Story, Task, Bug, Epic?
5. **Priority level:** High, Medium, Low?

### Step 1.5: Design Incorporation (Optional)

If the ticket involves **frontend or design work**, ask the PM:
> **"This ticket has frontend/UI work. Do you want me to generate a PM wireframe?"**
>
> If yes, I'll need:
> 1. **Reference PNG** — a screenshot of the closest existing VitalLink/JuboLink screen
> 2. **Reference CSS** — the Figma CSS export for that screen (copy from Figma's Inspect panel)
>
> You can also point me to an existing PNG + CSS pair if you've used them before.

If **no**, skip to Step 2.

If **yes**, trigger the **Design Generation Workflow** (see dedicated section below). A designer sub-agent will:
1. Read the reference PNG + CSS to understand the exact VitalLink design system (colors, spacing, typography, components)
2. Generate an HTML wireframe that pixel-matches the existing product while incorporating the new ticket requirements
3. Save it as `outputs/prototypes/PSG-[XXXX]-[feature-name].html` and attach to the Jira ticket

Continue with Step 2 once the design is ready (or in parallel via sub-agent).

---

### Step 2: Analyze Source Material

Read the source document and identify:
- **User-facing features** (frontend work)
- **API/Backend work** (backend work)
- **Data migrations** (data engineering)
- **Infrastructure changes** (DevOps)
- **Testing requirements** (QA)
- **Documentation needs** (docs)

### Step 3: Create Ticket Structure

> **⛔ HARD GATE — DO NOT create any ticket without confirming ALL of the following:**
>
> - [ ] Source PRD or spec exists with defined requirements
> - [ ] Every ticket will have at least 2 testable, user-observable acceptance criteria
> - [ ] No file paths, function names, or implementation steps are included in the ticket body
> - [ ] Dependencies are identified for every ticket (even if "None")
>
> Tickets without acceptance criteria are not tickets — they are requests. Requests waste engineering time. Don't create them.

### Rationalization Traps — Don't Fall For These

| Rationalization | Reality |
|---|---|
| "Engineers know what I mean" | They don't. Different engineers will build different things. Write it down. |
| "We'll add acceptance criteria later" | Later never comes. Tickets ship as-is or get reopened after the wrong thing is built. |
| "This is too small to need a full ticket" | Small things cause the most "wait, that's not what I meant" moments. One ticket takes 5 minutes. |
| "The PRD is the spec, link to it" | PRDs are for alignment. Tickets are for execution. Engineers shouldn't read a 2-page doc to understand one task. |
| "I'll include the file path so they find it faster" | Engineers decide how to implement. Telling them where is scope creep. Tell them what needs to happen. |

For each ticket, generate:

**Title Format:**
```
[Component] Action: Brief description
```
Examples:
- `[API] Add endpoint for user preferences`
- `[Frontend] Build preference selection UI`
- `[DB] Create user_preferences table`

**Ticket Body:**

```markdown
## Context
[Link to PRD or parent epic]

## Objective
[What this ticket accomplishes]

## Acceptance Criteria
- [ ] Specific outcome 1
- [ ] Specific outcome 2
- [ ] Specific outcome 3

## Technical Notes
[API contracts, data schemas, edge cases]

## Dependencies
- Blocked by: [Other ticket]
- Blocks: [Other ticket]

## Testing Requirements
- [ ] Unit tests
- [ ] Integration tests
- [ ] Manual QA steps

## Resources
- Design: [Figma link]
- API Spec: [Swagger/OpenAPI]
- Related PRD: [Link]
```

### Step 4: Create or Output Tickets

**If Linear MCP available:**
```
Use Linear MCP to create tickets directly
Set project, team, priority, labels
Link related tickets
```

**If Jira MCP available:**
```
IMPORTANT — Jubo Jira two rules:

1. Two-step pattern (marketplace template conflict):
   Step 1: jira_create_issue — summary, type, project, labels, priority ONLY. No description field.
   Step 2: jira_update_issue — write full description in a separate update call.
   Passing description in the create call silently drops it due to the marketplace template.

2. ADF format for descriptions — use direct REST API, NOT the MCP update tool:
   The MCP jira_update_issue treats description as plain text (no formatting).
   The MCP jira_create_issue also silently drops the description (marketplace conflict).
   The ONLY way to write formatted descriptions is via direct curl to the Jira REST API v3.

   Command pattern:
   curl -s -X PUT \
     "https://jubo.atlassian.net/rest/api/3/issue/ISSUE-KEY" \
     -u "jackchien@jubo.health:API_TOKEN" \
     -H "Content-Type: application/json" \
     -d '{
       "fields": {
         "description": {
           "version": 1,
           "type": "doc",
           "content": [
             { "type": "heading", "attrs": { "level": 2 }, "content": [{ "type": "text", "text": "Section Title" }] },
             { "type": "paragraph", "content": [{ "type": "text", "text": "Body text." }] },
             { "type": "bulletList", "content": [
               { "type": "listItem", "content": [{ "type": "paragraph", "content": [{ "type": "text", "text": "Item 1" }] }] },
               { "type": "listItem", "content": [{ "type": "paragraph", "content": [{ "type": "text", "text": "Item 2" }] }] }
             ]}
           ]
         }
       }
     }'
   A 204 response = success.
```

**Fallback - Text Output:**
```
Generate formatted ticket text
Number tickets sequentially
Provide copy-paste instructions
```

## Bulk Creation

When creating 5+ tickets:

1. **Create Epic first** (if applicable)
2. **Group by component** (Frontend, Backend, Data, etc.)
3. **Order by dependency** (foundation tickets first)
4. **Add estimates** (if PM provides sizing)
5. **Link tickets** (blockers, related work)

## Effort Estimation Framework

For each ticket, include an effort estimate using T-shirt sizing:

| Size | Time | Description | Example |
|------|------|-------------|---------|
| **XS** | <2 hours | Config change, copy update, simple fix | Update error message text |
| **S** | Half day | Single-file change, straightforward logic | Add input validation to a form |
| **M** | 1-2 days | Multi-file change, moderate complexity | Build a new API endpoint with tests |
| **L** | 3-5 days | Cross-component work, integration needed | Build complete CRUD feature with UI |
| **XL** | 1-2 weeks | Large scope, multiple systems involved | New authentication system |

**Estimation rules:**
- If the PM provides estimates, use them. If not, suggest one based on typical complexity for the work type.
- Always flag **XL tickets as candidates for splitting.** Suggest how to break them down: "This XL ticket could be split into [DB migration (M)] + [API layer (M)] + [Frontend (L)]."
- Include estimate in the ticket metadata, not buried in the body.
- When in doubt, round up. Underestimates erode trust; overestimates create buffer.

### Alternative: Story Points

Some teams prefer story points over T-shirt sizes. If the team uses story points:

| Points | Complexity | Roughly Equivalent To |
|--------|-----------|----------------------|
| 1 | Trivial change, well-understood | XS (few hours) |
| 2 | Small change, minimal unknowns | S (half day - 1 day) |
| 3 | Medium change, some unknowns | M (1-2 days) |
| 5 | Significant change, moderate unknowns | L (3-5 days) |
| 8 | Large change, many unknowns | XL (1-2 weeks) |
| 13 | Very large, high uncertainty | Split this ticket |

**Which to use:** Ask the PM or check existing tickets in the project management tool. Default to T-shirt sizes if unknown -- they're more intuitive for non-engineers.

**Ticket format with estimate:**
```
=== TICKET 1 ===
Title: [API] Add CRUD endpoints for user preferences
Estimate: M (1-2 days)
...
```

## Sprint/Milestone Assignment

If the PM has a target launch date, work backwards from the deadline to suggest sprint assignments.

**Sprint grouping logic:**

```
Sprint 1 (Foundation & Blockers):
- Database migrations
- API contracts and core endpoints
- Infrastructure/DevOps setup
- Tickets that block everything else

Sprint 2 (Core Functionality):
- Frontend components
- Business logic implementation
- Integration between frontend and backend
- Core user flow working end-to-end

Sprint 3 (Polish & Edge Cases):
- Error handling and edge cases
- Performance optimization
- Accessibility fixes
- Documentation and help content
- QA and testing tickets
```

**Capacity check:**
- Assume 6-8 productive hours per developer per day
- Assume 80% utilization (meetings, reviews, context-switching)
- Sum ticket estimates per sprint and compare to available developer-days
- If estimated effort exceeds sprint capacity, flag: "Sprint 2 is overloaded by ~3 days. Consider moving [ticket X] to Sprint 3 or adding capacity."

## Handling Early-Stage or Partial PRDs

When the PRD is at Team Kickoff or Planning Review stage (requirements are still fuzzy):

**Adjust ticket creation:**
- Create "Spike" tickets for areas with high uncertainty: "[Spike] Investigate feasibility of [unclear requirement] -- Timebox: 2 days"
- Mark fuzzy requirements with a [TBD] tag: "Acceptance criteria TBD pending design review"
- Use wider T-shirt size ranges: "M-L (1-5 days) -- depends on API complexity once spike is complete"
- Add a "Requirements Checkpoint" ticket: "Review updated PRD with engineering before starting implementation"

**What NOT to do:**
- Don't create detailed acceptance criteria for fuzzy requirements (they'll change)
- Don't estimate with false precision (don't say "3 days" when you mean "1-2 weeks, maybe")
- Don't skip the tickets entirely -- even fuzzy work needs tracking

**Flag it:** Start the ticket breakdown with: "Note: PRD is at [Stage] stage. Some tickets have [TBD] acceptance criteria that will be refined as requirements solidify."

## Dependency Mapping

Identify and mark dependencies between tickets. Use explicit notation in each ticket:

```
## Dependencies
- **Blocked by:** TICKET-3 (DB schema must exist before API can be built)
- **Blocks:** TICKET-7 (Frontend needs this API to integrate)
```

**After generating all tickets, provide a dependency summary:**

```
## Dependency Summary

TICKET-1 [DB Schema] --> TICKET-3 [API Endpoints] --> TICKET-5 [Frontend Integration]
TICKET-2 [Auth Setup] --> TICKET-4 [Protected Routes] --> TICKET-5 [Frontend Integration]
TICKET-5 [Frontend Integration] --> TICKET-6 [E2E Tests]

Critical path: TICKET-1 --> TICKET-3 --> TICKET-5 --> TICKET-6
Estimated critical path duration: 7-10 days

Independent tickets (can be done in parallel):
- TICKET-7 [Documentation] -- no blockers
- TICKET-8 [Analytics instrumentation] -- no blockers
```

**Dependency rules:**
- Every ticket should state its dependencies (even if "None")
- Circular dependencies are a red flag -- restructure the tickets
- If a ticket has 3+ blockers, consider whether it should be split

## PM Role Boundary in Tickets

**Never include in Jira cards:**
- File paths, function names, or code snippets
- Implementation steps or architecture decisions
- Specific methods, classes, or module names to modify
- "Engineer should do X in file Y" language

Codebase research (e.g. via GitLab API) is for the PM's own verification — to confirm feasibility and understand the problem space. That knowledge informs the requirements, but must NOT be transcribed into the ticket.

Engineers decide how to solve the problem. The PM defines what needs to happen and why.

**What belongs in a ticket:**
- User-facing pain point or broken behavior
- Desired outcome from the user's perspective
- Acceptance criteria written as observable behavior (not implementation steps)
- Relevant context, constraints, and references (Figma, PRD, error data)

## Ticket Quality Checklist

Before creating tickets, verify:
- ✅ Title is clear and specific
- ✅ Acceptance criteria are testable and user-observable (not implementation steps)
- ✅ No file paths, function names, or code snippets included
- ✅ Dependencies are identified
- ✅ Edge cases are documented as behaviors, not solutions
- ✅ Links to designs/specs included

## Common Ticket Patterns

### Feature Work
```
Epic: User Preferences System
  ├── [DB] Create user_preferences table
  ├── [API] Add CRUD endpoints for preferences
  ├── [Frontend] Build preferences UI
  └── [QA] Test preferences end-to-end
```

### Bug Fixes
```
Title: [Component] Fix: Description of bug
Body:
  - Current behavior: [What's broken]
  - Expected behavior: [What should happen]
  - Repro steps: [How to reproduce]
  - Root cause: [If known]
```

### Infrastructure
```
Title: [DevOps] Setup: Description
Body:
  - Current state: [What exists]
  - Desired state: [What we need]
  - Migration plan: [How to get there]
  - Rollback plan: [How to revert if needed]
```

## Integration Examples

### Linear MCP
```python
# Create epic
epic = linear.create_issue({
  "title": "User Preferences System",
  "description": "[Epic description]",
  "teamId": "team_id",
  "priority": 1
})

# Create child tickets
for ticket in tickets:
  linear.create_issue({
    "title": ticket.title,
    "description": ticket.body,
    "teamId": "team_id",
    "parentId": epic.id,
    "priority": ticket.priority
  })
```

### Jira MCP
```python
# Create epic
epic = jira.create_issue({
  "project": "PROJ",
  "issuetype": "Epic",
  "summary": "User Preferences System",
  "description": "[Epic description]"
})

# Create stories
for ticket in tickets:
  jira.create_issue({
    "project": "PROJ",
    "issuetype": "Story",
    "summary": ticket.title,
    "description": ticket.body,
    "epic_link": epic.key
  })
```

## Pro Tips

1. **One ticket, one thing:** Avoid "also do X" tickets
2. **Size appropriately:** 1-3 days ideal, split if larger
3. **Clear acceptance criteria:** Engineers know when done
4. **Link liberally:** PRDs, designs, related tickets
5. **Front-load context:** Engineers shouldn't hunt for info
6. **Call out edge cases:** "What happens if X?"
7. **Include examples:** API requests, UI states, data samples

## Output Format (Text Fallback)

```
=== TICKET 1 ===
Title: [Component] Action: Description
Project: [Project Name]
Type: Story
Priority: Medium

[Full ticket body]

=== TICKET 2 ===
...
```

## Common Mistakes to Avoid

❌ Vague titles: "Fix preferences"
✅ Specific titles: "[API] Fix: Preferences endpoint returns 500 on missing user"

❌ No acceptance criteria
✅ Clear checklist of outcomes

❌ Missing dependencies
✅ "Blocked by PROJ-123, Blocks PROJ-125"

❌ No technical context
✅ API contracts, data schemas, edge cases documented

❌ Orphan tickets (no epic/parent)
✅ Linked to parent epic or PRD

## Questions to Ask Before Creating

1. **Scope clarity:** Is this ticket too big/small?
2. **Dependencies clear:** What must happen first?
3. **Edge cases documented:** What could go wrong?
4. **Testing defined:** How will we verify this works?
5. **Rollback plan:** Can we undo if needed?

Remember: Great tickets save engineering hours. Invest time upfront to create clear, actionable work items.

---

## Context Routing Strategy

When the PM uses `/create-tickets`, I automatically:

### 1. Extract Source Material Understanding
**Source:** PRDs in `context-library/prds/`, or uploaded documents
- **What I look for:** Acceptance criteria, technical requirements, design context
- **How I use it:** Generate detailed tickets with full context
- **Example:** "PRD says 'mobile-first', I'll note that in every ticket's technical notes"
- **Ticket template:** `templates/jira-ticket-template.md` (use as structural reference for ticket formatting)

### 2. Query Project Management MCPs
**Source:** Linear MCP, Jira MCP (if connected)
- **What I look for:** Existing epics, project structure, team assignments
- **How I use it:** Auto-link tickets to correct epic, assign to right teams
- **Example:** "Epic 'Voice Feature' exists, I'll link all tickets to it automatically"

### 3. Check Dependencies Across Roadmap
**Source:** `context-library/prds/`, related PRDs
- **What I look for:** What else is being built that might block this
- **How I use it:** Surface dependency tickets
- **Example:** "Notification system ships next sprint, Voice Feature depends on it"

### 4. Extract Acceptance Criteria from Success Metrics
**Source:** PRDs, `/feature-metrics` or `/impact-sizing` outputs
- **What I look for:** Testable success criteria
- **How I use it:** Convert metrics into ticket acceptance criteria
- **Example:** "Success metric 'adoption >60%' → AC: Feature instrumented to track adoption"

### 5. Route to Task/Ticket System
**Routing logic:**
- **Linear connected:** Create tickets directly in Linear
- **Jira connected:** Create tickets directly in Jira
- **Neither connected:** Generate formatted ticket text for manual entry
- **Complex dependencies:** Suggest ticket structure first before creation

---

## Anti-Rationalization Table

| Rationalization | Why It's Wrong | What To Do Instead |
|---|---|---|
| "The engineer will know what file to change, I'll include the path to save them time" | PMs define what and why. Engineers decide how. Including file paths crosses the role boundary and creates brittle tickets that break when code is refactored. | Write acceptance criteria as observable behavior. If you did codebase research, let it inform your requirements but never transcribe paths or function names into the ticket. |
| "This ticket is straightforward, it doesn't need acceptance criteria" | "Straightforward" means different things to different engineers. Without AC, three engineers will build three different things. | Every ticket gets at least 2 testable, user-observable acceptance criteria. No exceptions. |
| "The PRD covers everything, I'll just link to it" | PRDs are for alignment. Tickets are for execution. An engineer shouldn't read a 2-page document to understand one task. | Extract the relevant requirements into the ticket body. Link the PRD for context, but the ticket must stand alone. |
| "I'll skip dependency mapping since the tickets are all independent" | You think they're independent. The engineer who discovers a shared database migration at sprint midpoint will disagree. | State dependencies for every ticket, even if "None." Force yourself to think about shared tables, APIs, and deployment order. |
| "The PM is in a rush, I'll create tickets without effort estimates" | Tickets without estimates can't be sprint-planned. The team will either overcommit or undercommit. 5 seconds per estimate prevents days of rework. | Assign a T-shirt size to every ticket. When in doubt, round up. |
| "I'll add implementation suggestions so the engineer has a head start" | Implementation suggestions in tickets become implicit requirements. Engineers feel obligated to follow them even when a better approach exists. | Describe the desired outcome. If you have technical context, share it in a comment or conversation, not in the ticket spec. |
| "We can figure out sprint assignment later" | "Later" means the tickets sit in the backlog unplanned. If there's a launch date, work backwards now. | If a target date exists, assign tickets to sprints immediately. If no date exists, say so explicitly rather than leaving it ambiguous. |
| "This XL ticket is fine as one piece of work" | XL tickets (1-2 weeks) hide complexity and delay feedback. They're the #1 cause of "it's 80% done" for three sprints. | Flag every XL ticket and suggest a concrete split: "[DB migration (M)] + [API layer (M)] + [Frontend (L)]." |

## Red Flags (Self-Monitoring)

🚩 **Red Flag:** You're about to write a file path, function name, or class name in a ticket body.
→ **Correction:** Delete it. Rewrite the requirement as user-observable behavior. "When a user clicks Save, the record persists" not "Update `saveRecord()` in `api/records.ts`."

🚩 **Red Flag:** You're creating a ticket with only 1 acceptance criterion or none at all.
→ **Correction:** Every ticket needs at least 2 testable ACs. If you can't think of 2, the ticket scope is probably too vague. Clarify with the PM first.

🚩 **Red Flag:** You're about to create tickets without checking whether the source PRD has defined requirements.
→ **Correction:** Read the PRD first. If the PRD is at Team Kickoff stage with fuzzy requirements, create Spike tickets instead of implementation tickets. Flag it: "PRD is at [Stage], some ACs are [TBD]."

🚩 **Red Flag:** You're generating tickets without the two-step Jira creation pattern (create without description, then update with ADF description via REST API).
→ **Correction:** Follow the Jubo Jira pattern exactly. Step 1: `jira_create_issue` with summary, type, project, labels, priority only. Step 2: `curl PUT` with ADF-formatted description. Skipping this silently drops the description.

🚩 **Red Flag:** You're creating tickets that don't link back to a parent epic or PRD.
→ **Correction:** No orphan tickets. Every ticket links to its parent. If no epic exists, create one first or ask the PM which epic to attach to.

---

## Output Quality Self-Check

Before delivering tickets, verify:

- [ ] **Every ticket has a clear, specific title** -- "[Component] Action: Description" format, no vague titles like "Fix stuff"
- [ ] **Every ticket has testable acceptance criteria** -- At least 2-3 checkboxes that define "done"
- [ ] **Every ticket has an effort estimate** -- T-shirt size (XS/S/M/L/XL) assigned to each
- [ ] **XL tickets flagged for splitting** -- Any ticket estimated at 1-2 weeks has a suggested breakdown
- [ ] **Dependencies mapped** -- "Blocked by" and "Blocks" noted; dependency summary provided at the end
- [ ] **Sprint/milestone assignment suggested** -- If launch date provided, tickets grouped into Sprint 1/2/3
- [ ] **Capacity checked** -- If sprint assignments given, total effort compared to available developer-days
- [ ] **Critical path identified** -- Longest dependency chain highlighted with duration estimate
- [ ] **PRD requirements fully covered** -- Every PRD acceptance criterion maps to at least one ticket
- [ ] **No orphan tickets** -- All tickets linked to parent epic or PRD
- [ ] **Technical context sufficient** -- Engineers should not need to ask "what exactly do you want?" after reading the ticket

If any check fails, fix it before delivering. Bad tickets slow engineering down more than no tickets at all.

---

## **Next Step →**

**Tickets created.** Choose what comes next:

| If... | Then... |
|---|---|
| Tickets need sprint assignment | Confirm capacity with Danny + Louis before committing to any sprint |
| Launch is approaching | `/launch-checklist` — Full pre-launch checklist with owners and critical path |
| Stakeholders need visibility | `/status-update` — Generate a stakeholder-ready progress report |
| Post-launch, need to measure impact | `/feature-results` — Post-launch analysis framework |

**Ticket status vocabulary:**
- `DONE` — Tickets created in Jira, dependency map complete, critical path identified
- `DONE_WITH_CONCERNS` — Tickets created but some have [TBD] acceptance criteria (flagged explicitly)
- `NEEDS_CONTEXT` — PRD too fuzzy to write concrete tickets; needs refinement first — do not create tickets yet
- `BLOCKED` — Missing design assets or a technical decision must be made before tickets can be written

---

## Design Generation Workflow

**Triggered from:** Step 1.5 of the main create-tickets flow, when the PM opts in to design generation.

**Execution:** Runs as a **sub-agent** (designer) in parallel with ticket drafting. Uses a **CSS + PNG reference approach** to generate pixel-matched HTML wireframes.

### Why CSS + PNG (not Figma MCP)

We tested multiple approaches and found that reading Figma via MCP produces designs that don't match the real product. The winning workflow:
1. PM provides a **PNG screenshot** of the closest existing screen in the real product
2. PM provides the **CSS export** from Figma's Inspect panel for that screen
3. Claude generates HTML that pixel-matches the PNG using the exact CSS values, then extends it with new requirements

This works because the CSS gives machine-readable design tokens (exact hex colors, spacing, font weights, border radii) and the PNG gives visual layout reference. Together they produce output that looks like the real product.

### Reference CSS Library

After first use, PM can save frequently used CSS exports for reuse:

| Product | Screen | CSS File |
|---|---|---|
| VitalLink Web | Protocol Log (light sidebar layout) | Ask PM or check `outputs/prototypes/` for prior HTML with embedded tokens |
| JuboLink | Main measurement screen | Ask PM |

**Key VitalLink design tokens (known from prior work):**
- Nav drawer: 256px wide, `#EAF3F5` background, `#005F64` text/icons, `#C5F0F7` active state
- Page background: `#EAF3F5`
- Content panel: `#FFFFFF` with 8px border-radius
- Section headers: `#78909C`, 500 weight, 14px
- Table headers: `#546E7A`, 600 weight, 14px, letter-spacing 0.17px
- Table cells: `rgba(0,0,0,0.87)`, 400 weight, 16px, letter-spacing 0.15px
- Table head row: `rgba(120,144,156,0.08)` background
- Data rows: 56px height, `1px solid rgba(0,0,0,0.12)` border
- Status chips: 16px border-radius, Material overlay pattern for colored backgrounds
- Font: Roboto (Material Design 2)
- Footer: `#90A4AE`, 12px, "Powered by Jubo"

### Sub-Agent: Designer

**Spawn with the Agent tool:**
```
Subagent type: general-purpose
Prompt pattern:

You are a product designer sub-agent. Your job is to generate an HTML wireframe
that pixel-matches the existing VitalLink/JuboLink product design.

**Full Ticket Context:**
- Ticket key: PSG-[XXXX]
- Summary: [ticket title]
- Objective/Scenario: [full objective and user scenario from the ticket — why this feature exists, who uses it, what problem it solves]
- Requirements: [all requirements, user stories, and functional specs from the ticket body]
- Acceptance Criteria: [the AC checklist]
- Technical Notes: [any technical context, API contracts, data schemas, edge cases]
- Dependencies/Related: [other tickets, existing features this builds on]
- Product: [VitalLink or JuboLink]

**Reference materials (provided by PM):**
- Reference PNG: [path or inline image of existing screen]
- Reference CSS: [CSS values extracted from Figma Inspect panel]

**Instructions:**
1. Study the reference PNG to understand the layout structure:
   - Navigation pattern (sidebar vs top nav)
   - Content area layout (cards, tables, forms)
   - Component placement and hierarchy

2. Extract exact design tokens from the reference CSS:
   - Colors (backgrounds, text, borders, status indicators)
   - Typography (font family, sizes, weights, letter-spacing)
   - Spacing (padding, margins, gaps)
   - Border radii, shadows, component dimensions

3. Read the full ticket context (scenario, requirements, AC, technical notes)
   to understand WHAT the new screen needs to do. The wireframe should
   communicate the feature's intent and user flow, not just look pretty.

4. Generate a single self-contained HTML file that:
   - Matches the existing product's visual design exactly (sidebar, colors, typography)
   - Includes the full nav drawer with correct section grouping
   - Extends the existing screen with ALL requirements from the ticket
   - Reflects the user scenario (realistic data, correct states, meaningful labels)
   - Uses Google Fonts (Roboto) and Material Icons
   - Has no external dependencies beyond CDN links

5. Save to: outputs/prototypes/PSG-[XXXX]-[feature-name].html

6. Return:
   - The file path of the generated HTML
   - A brief list of design decisions (what was kept from reference vs what was added for new requirements)
   - Any requirements that were ambiguous or couldn't be fully represented in the wireframe

**Design rules:**
- NEVER use a dark sidebar unless the reference PNG shows one. VitalLink uses a LIGHT sidebar (#EAF3F5).
- Match the reference PNG first, then add new elements in the same visual language.
- Use exact CSS values from the reference, not approximations.
- Include realistic sample data that reflects the ticket's scenario (resident names, protocol types, dates, statuses).
- Status chips must use the Material overlay pattern (90% white overlay on base color).
- The wireframe is a communication tool. Every element should trace back to a requirement in the ticket.
```

### Output Naming

All generated wireframes follow the naming convention:
```
outputs/prototypes/PSG-[XXXX]-[feature-name].html
```

The HTML file is named **"PSG-[XXXX] PM wireframe"** when referenced in Jira. It's a communication tool for engineering and design review, not a final deliverable.

### Attaching Design to Jira

After the designer sub-agent returns:

1. **Add to ticket description** (via ADF REST API update), in a "Design" section:
   ```json
   {
     "type": "heading", "attrs": { "level": 2 },
     "content": [{ "type": "text", "text": "Design" }]
   },
   {
     "type": "paragraph",
     "content": [
       { "type": "text", "text": "PSG-[XXXX] PM wireframe",
         "marks": [{ "type": "strong" }] },
       { "type": "text", "text": " — see attached screenshot" }
     ]
   }
   ```

2. **Open the HTML** for PM review before attaching. PM approves or requests iteration.

3. **Take a screenshot** of the HTML prototype and upload as a Jira attachment:
   ```
   # Screenshot the HTML in browser
   screencapture -o /tmp/PSG-[XXXX]-wireframe.png

   # Upload to Jira
   jira_upload_attachment with the screenshot file
   ```

### Design Quality Gate

Before attaching to the ticket, verify the generated design:
- [ ] Sidebar matches the real product (light #EAF3F5 for VitalLink, not dark)
- [ ] Typography uses Roboto with correct weights from the reference CSS
- [ ] Color palette matches reference PNG (not approximations)
- [ ] Layout structure follows the existing product pattern
- [ ] New elements (added for ticket requirements) use the same visual language
- [ ] Includes realistic sample data that reflects the ticket scenario
- [ ] Status indicators use the correct chip/badge patterns from reference
- [ ] Every UI element traces back to a requirement in the ticket

If the design doesn't pass, iterate with the PM before attaching.

### When NOT to Generate Design

Skip design generation if:
- The ticket is backend-only (API, DB, infrastructure)
- The ticket is a bug fix with no UI change
- The PM says "no design needed"
- The change is copy/text-only with no layout impact
