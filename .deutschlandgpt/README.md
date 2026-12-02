# .deutschlandgpt

This folder controls how DeutschlandGPT Code works in the "bips-typst" workspace.
DeutschlandGPT Code reads it automatically.
Project instructions live in `AGENTS.md` at the repo root, read through the `CLAUDE.md` symlink.

## Folders

- **skills**: project skills, one Markdown file each, with an optional `description:` line in the header. The agent sees the name and the description and reads the file when it needs to.
- **commands**: project slash commands. A file `deploy.md` becomes `/deploy`; `$ARGUMENTS` inserts the arguments passed.
- **plans**: written by the agent in plan mode (gitignored).
- **reviews**: written by `/code-review` (gitignored).
