# Initialize a project with shared agent rules

The `initialize-project` skill integrates this repository's configuration into a local or cloud project, adapts it to explicit project requirements, and checks the resulting rules. Its source is [SKILL.md](../.agents/skills/initialize-project/SKILL.md), with a bundled [integration procedure](../.agents/skills/initialize-project/references/integration.md).

## First use: give the agent an entry point

A skill stored in this repository is not automatically available to another project's agent. Before installation, give the agent this instruction:

> Initialize this project using https://github.com/zchi1992/coding-agent-configs. Clone its current main into a temporary directory, read .agents/skills/initialize-project/SKILL.md and its referenced integration procedure, and execute them for this project. Integrate the general rules and all available skills, preserve explicit project overrides, verify consistency, and submit the changes through a PR. Report missing dependencies.

This direct-read entry works even when `$initialize-project` is not yet recognized. It does not depend on the central installer being present or merged. The integration is performed by the agent using its filesystem and Git tools.

## Install the skill once for local Codex

To make the skill discoverable across local projects, copy its entire directory to the supported user skill directory. For Codex installations supporting `~/.agents/skills`, run:

```bash
set -eu
config_checkout=$(mktemp -d)
git clone --depth 1 --branch main \
  https://github.com/zchi1992/coding-agent-configs.git "$config_checkout/source"
mkdir -p "$HOME/.agents/skills"
if [ ! -e "$HOME/.agents/skills/initialize-project" ] && \
   [ ! -L "$HOME/.agents/skills/initialize-project" ]; then
  cp -R "$config_checkout/source/.agents/skills/initialize-project" \
    "$HOME/.agents/skills/initialize-project"
else
  printf '%s\n' 'Skill already exists; compare it before updating.'
fi
printf 'Temporary source checkout: %s\n' "$config_checkout"
```

Inspect the skill first if desired. Remove only the printed temporary checkout after installation. Start a new Codex session if necessary and verify the skill appears before invoking it. Other agents may use a different skill directory or invocation syntax.

For a cloud agent, run the equivalent installation in the environment setup supported by that platform, before the session starts, or use the direct-read instruction above. Installing a skill on a local computer does not install it in a cloud runtime.

## Subsequent use

When the runtime exposes the skill, invoke:

```text
$initialize-project

Integrate coding-agent-configs into this project. Preserve project-specific
requirements, reconcile the effective rules, and report any unresolved issues.
```

The skill creates or updates project-owned local instructions, supporting documents, helpers, templates, and complete skill packages. It writes `.agent/INTEGRATION.md` with file mappings, project overrides, and verification results. Project rules may override central defaults: for example, a project may choose a different test command or documentation language. Platform rules and explicit user authorization still apply.

All available central skills are accounted for, including explicit project replacements for name collisions. Third-party skills merely mentioned by the central rules are checked separately. The skill reports missing required dependencies and does not claim that copied files are already discoverable in a running session.

Updates use current main when explicitly requested. There is no release or version-management prerequisite. The skill compares existing files before changing them, retains project customizations, and checks that repeating the same integration does not duplicate sections.

## Relationship to the installer proposal

The installer proposed in PR #2 is a separate convenience tool. This skill works without it and evaluates its actual behavior before using it. An installer that replaces root instructions or project documents wholesale is unsuitable for preserving overrides; explicit copying and patches remain the supported fallback. Do not run an old installer with `--force` after customization without reviewing its overwrite behavior.
