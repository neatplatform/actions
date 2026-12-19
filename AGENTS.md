# AGENTS.md

Guidance for AI coding agents working in this repository.

## Purpose

A monorepo of reusable GitHub **Actions** and **Workflows** shared across the `neatplatform` organization.
Consumers reference them by path at `@main`, e.g. `neatplatform/actions/shellcheck@main`.
Changes merged to `main` take effect for every consumer immediately.

## Structure

```
.github/workflows/
  reusable-*.yml          Reusable workflows (on: workflow_call) for consumers
  test.yml                CI for this repo: tests every action and reusable workflow
<action>/                 One directory per action
  action.yml              Metadata: name, author, description, inputs, outputs, runs, branding
  Dockerfile              Image for Docker container actions
  entrypoint.sh           POSIX sh entrypoint (executable)
  README.md               Inputs table and example usages
test/                     Shared fixtures
```

## Versioning

`main` is the version consumers reference while this repo is under active development.
Once the actions and workflows are stable, we will switch to major-version tags,
so that breaking changes ship as a new major version instead of reaching every consumer at once.
Until then, keep the blast radius in mind: a breaking change to an input or output breaks every consumer on merge.

## Conventions

### `action.yml`

  - Set `author` and a `branding` icon/color.
  - Write every `description` as a folded block (`>`) of full sentences.
    State the default as "Defaults to X." when one exists.
  - Inputs use `snake_case`. Optional inputs set `required: false` and an explicit `default`.

### Dockerfiles

  - Pin base images to exact versions (e.g. `alpine:3.24.4`, `golang:1.27.4`).
  - Include the OCI labels `org.opencontainers.image.source` and `org.opencontainers.image.authors`.
  - Prefer multi-stage builds when build tooling is not needed at runtime.
    Verify downloads (checksums/signatures) when available.
  - End with `COPY entrypoint.sh /` and `ENTRYPOINT [ "/entrypoint.sh" ]`.

### Entrypoint Scripts

  - `#!/bin/sh` with `set -eu`; keep them POSIX-compatible (they run on Alpine/Debian images).
  - Read inputs from `INPUT_<NAME>` env vars, quote variables, and write outputs to `"$GITHUB_OUTPUT"`.
  - Keep the file executable (`chmod +x`).

### Workflows and Composite Steps

  - Declare least-privilege `permissions` (`contents: read`) at the workflow level.
  - Use `shell: bash` with `set -euo pipefail` in multi-line `run` blocks.
  - Pass `${{ inputs.* }}` and other expressions into scripts through `env:`,
    never by interpolating them directly into `run:` (avoids script injection).
  - Report via workflow commands: `::error::`, `::warning::`, `::notice::`, `::group::`/`::endgroup::`.
  - Pin third-party actions to major-version tags (e.g. `actions/checkout@v7`).
  - Start reusable workflows with a `##` header comment describing them and linking the GitHub docs.
  - Name steps in Title Case (e.g. `Checkout Repository`, `Run Tests`).

## Testing

All testing happens in `.github/workflows/test.yml`, which runs only on `pull_request` and `merge_group` targeting `main`.

Each action/workflow has:

  1. A `check-paths` step in the `check-paths` job listing the globs that affect it, exposed as a `<name>-changed` output.
  2. A job gated on that output which runs the local action (`uses: ./<action>`) or workflow against its fixtures.

When adding or changing an action or reusable workflow, update `test.yml` accordingly and add fixtures under `<action>/test/` or `test/<name>/`.
Locally, lint shell with `shellcheck` and build images with `podman image build <action>/` to catch errors before pushing.

## Documentation

  - Each action has a `README.md` with an inputs table (`Input | Description | Default`) and copy-pasteable examples.
  - Reusable workflows are documented in the root `README.md` under "Example Workflow Usages".
  - Keep `action.yml`/workflow input descriptions, READMEs, and examples in sync when changing inputs.

## Git

  - Branch off `main`; changes land via PR and the merge queue.
  - Commit/PR titles are short and imperative, optionally scoped by action name.
