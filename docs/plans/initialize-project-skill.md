# Add a project initialization skill

This ExecPlan follows `.agent/PLANS.md` and remains a living record.

## Purpose / Big Picture

An agent starting a project can read one explicitly supplied skill, integrate the shared configuration, preserve project overrides, and report whether the resulting instructions are usable. The skill must work before the project knows about this repository. It will be published for review under `.agents/skills/initialize-project/` with first-use instructions in the README.

## Progress

- [x] (2026-12-11) Read current main, instructions, and the unmerged installer PR.
- [x] (2026-12-11) Create an isolated worktree and run a baseline agent scenario.
- [x] (2026-12-11) Write the skill, integration reference, and first-use documentation.
- [x] (2026-12-11) Run application scenarios and repository checks; resolve findings.
- [x] (2026-12-11) Publish feature/initialize-project-skill and open PR #6 through the zchi1992-agent bot for human merge.

## Surprises & Discoveries

The installer remains in PR #2 and is absent from main. The baseline agent preserved local rules but introduced a pinned snapshot and manifest, and only proposed a design when the skill was unavailable. The user's requested workflow instead needs an executable manual first-use path and no release or pinning prerequisite.

## Decision Log

On 2026-12-11, choose an instruction skill with a detailed integration reference instead of changing the pending installer. This keeps the skill usable with current main and makes per-project adaptation an explicit agent responsibility. Use direct copies with a lightweight integration report; no version framework is required. Use a temporary clone and linked worktree so no permanent local checkout is needed.

## Context and Orientation

`AGENTS.md` currently ranks central defaults above project conventions. The user now permits explicit project overrides, so both that statement and README usage need clarification. `.agent/PLANS.md` and `docs/SDLC.md` describe planning and human review. Existing validation scripts check Markdown links and workflow YAML. The new skill will contain `SKILL.md` and `references/integration.md`; `docs/PROJECT_INITIALIZATION.md` will explain installation and invocation before the skill is discoverable.

## Milestones and Plan of Work

First write a short discoverable skill plus a reference defining source-to-target paths, explicit override records, safe repeated integration, and a semantic consistency review. Then update the entry documentation and precedence statement. Finally exercise the skill on fresh and conflicting projects with independent agents and run the existing checks.

## Concrete Steps

Work in the task's isolated Git worktree on `feature/initialize-project-skill`. Edit files with patches. Run `python3 scripts/check_sdlc_docs.py`, `python3 scripts/check_workflow_yaml.py`, and `git diff --check`. Test the guidance using a temporary fixture containing customized instructions and a colliding skill. Inspect the changes, commit the intended paths, push the branch, and open a PR targeting main.

## Validation and Acceptance

An agent given only the first-use instructions can obtain and read the skill without invoking an unavailable command. An agent applying the skill preserves customized project files, records intentional overrides, fixes relative paths, distinguishes available skills from missing dependencies, and produces a status report. Repeating integration with unchanged inputs creates no duplicate sections. The repository checks pass. Scenario tests provide bounded evidence, not a guarantee that every agent runtime discovers skills identically.

## Idempotence and Recovery

All repository changes remain on the feature branch. The skill prescribes a comparison before overwrite and leaves ambiguous conflicts visible. Reverting the PR restores previous guidance. Temporary test repositories are removed after their evidence is recorded; the existing installer PR remains separate.

## Outcomes & Retrospective

The skill, integration procedure, and bootstrap documentation are implemented. The existing repository checks, skill metadata validation, standalone package-copy check, and bootstrap shell syntax check pass. Independent review identified a legacy checkout requirement in AGENTS.md; the requirement now explicitly permits offline work from integrated local copies, and the reviewer confirmed the fix.

An application agent integrated a real temporary fixture, preserving Chinese user documents and a colliding skill byte-for-byte, and retaining customized planning requirements. Its repeated comparison of 20 files proposed zero edits. The main agent reran link, YAML, whitespace, and preservation checks and completed the report after interrupting the long-running test. The fixture's unittest discovery found zero tests (reported exit 5); no application coverage or live runtime-discovery success is claimed. A simulated missing worktree dependency was correctly reported as blocking complex planned work. These checks are bounded evidence, not a claim of fully autonomous success in every runtime. PR #6 is open at https://github.com/zchi1992/coding-agent-configs/pull/6, authored by the zchi1992-agent bot. CI passed on the implementation commit; the plan-completion update is documentation only. No merge was performed.

## Artifacts and Notes

Baseline response introduced: "Central snapshot pinned to commit" and "this is a manual integration design, not an invocation of that skill." These motivate an explicit first-use execution path and an unpinned main default.

## Interfaces and Dependencies

The public source is `https://github.com/zchi1992/coding-agent-configs.git`. The skill name is `initialize-project`. The target discovery directory is `.agents/skills/`; the root project `AGENTS.md` loads local configuration. Git and filesystem tools are needed to integrate files. No installer, release, third-party skill, or workflow is assumed to exist.

Initial revision records the authorized scope and test strategy. Updated after implementation and review to record the loading-rule correction and completed structural checks.
