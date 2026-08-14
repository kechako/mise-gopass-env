# mise-gopass-env

A [mise](https://mise.jdx.dev) Environment Plugin that loads secrets managed by [gopass](https://www.gopass.pw/) into environment variables.

Instead of writing secrets directly in `mise.toml`, you only write the gopass paths.

## Requirements

- mise 2026.8.0 or later
- The `gopass` command (available on your `PATH`)

## Installation

```bash
mise plugin install gopass-env https://github.com/kechako/mise-gopass-env
```

## Usage

In the `[env]` section of `mise.toml`, list pairs of environment variable names and gopass secret paths.

```toml
[env]
_.gopass-env = { GITHUB_TOKEN = "dev/github/token", AWS_SECRET_ACCESS_KEY = "aws/prod/secret-key" }
```

When mise activates in that directory, `gopass show -o <path>` is run for each path, and its output is set as the value of the corresponding environment variable.

```bash
$ mise env
export GITHUB_TOKEN=ghp_xxxxxxxxxxxx
export AWS_SECRET_ACCESS_KEY=xxxxxxxxxxxx
```

### Options

| Key | Description | Default |
| --- | --- | --- |
| `gopass_bin` | Path to the gopass executable to use | `gopass` |

```toml
[env]
_.gopass-env = { gopass_bin = "/opt/homebrew/bin/gopass", GITHUB_TOKEN = "dev/github/token" }
```

## Behavior

- Retrieved secrets are not cached (`cacheable = false`). gopass is invoked every time mise evaluates the environment.
- If a secret cannot be retrieved, a warning is printed and that environment variable is skipped. The remaining environment variables are still loaded.

## License

MIT
