# Title Your PR

A GitHub Action that ensures pull request titles follow a conventional commit pattern. Zero config required — defaults to [Commitizen](https://commitizen-tools.github.io/commitizen/)-compatible format out of the box.

## Why?

Consistent PR titles enable automatic changelog generation, semantic versioning, and at-a-glance repo history. This action turns your title convention from a suggestion into a requirement.

## Quick Start

```yaml
# .github/workflows/pr-title-check.yml
name: PR Title Check

on:
  pull_request:
    types: [opened, edited, synchronize]

jobs:
  check-title:
    runs-on: ubuntu-latest
    steps:
      - uses: zaterka/title-your-pr@v1
```

That's it. By default, titles must match the Commitizen pattern:

```
type(scope): description
```

Valid examples: `feat(auth): add token refresh`, `fix: handle null response`, `chore: update dependencies`.

## Inputs

| Input | Required | Default | Description |
|-------|----------|---------|-------------|
| `pattern` | No | Commitizen regex | Custom regex the PR title must match |

Default pattern:
```
^(feat|fix|docs|style|refactor|test|chore|build|ci|perf|revert)(\(.+\))?: .+
```

## Examples

### Basic (zero config)

```yaml
- uses: zaterka/title-your-pr@v1
```

### Custom pattern

```yaml
- uses: zaterka/title-your-pr@v1
  with:
    pattern: "^(TICKET-[0-9]+|feat|fix): .+"
```

### Restrict to specific branches

```yaml
on:
  pull_request:
    types: [opened, edited, synchronize]
    branches: [main, development]
```

## How It Works

1. Reads the PR title from the GitHub event payload.
2. Matches it against the pattern (default or custom).
3. Fails with a descriptive error if it does not match.

## Error Messages

| Scenario | Error |
|----------|-------|
| Empty title | `PR title is empty.` |
| Pattern mismatch | `PR title does not match the required pattern. Pattern: ... Got: ...` |

## License

MIT
