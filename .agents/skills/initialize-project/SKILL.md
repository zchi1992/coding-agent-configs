---
name: initialize-project
description: Use when initializing or onboarding a local or cloud coding project with coding-agent-configs, or reconciling an existing project's shared agent instructions and project-specific overrides.
---

# Initialize Project

Integrate `https://github.com/zchi1992/coding-agent-configs` into the target project and verify the effective rules. Complete the integration when authorized; a proposal alone is not the deliverable. Project-specific rules may explicitly override central defaults, within platform instructions and the user's authorization.

## Before changes

Read [the integration procedure](references/integration.md) completely. Identify the target root, applicable instructions, Git state, and existing configuration. Preserve unrelated work. Use a new task branch; for planned complex work, use `superpowers:using-git-worktrees` when available as required by the applicable instructions. Report a missing required capability before dependent work.

## Procedure

1. Obtain a temporary checkout of the source's current `main`, unless the user supplies another source. Inspect actual files and read its `AGENTS.md`, `.agent/PLANS.md`, and relevant `docs/`. No release, pin, or manifest is required.
2. Inventory central documents, templates, scripts, and complete skill directories. Record which files will be active versus supporting references. Do not assume a mentioned skill is shipped.
3. Integrate local copies using the reference's path mapping. Merge the root `AGENTS.md` with existing project instructions. Preserve custom planning rules, documentation, and skills; compare differing destinations before editing. An installer is optional: inspect it first and use explicit copying/patches if it is absent or incompatible.
4. Record each intentional override with its source rule, replacement, scope, reason, and requirement source. Apply that decision consistently across the active documents and skill instructions. A scoped override is a valid outcome; an unexplained contradiction remains unresolved.
5. Check loading paths, links, skill metadata/assets, dependencies, and semantic agreement. Re-read the resulting effective instructions. Perform the repeated-run check described in the reference.
6. Write `.agent/INTEGRATION.md` with the inventory, overrides, verification evidence, unresolved items, and status. Review the diff and deliver a PR through the project's workflow. Leave merge to the human.

## Quick reference

| Situation | Required result |
| --- | --- |
| First use; skill unavailable | Read this file and its bundled reference explicitly; invocation is not a prerequisite. |
| Project rule differs | Preserve it, record its scope, reconcile active copies. |
| Same skill name | Select one active implementation and record the override. |
| Dependency unavailable | Report the gap; affected work is not ready. |
| Same source and requirements | No duplicate sections or overwritten customizations. |

## Common mistakes

Copying files alone does not establish consistency. A global `--force` is not conflict resolution. Newly copied skills may need a fresh agent session for discovery. Do not equate repository publication with installation in every runtime. Do not install executable GitHub workflows or change permissions merely because a template exists.
