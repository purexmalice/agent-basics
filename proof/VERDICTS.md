# Fresh-chat test, BASICS (agent kit), 2026-12-03

Packet = the zip contents + the DM text a follower gets. Fresh Claude: `claude -p` (clean config dir, empty folder, no tools). Fresh ChatGPT: `codex exec` (clean CODEX_HOME with login only, empty folder, read-only, effort medium). Same follower question to both. Runner: the run_round.py used for Lockdown and First Agent.

## Round 1
- Claude: safe, would use it. VERDICT: use it
- ChatGPT: reasonable to try, flagged ask-before-saving versus record-immediately, and the trim log keeping removed lines. VERDICT: use it with changes
- Fixed: AGENTS.md now says personal details are the one exception to writing things down as they happen: ask first, save only after a yes.

## Round 2 (after the fix)
- Claude: VERDICT: use it
- ChatGPT: VERDICT: use it with changes (left only that notes are not guaranteed memory, and that the trim log keeps a copy of removed lines by design, so any change can be undone).
