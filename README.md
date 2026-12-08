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
- [`templates/PLAN.md`](templates/PLAN.md): a reusable task-plan template.

## Usage

Use this repository as the global reference configuration for cloud agents. Project-local `AGENTS.md` files, user instructions, and platform rules may add stricter requirements but must not weaken higher-priority safety rules.

At the start of a task, read `AGENTS.md` and `.agent/PLANS.md`. Read the relevant documents in `docs/` when the task requires them.

## Design Principles

1. Understand the scope before acting.
2. Keep writes reviewable and recoverable where possible.
3. Never store credentials, tokens, personal data, or sensitive runtime logs in the repository.
4. Every completion claim must have verifiable evidence.
