---
name: skill-trim
description: Run after any session where the agent got corrected, or every couple of weeks as upkeep. Reads back the whole session (even the part that got compacted), finds what actually caused each mistake, and proposes numbered fixes that delete or sharpen lines before adding any. Also trims MEMORY.md to size and cleans up the skills library itself (duplicates, dead skills, skills that never trigger). Nothing changes until the user approves by number.
---

# skill-trim

Rules pile up. Piles get ignored. Every time something goes wrong, the easy move is to add a rule. Do that for a month and your files are twice as long and the agent's worse. This skill goes the other way: find the real cause, fix it at the right spot, and leave the files shorter than you found them.

## Two modes

- **Review (default).** Read, diagnose, propose. Change nothing. "Run skill-trim" only ever means review.
- **Apply.** Only after the user names numbers ("apply 1, 3 and 4"). Apply exactly those, nothing else.

## When to run

- After a session with one or more corrections.
- When the user says "it keeps doing that".
- When `MEMORY.md` is near 8,000 characters.
- Every couple of weeks, as a sweep of the whole skills folder.

## 1. Get the real evidence

Don't work from memory or a summary. Summaries drop exactly the stuff you need.

1. **The chat itself first.** Ask the user to paste the chat (or the part where things went wrong). Never work from memory.
2. **No full chat?** Use today's note in `memory/` and say clearly at the top of your report that you only saw part of the session.
3. **Add the notes.** Pull every THEN / CORRECTION / NOW entry from today's and yesterday's notes.

Don't copy transcripts into any file in this folder.

## 2. List what went wrong

One line each: what the agent did, what the user wanted, the turn number. Count these as mistakes:

- Corrections and "no, I said..."
- Drafts the user threw out.
- Questions the agent didn't need to ask.
- The same failing step tried over and over.
- Things the agent forgot after a compaction.
- Work the user had to do that the agent could've done.

## 3. Find the cause, not the symptom

For each mistake, find the line, file or step that made it happen. Read every file that could own it **in full**. A quoted line out of context will fool you. Then pick one cause:

| Cause | Fix |
|---|---|
| A line was wrong or out of date | Rewrite or delete it |
| A line was vague, so the agent guessed | Rewrite it to be specific |
| Two lines fought each other | Keep one, delete the other |
| The right skill existed but never got loaded | Fix that skill's `description` so it triggers. Don't copy its rules anywhere else |
| A script, tool or source file gave bad info | Fix the script or source, not the instructions |
| The rule was clear and the agent just ignored it | **No change.** Saying it twice isn't a fix. If it keeps happening, make the line shorter or move it higher |
| The user made a one-off taste call | **No change.** Not every choice is a rule |
| Nothing covers it, and it'll come back | Add one line |

Treat the agent's own explanation of its mistake as a guess, not proof. Check it against the transcript.

## 4. Fix it in the narrowest place

Put the fix in the most specific file that controls the problem:

1. The source data or script that was wrong.
2. The one skill that owns the task.
3. A shared file for a few related skills.
4. `AGENTS.md`, `SOUL.md` or `MEMORY.md`. **Last resort only:** it loads every single turn, so a line here has to earn its spot.

## 5. Sweep for clutter

While you're in there, check the files you read for:

- Duplicates (same idea, different words). Merge them.
- Contradictions. Keep the newer one, unless the user said otherwise.
- Stale facts: old dates, finished projects, people who've moved on.
- Orders to self dressed up as facts.

**Library sweep** (the every-couple-of-weeks run): look across all of `skills/`:

- Two skills doing the same job? Merge into one and delete the other.
- A skill that hasn't been used in months, or whose task is gone? Propose deleting it.
- A description too vague to ever trigger? Rewrite it so it says when to use it.

**Memory size:** if `MEMORY.md` is over about 8,000 characters, propose deleting the stalest lines until it isn't.

## 6. Check every fix before you propose it

Replay the original mistake against the changed file. Ask: would the agent have done it right this time? If you can't say yes, it's not the fix yet. Keep digging.

## Output

A short numbered list, then the totals. Nothing else.

```
Coverage: full transcript (412 turns, compacted twice) / partial (notes only)

1. DELETE  skills/emails/SKILL.md: "<the line>"
   Cause: told the agent to always ask for a subject line, so it asked 3 times (turns 14, 40, 88).
2. REWRITE MEMORY.md: "<old>" -> "<new>"
   Cause: vague, the agent guessed the wrong price list (turn 61).
3. NO CHANGE  turn 102: the rule was in AGENTS.md and clear; execution miss.
4. ADD     skills/invoices/SKILL.md: "<one line>"
   Cause: nothing covers supplier credits, and it'll come back.

Files: 3 touched. Lines: -9 +1. MEMORY.md: 8,410 -> 7,620 characters.
```

Rules for the list:

- **One ADD max.** If you want two, you haven't found the root cause yet.
- Lines removed should beat lines added. If they don't, say why.
- No mistakes and no clutter? Say "Nothing to change." Don't invent work.

## Apply

When the user approves numbers:

1. Make exactly those changes.
2. Copy every deleted or rewritten line, word for word, into `memory/trim-log.md` under today's date, so nothing's ever truly lost and any change can be undone.
3. Add one line to today's note: what changed and why.
4. Read the changed files back to confirm.
