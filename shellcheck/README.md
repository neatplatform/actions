# ShellCheck

A GitHub Action for linting shell scripts and surfacing potential bugs,
portability issues, and style problems using [ShellCheck](https://github.com/koalaman/shellcheck).

## Inputs

| **Input** | **Description** | **Default** |
|----|----|----|
| `path` | Path to a shell script file, or a directory to search recursively for `*.sh` files. | `.` |
| `options` | Extra options and arguments passed to `shellcheck` (e.g. `-x --severity=warning`). | `''` |

## Example Usages

Check all shell scripts in the repository root:

```yaml
name: CI
on: [push]

jobs:
  lint:
    name: Lint Scripts
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v6
      - name: ShellCheck
        uses: neatplatform/actions/shellcheck@main
```

Check all shell scripts in a directory:

```yaml
name: CI
on: [push]

jobs:
  lint:
    name: Lint Scripts
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v6
      - name: ShellCheck
        uses: neatplatform/actions/shellcheck@main
        with:
          path: ./scripts
```

Lint a single shell script:

```yaml
name: CI
on: [push]

jobs:
  lint:
    name: Lint Scripts
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v6
      - name: ShellCheck
        uses: neatplatform/actions/shellcheck@main
        with:
          path: ./scripts/install.sh
```

Pass extra options and arguments to ShellCheck:

```yaml
name: CI
on: [push]

jobs:
  lint:
    name: Lint Scripts
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v6
      - name: ShellCheck
        uses: neatplatform/actions/shellcheck@main
        with:
          path: ./scripts
          options: -x --severity=warning
```
