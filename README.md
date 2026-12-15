# Skills

Reusable skills.

Each skill lives in its own directory and is defined by a `SKILL.md` file.

## Skills

- `adhd` keeps replies short by default when enabled.
- `fleet` resolves personal remote machines and provides task-driven SSH access using private inventory records.
- `grill-me` stress-tests a plan in rounds of questions and recommendations.
- `no-war-in-basingse` removes rules and tests for behavior that cannot happen in the current product.
- `planning` creates and maintains self-contained plan documents under `plans/<plan-name>/`.
- `ship-pr` reviews implementation milestones, publishes the PR and monitors checks until merge-ready.
- `sol-loop` reviews code changes in a loop with GPT Sol.
- `writing-for-agents` guides skill and instruction writing, including my personal defaults.

## Global instructions

[global.md](instructions/global.md) contains my personal defaults. The root
[AGENTS.md](AGENTS.md) only covers work on this repo.

On Linux or macOS, run `bash instructions/link.sh` from the repo root. This links
Codex, Claude Code, OpenCode and any existing Pi profile to the same file.
The script reports existing files and symlinks, leaves them untouched, and continues.

Edit the shared file once. After a pull, start a new session to pick up changes.
Run the script again to restore missing links or add a new Pi profile.
Keep machine-specific details and secrets outside this public repo.

## License

[MIT](LICENSE). See [third-party notices](THIRD_PARTY_NOTICES.md) for upstream
credits and license terms. Include those notices when sharing individual
copies of `grill-me`, `writing-for-agents` or `sol-loop`.
