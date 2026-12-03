# skills/

A skill is a saved procedure the agent can follow, so you don't explain the same thing twice.

To add one:

1. Make a folder: `skills/<short-name>/`
2. Inside it, make `SKILL.md` that starts with a header holding `name` and `description` (what it does and when to use it).
3. Below the header, write the steps in plain language. Short and specific beats long and vague.
4. Tell the agent it exists, or just let it find it. AGENTS.md tells it to check `skills/` before starting a task.

You can also ask the agent: "Save what we just did as a skill."

Included: `skill-trim`. After a rough session it reads the whole chat back, finds what caused each mistake, and proposes numbered fixes that cut before they add. It also trims MEMORY.md and cleans up the skills folder. For the full read, paste the chat in.
