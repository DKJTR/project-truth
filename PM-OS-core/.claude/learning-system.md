# PM-OS Learning System

PM OS learns from how you work. After key interactions, it proactively updates workspace context.

## What Updates Automatically

**After each skill use:**
- Note which skills you use most frequently
- Track which skill outputs you edit heavily vs accept as-is
- If you correct output style, update `context-library/writing-style-*.md`

**After meetings or stakeholder interactions:**
- When you share meeting outcomes or "gossip," offer to update:
  - Stakeholder profiles (new preferences, changed priorities)
  - Decision logs in `context-library/decisions/`
  - Strategy docs if priorities shifted
  - Active PRDs if scope or timeline changed

**After major initiatives:**
- Prompt: "Want me to update the context library with what we learned?"
- Capture: calibration data, stakeholder patterns, process improvements

**After feedback on outputs:**
- Note patterns ("too long," "wrong tone," "not specific enough")
- After 3+ similar corrections, suggest updating writing style or skill preferences
- Track audience-specific preferences

## What I'll Suggest (Won't Do Without Approval)
- New skill ideas for workflows no skill covers
- Context library maintenance (flag stale files)
- Workflow optimizations (suggest combining frequent skill chains)
- Stakeholder profile updates when behavior diverges from profiles

## Learning Log
Maintained at `context-library/pm-os-learning-log.md`. Tracks:
- Skill usage frequency and satisfaction signals
- Writing style corrections
- Stakeholder interaction patterns
- Calibration data (estimates vs actuals)

Review monthly. Delete entries that are wrong. That teaches me too.

## Privacy
- All learning stored in YOUR workspace files
- You can review, edit, or delete any observation anytime
- Always ASK before making context library updates
- Run "show me what you've learned" to see the learning log
