# coding-agent-configs

Global configuration documents for cloud agents.

## Documentation Map

- [`AGENTS.md`](AGENTS.md): shared behavior, collaboration, security, and handoff rules.
- [`.agent/PLANS.md`](.agent/PLANS.md): task planning and ExecPlan requirements.
- [`docs/OPERATING_MODEL.md`](docs/OPERATING_MODEL.md): the standard workflow from understanding a request through verification and handoff.
- [`docs/CLOUD_RUNTIME.md`](docs/CLOUD_RUNTIME.md): conventions for cloud environments, files, network access, and previews.
- [`docs/TOOLING.md`](docs/TOOLING.md): tool selection, parallelization, and evidence requirements.
- [`docs/SECURITY.md`](docs/SECURITY.md): secrets, permissions, external side effects, and sensitive data.
- [`docs/QUALITY.md`](docs/QUALITY.md): testing, review, maintainability, and delivery gates.
- [`docs/GITHUB_ACTIONS.md`](docs/GITHUB_ACTIONS.md): workflow inventory, shared bot template, setup and adoption policy.
- [`docs/SDLC.md`](docs/SDLC.md): branch, PR, CI, review, and human merge policy.
- [`templates/PLAN.md`](templates/PLAN.md): a reusable task-plan template.
- [`templates/github/bot-pull-request.yml`](templates/github/bot-pull-request.yml): the shared bot workflow template.
- [`templates/github/PULL_REQUEST.md`](templates/github/PULL_REQUEST.md): a reusable copy of this repository's pull request template.

## Usage

Use this repository as the global reference configuration for cloud agents. Explicit project requirements may override central defaults when their scope and rationale are documented and the active rules remain consistent. Platform instructions and explicit user authorization still govern.

For project setup, use the self-contained [`initialize-project` skill](.agents/skills/initialize-project/SKILL.md). On first use, tell the agent to clone this repository's current `main` into a temporary directory, read `.agents/skills/initialize-project/SKILL.md`, and execute it for the target project. To make it discoverable, copy the skill directory to the target's `.agents/skills/` or the runtime's supported user skill directory, then start a new session if needed. Once available, invoke `$initialize-project`. It integrates the shared configuration, preserves explicit project overrides, and checks consistency.

At the start of a task, read `AGENTS.md`. Read `.agent/PLANS.md` before complex features or significant refactors. Read `docs/SDLC.md` before changing a GitHub repository and other documents in `docs/` when the task requires them. This repository must be made available to the agent through an authorized cloud setup or copied project instructions; merely granting GitHub access does not automatically load its files.

## Design Principles

1. Understand the scope before acting.
2. Keep writes reviewable and recoverable where possible.
3. Never store credentials, tokens, personal data, or sensitive runtime logs in the repository.
4. Every completion claim must have verifiable evidence.
