---
name: markdownlint
description: Lint Markdown files with markdownlint-cli2 and the shared dotfiles configuration. Use when asked to run Markdown lint, explain a rule violation, or apply markdownlint fixes.
---

# Markdown lint

Run from the target repository root so the linter also discovers repository-specific configuration. Use the requested file paths or globs. Quote globs so the CLI expands them.

```sh
mise exec -- markdownlint-cli2 --config "$HOME/.config/markdownlint/.markdownlint.jsonc" README.md
```

Replace `README.md` with the requested paths. For a repository-wide check, use `'**/*.md' '#node_modules'` as the file arguments.

Run a read-only check by default. Add `--fix` only when the user asks to apply fixes, then rerun the same check without `--fix`.

Report the affected files and line numbers, rule IDs, and remaining violations. If the shared configuration is missing, report the missing path so any lint results can be interpreted correctly.
