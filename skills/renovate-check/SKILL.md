---
name: renovate-check
description: Check dependency updates for one local repository using its Renovate config and report the candidates from a CLI dry run. Use when asked to run a local Renovate version check.
---

# Renovate check

Check one local repository. Use the path the user provides, or use the current Git repository root if it is clearly the target. Ask for a path if the target is unclear.

Set `skill_dir` to the directory containing this `SKILL.md` and `repo_path` to the absolute path of the target repository. Resolve the installed symlink before calling the shared script.

```sh
skill_dir=$(CDPATH= cd -- "$skill_dir" && pwd -P) &&
  sh "$skill_dir/../../packages/renovate/check.sh" "$repo_path"
```

The script reads the repository's `renovate.json` or `.github/renovate.json` and runs Renovate in `dry-run=lookup` mode. It uses a configured GitHub token or the existing GitHub CLI authentication.

Use the `packageFiles with updates` log entry to report each dependency's current specifier and available updates. Include any failed lookups in the report.
