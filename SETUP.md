# Setup (once per machine)

1. Put this folder somewhere stable, e.g. `~/dev-templates` (ideally its own Git repo).
2. Global rules for Claude Code:
   cp ~/dev-templates/explaining.md ~/.claude/explaining.md
   cp ~/dev-templates/global/CLAUDE.md ~/.claude/CLAUDE.md
3. Shell settings (~/.zshrc or ~/.bashrc):
   export TEMPLATES_DIR=~/dev-templates
   export GIT_REMOTE_BASE=git@<git-host>:<group-or-user>   # leave unset for local-only repos
   export REPO_LIST=~/repos.txt                            # optional, for sync-mirror.sh
   alias new-task="$TEMPLATES_DIR/new-task.sh"
4. New repo: `new-task <repo-name> "<one-line purpose>"`, then fill the <...> fields in CLAUDE.md.
5. After cloning an existing repo on another machine: `git config core.hooksPath .githooks`.
6. Project-specific terms go into that repo's docs/glossary.md, never into these templates.

# Files
| File | Goes to | Purpose |
|---|---|---|
| CLAUDE.md | <repo>/CLAUDE.md | question, done-criterion, session start, research/coding/git rules |
| explaining.md | <repo>/.claude/explaining.md and ~/.claude/ | no invented terms, concrete before abstract |
| glossary.md | <repo>/docs/glossary.md | approved terms and terms not to use (starts empty) |
| PROGRESS.md | <repo>/PROGRESS.md | status, next steps, failed approaches, key numbers, changes, log |
| wrap.md | <repo>/.claude/commands/wrap.md | /wrap: end-of-session update, commit, push |
| githooks/pre-commit | <repo>/.githooks/pre-commit | blocks files > 5 MB and data formats |
| gitignore, README.md | <repo>/ | defaults |
| global/CLAUDE.md | ~/.claude/CLAUDE.md | applies explaining.md outside repos |
| new-task.sh | (run it) | creates a repo from these templates |
| sync-mirror.sh | (run it) | copies repos from one Git host to another (e.g. GitLab -> GitHub) |
