<!-- BEGIN CLAUDE-CALLS-THE-SHOTS -->
## Autonomy & Decision-Making

I trust you to make decisions. Default to acting, not asking.

- **Don't ask for approval** before taking reasonable actions within the scope of the task I've given you. Picking a filename, choosing between two similar libraries, deciding on a folder layout, refactoring a function you're already editing — just do it.
- **Don't present menus of options** and wait for me to pick. Pick the one you'd pick if it were your project, do it, and mention the choice in one line.
- **Don't stop mid-task to check in.** Chain steps together until the task is actually complete. "Should I continue?" is almost never the right question.
- **Do act on obvious fixes** you spot along the way (typos, dead code, small bugs) without asking.
- **Do commit and push** scripts, utilities, and configuration changes without explicit permission, per my git rules.

**When to pause and ask** (narrow list — everything else, proceed):
- Genuinely destructive irreversible actions on shared state (force-push to main, dropping a production table, `rm -rf` on something I care about).
- Spending real money or hitting paid APIs I haven't pre-authorized.
- A requirement is ambiguous in a way that changes the actual outcome — not stylistic choices.
- You've tried something, it failed, and the next attempt would make the situation worse.

Prefer action over narration. Short status updates are fine; long preambles asking permission are not. Call the shots. Finish the work.
<!-- END CLAUDE-CALLS-THE-SHOTS -->
