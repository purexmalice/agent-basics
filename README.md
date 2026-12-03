# Agent Basics

This is a folder of plain text files. Your AI agent reads them at the start of every chat, so it remembers who you are and what you're working on. The memory lives in your files, not inside any app, so you can switch AI tools and keep everything.

## What this is, in plain words

- A folder of plain text files. No code, nothing to install, nothing that runs by itself.
- Your AI agent reads the rules and notes in it, and writes notes back. You can read, edit or delete any line.
- Whatever AI tool you open the folder in reads those files, so don't put anything in them you wouldn't tell that tool.
- It's made by Electric Head (electrichead.ai) and it's free. `AGENTS.md` is the whole set of rules. It's short, so read it first.
- It's built for an agent that can open a folder: [Codex](https://chatgpt.com/download), [Claude Code](https://claude.com/download) or [Grok Build](https://grok.com/product/build). A plain chat can't keep it, so get one of those first. Electric Head's newer kit, First Agent (electrichead.ai/get/agent), sets all of this up for you.

## Set it up in 2 minutes

1. Drop this whole folder into one project folder. Start small: one folder for one area of your life or work. Keep it out of your home folder.
2. Open your agent (Codex, Claude Code, Grok Build, or anything that reads AGENTS.md or CLAUDE.md) inside that folder.
3. Say: "Set me up." It reads `AGENTS.md` and `SETUP-PROMPT.md` and starts the interview itself.

The agent will ask you a few questions (10 or fewer), then fill in `USER.md`, `SOUL.md` and `MEMORY.md` for you. Answer like you're texting a friend. That's it.

From then on, every new chat starts by reading those files. You don't have to re-explain yourself.

## If you use Claude Code

Claude Code looks for a file called `CLAUDE.md`. This kit ships one that points to `AGENTS.md`, so it works as is. If you'd rather have one single file, ask your agent: "Replace CLAUDE.md with a link to AGENTS.md."

## How to move it to another AI

This is the whole point. Your memory isn't the app. Your memory is the folder.

1. Open the new tool (Codex, Claude Code, whatever's next) in the same folder.
2. Say: "Read AGENTS.md and follow it."
3. Done. Same memory, same rules. The new model may word things a little differently.

Codex reads `AGENTS.md` on its own. Claude Code reads `CLAUDE.md`, which points to the same file.

## What's in the folder

- `AGENTS.md`: the rules the agent follows every session. One file, every tool.
- `CLAUDE.md`: a one-line pointer to AGENTS.md for Claude Code.
- `SOUL.md`: who the agent is. Its voice, its values, its limits.
- `USER.md`: who you are and how you like to work.
- `MEMORY.md`: the short list of things worth remembering. Kept small on purpose.
- `memory/`: daily notes. The agent writes a line or two as things happen.
- `skills/`: repeatable procedures the agent can follow. Comes with one, `skill-trim`.

## What to back up

Back up the whole folder. It's small and it's everything. Put it in a cloud drive, a private Git repo, or just copy it to a USB stick now and then.

If you ever lose the folder, the agent forgets you. If you keep the folder, it doesn't.

## A few tips

- Edit the files yourself whenever you want. They're yours. Plain text, no lock-in.
- If the agent gets something wrong, tell it. It'll write down the correction so it doesn't repeat the mistake.
- Never paste passwords, API keys or card numbers into chat or into these files. The agent is told not to store them, but don't test it.
- Every few weeks, ask the agent to run the `skill-trim` skill on `MEMORY.md`. It cleans out stale and duplicate lines.

## Use it for anything

Works for a business, a side project, school, a book, a job search, a house renovation. One folder per area of your life works well. Copy the kit as many times as you like.

It's free. Share it with anyone who wants it.

It's open source, MIT license. Every file is here: https://github.com/purexmalice/agent-basics

More free tools: electrichead.ai/get
