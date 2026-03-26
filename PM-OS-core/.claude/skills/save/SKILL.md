---
name: save
description: Commit and push all staged changes to GitHub with a smart auto-generated message
disable-model-invocation: true
tools: Bash
---

Commit and push all current changes in the PM-OS repo to GitHub.

## Steps

1. Run `git status --short` to see what changed
2. Run `git diff --cached --stat` to see what's staged
3. If nothing staged, run `git add -A` first
4. Generate a commit message based on what actually changed:
   - If only `outputs/` files changed: `"outputs: <brief description of files>"`
   - If `context-library/` files changed: `"context: update <which files>"`
   - If skills or sub-agents changed: `"feat: <what was added/changed>"`
   - If CLAUDE.md changed: `"config: update CLAUDE.md — <what changed>"`
   - If mixed: `"update: <concise summary of the session's work>"`
5. Run the commit with that message + Co-Authored-By trailer
6. Run `git push`
7. Confirm with the commit hash and a one-line summary of what was pushed

## Rules
- Never use generic messages like "update files" or "changes"
- The message should tell a future reader what actually happened in this session
- If there's nothing to commit (`git status` is clean), say so and skip
- If push fails due to buffer, retry with `git -c http.postBuffer=157286400 push`

## Format
```
git add -A
git commit -m "type: description\n\nCo-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>"
git push
```
