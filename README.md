# actions

A monorepo containing all reusable GitHub **Actions** and **Workflows** used across the organization.

## Example Workflow Usages

### Go

**Call test and lint jobs only**

```yaml
name: Go
on: [push]

jobs:
  call:
    name: Call
    uses: neatplatform/actions/.github/workflows/reusable-go.yml@main
    permissions:
      contents: read
```

**Call test, lint, and build jobs**

```yaml
name: Go
on: [push]

jobs:
  call:
    name: Call
    uses: neatplatform/actions/.github/workflows/reusable-go.yml@main
    permissions:
      contents: read
    with:
      build_command: go build .
```

**Call test, lint, and build jobs, and send coverage report to Codecov**

```yaml
name: Go
on: [push]

jobs:
  call:
    name: Call
    uses: neatplatform/actions/.github/workflows/reusable-go.yml@main
    permissions:
      contents: read
    with:
      build_command: go build .
    secrets:
      codecov_token: ${{ secrets.CODECOV_TOKEN }}
```

### Compose

The workflow validates the Compose file and starts the stack.

**Check the `compose.yaml` stack in the repository root**

```yaml
name: Compose
on: [push]

jobs:
  call:
    name: Call
    uses: neatplatform/actions/.github/workflows/reusable-compose.yml@main
    permissions:
      contents: read
```

**Check a stack in a subdirectory with a custom file name and durations, prepare it with a pre-hook, and run tests against it with a post-hook**

```yaml
name: Compose
on: [push]

jobs:
  call:
    name: Call
    uses: neatplatform/actions/.github/workflows/reusable-compose.yml@main
    permissions:
      contents: read
    with:
      path: ./deploy
      compose_file: compose.dev.yaml
      startup_duration: 5m
      uptime_duration: 30s
      pre_hook: |
        cp .env.example .env
        docker compose build
      post_hook: |
        curl --fail --silent http://localhost:8080/health
        docker compose exec -T service ./run-integration-tests.sh
```

## CI Checks

CI checks run on `pull_request` and `merge_queue` events, but only when the target branch is `main`.

**Why not on push to main?**

This repo uses merge queue, so all PRs land on `main` through the queue — running checks at that point would be redundant.

**Why not on other branches?**

Branches not targeting `main` skip CI checks entirely to reduce unnecessary runner usage.

## Resources

  - **Actions & Workflows**
    - [Metadata syntax reference](https://docs.github.com/en/actions/reference/workflows-and-actions/metadata-syntax)
    - [Workflow syntax for GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-syntax)
    - [Workflow commands for GitHub Actions](https://docs.github.com/en/actions/reference/workflows-and-actions/workflow-commands)
    - [Variables reference](https://docs.github.com/en/actions/reference/workflows-and-actions/variables)
    - [Contexts reference](https://docs.github.com/en/actions/reference/workflows-and-actions/contexts)
    - [Running variations of jobs in a workflow](https://docs.github.com/en/enterprise-server@3.19/actions/how-tos/write-workflows/choose-what-workflows-do/run-job-variations)
    - [Reuse workflows](https://docs.github.com/en/actions/how-tos/reuse-automations/reuse-workflows)
    - [Reusing workflow configurations](https://docs.github.com/en/actions/reference/workflows-and-actions/reusing-workflow-configurations)
  - **CodeQL**
    - [Code scanning](https://docs.github.com/en/code-security/concepts/code-scanning)
    - [Workflow configuration options for code scanning](https://docs.github.com/en/code-security/reference/code-scanning/workflow-configuration-options)
    - [CodeQL code scanning for compiled languages](https://docs.github.com/en/code-security/how-tos/scan-code-for-vulnerabilities/manage-your-configuration/codeql-code-scanning-for-compiled-languages)
  - **Misc**
    - [OCI Image Format Specification](https://github.com/opencontainers/image-spec)
