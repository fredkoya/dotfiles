---
name: hadolint
description: Lint Dockerfiles with Hadolint. Use when asked to run Dockerfile lint, explain Hadolint or ShellCheck diagnostics from a Dockerfile, or fix the reported violations.
---

# Dockerfile lint

Run from the target repository root. Pass the requested Dockerfile paths, including any nonstandard filenames. Hadolint uses the repository's `.hadolint.yaml` when present and otherwise discovers the shared `~/.config/hadolint.yaml`.

```sh
mise exec -- hadolint Dockerfile
```

Use `--verbose` to confirm which configuration Hadolint loaded when configuration precedence matters.

Report findings with file paths, line numbers, rule IDs, and severities. When asked to fix findings, preserve the intended build behavior and rerun the same lint command after editing the Dockerfiles.
