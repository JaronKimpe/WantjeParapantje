# WantjeParapantje

## OpenSpec setup

Requires Node.js 20.19 or newer.

Install the CLI, then initialise OpenSpec from the repo root:

```powershell
npm install -g @fission-ai/openspec@latest
openspec init --tools claude
```

Run `openspec init` without `--tools` to choose your AI tools interactively.

This creates:

- `openspec/`: `specs/` holds the current behaviour of the system, `changes/` holds proposed changes.
- The `openspec-*` skills for Claude Code. Depending on your OpenSpec setup, these go in your user folder (`~/.claude/skills`) or in the repo (`.claude/skills`). If they're in your user folder, they aren't shared through git, so each developer needs to run the setup.

Restart Claude Code if it doesn't pick up the new skills. Optionally, describe the tech stack and conventions in `openspec/config.yaml`.

### Workflow

1. `/openspec-propose "what you want to build"`: create a change proposal.
2. `/openspec-apply-change`: implement the change.
3. `/openspec-archive-change`: archive the completed change.

### Updating

After upgrading the CLI, refresh the generated files from the repo root:

```powershell
openspec update
```

### Troubleshooting

- If PowerShell blocks `openspec` with an execution policy error, use `openspec.cmd` instead.
- If `/openspec-propose` doesn't show up, try `/opsx:propose`. Some OpenSpec setups install commands under that prefix.

## Matt Pocock skills

[Matt Pocock's skills](https://github.com/mattpocock/skills) for Claude Code are installed in `.claude/skills`, with their sources recorded in `skills-lock.json`. Commit both so everyone gets them with the repo.

Run `/setup-matt-pocock-skills` once for this repo before using the engineering skills. It configures the issue tracker, triage labels and domain docs.

Some useful starting points:

- `/ask-matt`: find out which skill fits your situation.
- `/grill-me`: get interviewed about a plan or design to sharpen it.
- `/tdd`: build a feature or fix a bug test-first.
- `/diagnosing-bugs`: work through a hard bug or performance regression.
- `/improve-codebase-architecture`: find opportunities to improve the code structure.

To see all available skills, or add another one:

```powershell
npx skills@latest add mattpocock/skills --list
npx skills@latest add mattpocock/skills --skill <name> --agent claude-code --copy
```

Skills run with the agent's full permissions, so review them before adding or updating.
