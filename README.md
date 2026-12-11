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
- [`docs/PROJECT_INITIALIZATION.md`](docs/PROJECT_INITIALIZATION.md): first-use setup, skill installation, project overrides, and consistency checks.

## Skills

- [`initialize-project`](.agents/skills/initialize-project/SKILL.md): use when onboarding a project to the shared configuration or reconciling project-specific overrides. Includes a standalone integration procedure; no installer is required.

## Usage

Use this repository as the global reference configuration for cloud agents. Explicit project requirements may override central defaults when their scope and rationale are documented and the active rules remain consistent. Platform instructions and explicit user authorization still govern.

For a new project, follow [project initialization](docs/PROJECT_INITIALIZATION.md). If the skill is already installed, invoke `$initialize-project`; otherwise give the agent the documented clone-and-read entry instruction first.

At the start of a task, read `AGENTS.md`. Read `.agent/PLANS.md` before complex features or significant refactors. Read `docs/SDLC.md` before changing a GitHub repository and other documents in `docs/` when the task requires them. This repository must be made available to the agent through an authorized cloud setup or copied project instructions; merely granting GitHub access does not automatically load its files.

## Design Principles

1. Understand the scope before acting.
2. Keep writes reviewable and recoverable where possible.
3. Never store credentials, tokens, personal data, or sensitive runtime logs in the repository.
4. Every completion claim must have verifiable evidence.
