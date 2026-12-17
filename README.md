# lint-yaml

A composite action for linting YAML files.

A repository with its own `yamllint` configuration keeps it. Any other
repository is linted with the default in `src/emit_yamllint_yml.sh`, written
outside the workspace.

## Usage

```yaml
name: Lint

on: pull_request

permissions:
  contents: read

jobs:
  yamllint:
    name: YAML
    runs-on: ubuntu-24.04
    steps:
      - name: Checkout
        uses: actions/checkout@v6

      - name: Lint YAML Files
        uses: craigsloggett/lint-yaml@v1
```

### Inputs

| Input            | Required? | Default  | Description                                           |
| ---------------- | --------- | -------- | ----------------------------------------------------- |
| `python-version` | `false`   | `3.14.5` | The version of Python to use when running `yamllint`. |
| `strict`         | `false`   | `false`  | Whether to run `yamllint` with `--strict` or not.     |
