# Installing the Global Agent Configuration

This repository is the central source for the cloud-agent instructions and skills used by the author's projects. The installer copies the managed configuration into the project where a cloud coding agent will work.

## Why the installer copies files locally

Codex discovers repository instructions and skills from the active project workspace. It does not automatically load an arbitrary remote repository just because the repository is public. The installer therefore performs a one-time or explicit update:

1. Clone the selected branch of `coding-agent-configs` into a temporary directory.
2. Copy the managed configuration into the target project.
3. Remove the temporary clone.
4. Leave the files in the project so Codex can discover them locally.

This is intentionally not a runtime dependency. A task does not need to download instructions every time it starts.

The installer currently manages these paths:

- `AGENTS.md`
- `.agent/PLANS.md`
- `docs/`
- `templates/`
- `.agents/skills/` when skills are present in the source repository

The installer does not copy the source repository's `.git/` directory or unrelated source files.

## Basic usage

Run the installer from the root of the target project:

    git clone --depth 1 https://github.com/zchi1992/coding-agent-configs.git /tmp/coding-agent-configs
    bash /tmp/coding-agent-configs/scripts/install-agent-config.sh

The installer defaults to the `main` branch. It can also download and run the script directly:

    curl -fsSL https://raw.githubusercontent.com/zchi1992/coding-agent-configs/main/scripts/install-agent-config.sh \
      -o /tmp/install-agent-config.sh
    bash /tmp/install-agent-config.sh

After installation, verify that the target project contains:

    AGENTS.md
    .agent/PLANS.md
    .agents/skills/

The root `AGENTS.md` is then loaded automatically by Codex. The Spec Kit and other skills under `.agents/skills/` can be invoked using their normal skill names, such as `$speckit-implement`.

## Cloud setup

Run the installer during the project's cloud-environment setup, before the coding agent begins repository work:

    bash /path/to/install-agent-config.sh

If the script is stored outside the target project, set `TARGET_ROOT` explicitly:

    TARGET_ROOT=/workspace/my-project \
      bash /path/to/install-agent-config.sh

The setup step should complete before the first agent session that depends on these instructions. If the environment is recreated, run the setup again.

## Existing files and intentional replacement

The installer refuses to overwrite any managed file by default. This prevents a setup step from silently replacing project instructions or documentation.

After reviewing the differences, use:

    bash scripts/install-agent-config.sh --force

Use `--force` only when the central configuration is intended to replace the target project's current managed files. Project-specific instructions should be added deliberately after the synchronized global configuration, not hidden in an unreviewed overwrite.

## Updating the configuration

There is currently no release or version-management process. Re-running the installer reads the current `main` branch:

    bash scripts/install-agent-config.sh --force

Review the resulting changes in the target project and commit them through that project's normal branch and pull-request workflow. Do not run the update in the middle of an implementation task unless the task is specifically about configuration updates.

The optional `CONFIG_REF` environment variable can select another branch for testing:

    CONFIG_REF=some-branch bash scripts/install-agent-config.sh --force

## Security and limitations

This repository is public, so the installer can be used by cloud environments without a GitHub login. It still downloads and executes a script from a remote source; inspect the script or use a checked-out copy when stronger review is required.

The copied files are the configuration actually used by the target project. Updating this repository does not retroactively change an existing project until its installer is run again and the resulting changes are reviewed.
