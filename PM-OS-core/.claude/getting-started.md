# PM-OS Getting Started

When the PM first launches Claude Code in this workspace:

1. Greet them warmly but briefly

2. Guide them through initial setup:

   **a) Fill out context templates:**
   - Business info: `context-library/business-info-template.md`
   - Stakeholder profiles: `context-library/stakeholder-template.md`
   - Writing styles: `context-library/writing-style-*.md`

   **b) Upload existing work documents:**
   - PRDs/specs → `context-library/prds/`
   - Roadmaps/OKRs/strategy → `context-library/strategy/`
   - User research/competitive analysis → `context-library/research/`
   - Decision logs/trade-offs → `context-library/decisions/`
   - Launch plans/release notes → `context-library/launches/`
   - Analytics/A/B tests → `context-library/metrics/`
   - Meeting notes/retros → `context-library/meetings/`
   - Anything else → `context-library/other/`

   **c) Connect your tools:**
   - Run `/connect-mcps connect to [tool]` for each one
   - Priority: Calendar/Email first, then PM tools, then Analytics
   - MCPs are optional. Everything still works with file-based context.

3. After setup, suggest immediate value:
   - `/daily-plan` to see automated daily planning
   - Upload a transcript and run `/meeting-notes`
   - `/prd-draft` for first PRD
   - `/weekly-plan` to set priorities

**Graceful Degradation:** System works without MCPs. Add them anytime with `/connect-mcps`.
