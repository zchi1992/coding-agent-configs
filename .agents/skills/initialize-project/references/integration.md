# Project integration procedure

## 1. Establish the entry point

This skill can be read directly from a checkout before it is installed. The user supplies the repository URL or installs the skill once into a supported skill directory. A fresh project cannot discover a remote skill merely from its name.

Use `https://github.com/zchi1992/coding-agent-configs.git` as the default source. The repository name is **coding-agent-configs**. Clone current `main` into a uniquely named temporary directory using `mktemp -d` and `git clone --depth 1 --branch main`. If access fails, report the failure and stop dependent installation; do not label integration successful. Keep the clone until verification finishes, then remove only the task-created temporary checkout.

Read applicable target instructions before writing. Inspect `git status`, the current branch, and the default branch. Create a task branch in an existing repository. For a genuinely new directory, initialize Git and a non-default task branch when within the user's project-creation request; report that a remote/PR cannot exist until the remote and base branch exist. Never create an initial remote main commit as an implicit workaround.

## 2. Inspect before choosing an installation method

Read source `AGENTS.md`, `.agent/PLANS.md`, `docs/SDLC.md`, and documents relevant to onboarding. Enumerate the actual tracked configuration and skill directories. Include complete skill packages: `SKILL.md`, references, scripts, assets, and applicable license files. Enumerate declared dependencies as well as files. Skills may be under `.agents/skills/` or a documented `skills/` source directory; reconcile duplicate names before installation.

Check whether `scripts/install-agent-config.sh` actually exists on the selected source. Read its behavior, source selection, and overwrite handling before use. If it overwrites custom project files, fails to support the chosen layout, or does not exist, perform the same integration explicitly through filesystem copies and patches. Do not wait for an unrelated installer PR or invoke a nonexistent script. Read helper scripts before running them; include their local dependencies and repair any relocated paths.

## 3. Default mapping: project-owned active copies

Direct copying is allowed. This layout keeps active rules at familiar project paths and supporting central material in a distinct directory:

| Source | Target | Treatment |
| --- | --- | --- |
| `AGENTS.md` | `AGENTS.md` | Merge central baseline and project rules; preserve the project entry. |
| `.agent/PLANS.md` | `.agent/PLANS.md` | Copy if missing; reconcile existing planning requirements. |
| `docs/` | `.agent/shared/docs/` | Copy supporting documents; apply documented adaptations. |
| `templates/` | `.agent/shared/templates/` | Copy reference templates, not active workflows. |
| `scripts/` | `.agent/shared/scripts/` | Copy helpers; adapt paths and execute only when relevant. |
| each skill package | `.agents/skills/<name>/` | Copy the complete package; one active implementation per name. |

Do not copy `.git/`, caches, credentials, or the source's operational `.github/workflows/`. Account for additional configuration discovered in the inventory with an explicit target or reason for exclusion. Integration covers all available central skill packages; a project replacement counts as an explicit override, not as an upstream installation.

Preserve existing target content. For an identical destination, do nothing. For a differing file, merge the necessary changes with a patch after comparing both contents. Do not follow destination symlinks outside the target or overwrite an unexpected directory/file collision. Keep project-specific documents outside the imported directory when possible. Do not leave a second active `AGENTS.md` in a vendor directory to compete with the root instructions.

Rewrite root instruction references such as `docs/SDLC.md` to `.agent/shared/docs/SDLC.md`. In the target `.agent/PLANS.md`, the central `../templates/PLAN.md` link becomes `shared/templates/PLAN.md`. Repair other Markdown links and prose paths according to the file's actual location. Copied scripts may calculate roots from their own location; adapt and verify those calculations before execution. A shared-repository validation script is not automatically a valid target-project check.

Replace any legacy instruction requiring the central checkout before every task with a local-loading rule: obtain the source only for initial integration or an explicit refresh. Verify normal project work remains possible after the temporary checkout is removed.

## 4. Make overrides explicit

The host's instruction hierarchy always applies. Within the integrated configuration, explicit project requirements override central defaults. An override does not authorize an external action or bypass platform, user, credential, or GitHub restrictions. Preserve the user's branch/PR/human-merge requirements unless the user explicitly changes them.

Write a root `AGENTS.md` section defining this precedence and listing the active local paths. Reconcile imported precedence sentences so they do not still claim central defaults always outrank project requirements. Follow the host's scope rules for nested instruction files. Check nested `AGENTS.md` and host-specific override files for contradictions affecting the task.

Record each override in `.agent/INTEGRATION.md`:

| Source rule | Project rule | Scope | Reason / requirement source | Active locations updated |
| --- | --- | --- | --- | --- |
| Central English documentation default | Chinese user documentation | `docs/user/` only | Explicit project requirement | Root language section; affected shared guidance |

Do not invent project preferences. Existing clear project instructions and explicit user requirements are sufficient evidence; apply them without asking again. Ask only about consequential ambiguity that cannot be resolved from that evidence, and continue independent integration work.

For a customized planning file, preserve its project-specific requirements and merge the applicable central planning standard. For a colliding skill, preserve the project's selected implementation, compare its instructions/dependencies, and document the decision; do not blindly merge two skill packages or create a second package with the same frontmatter name. If a central procedure must be adjusted for a project override, update its active local copy too.

## 5. Verify the effective configuration

Verify these outcomes and record evidence; a text search alone cannot establish semantic consistency:

1. **Loading:** root `AGENTS.md` identifies all required local guidance; each path exists. The instructions and plan can be read without fetching the central repository again.
2. **Coverage:** every source configuration category and skill has a target or explicit exclusion/override. Validate skill `name` and `description`, unique active names, bundled references, assets, and executable helpers. A dependency mentioned by name is not proof it is installed.
3. **Rules:** compare root and nested instructions, planning documents, SDLC, and affected skills for agreement on language, commands, branch/worktree use, tests, review, and merge authority. A documented, consistently applied override passes. Unresolved incompatible requirements fail.
4. **Paths and commands:** resolve local links and instruction paths; check helpers' syntax and run relevant non-destructive checks. Treat credentials, CI workflow activation, and repository settings as separate setup work requiring appropriate authorization.
5. **Availability:** check the runtime's actual skill inventory. A required Superpowers or Spec Kit dependency absent from both the source and the runtime is unresolved. Install through a supported authorized mechanism if available; otherwise mark dependent work blocked. If files are installed but discovery has not refreshed, report a new session is needed.
6. **Repeatability:** repeat comparison using the same checkout and requirements. It must propose no additional edits to active configuration. Preserve project overrides; remove no skill solely because it disappeared upstream without resolving whether it is still needed. Refreshing from current main is an explicit integration task, not an automatic step on every coding request.

Use `git diff --check`, review changed paths, and run the target's relevant configured checks. Do not claim tests or skill discovery were verified unless they actually ran. Store a concise report with source URL/branch, installed/adapted/skipped paths and skills, override decisions, checks and results, and unresolved items. No release tags, pinning, or version manifest is required.

Use status **ready** only when required files, effective rules, and required skill capabilities are verified. Use **files integrated; session reload required** for pending discovery, or **blocked** with specific missing dependencies/conflicts. State which work can proceed. If nothing changed on a repeated run, report no change instead of opening an empty PR.

## 6. Handoff

Document how the project loads its local instructions and how to rerun `$initialize-project` for an explicit refresh. Deliver the configuration and report on the task branch through a PR, with validation and unresolved items visible. Do not merge. When a source checkout was temporary, clean it up only after installed references no longer depend on it.
