# Skill Registry — auto-dashboard

Generated: 2026-04-30
Project: auto-dashboard (Flutter/Dart — automotive maintenance app, AR market)

## User Skills

| Skill | Trigger | Path |
|-------|---------|------|
| go-testing | Go tests, Bubbletea TUI testing, teatest | `~/.claude/skills/go-testing/SKILL.md` |
| skill-creator | Create new AI skills, agent instructions | `~/.claude/skills/skill-creator/SKILL.md` |
| branch-pr | Creating PRs, preparing changes for review | `~/.claude/skills/branch-pr/SKILL.md` |
| issue-creation | Creating GitHub issues, reporting bugs, requesting features | `~/.claude/skills/issue-creation/SKILL.md` |
| judgment-day | Adversarial review, parallel blind judges | `~/.claude/skills/judgment-day/SKILL.md` |

## Project Conventions

| Source | Path | Notes |
|--------|------|-------|
| (none) | — | No project-level CLAUDE.md or convention files detected |

## Compact Rules

### branch-pr
- Follow issue-first enforcement: every PR must reference a GitHub issue
- Use conventional commit prefixes in PR titles

### issue-creation
- Follow issue-first enforcement system
- Create GitHub issues before starting work

### judgment-day
- Launch two independent blind judge sub-agents in parallel
- Synthesize findings, apply fixes, re-judge until both pass or escalate after 2 iterations

## Notes

- `go-testing` skill is NOT relevant to this project (Flutter/Dart stack)
- Project has no code yet — conventions will emerge after scaffolding
- Re-generate this registry after project scaffolding to capture new conventions
