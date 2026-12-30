# Lint limits by stack

Starting points for enforcing docs/CODE_STYLE.md. Merge into the project's linter configuration and check rule names against the installed version.

## JavaScript and TypeScript: ESLint

    rules: {
      "max-lines-per-function": ["error", { max: 50, skipBlankLines: true, skipComments: true }],
      "max-lines": ["error", { max: 400, skipBlankLines: true, skipComments: true }],
      "complexity": ["error", 10],
      "max-depth": ["error", 3],
      "max-params": ["error", 4],
    }

Add an override that turns off the first two for test files. UI components that are mostly markup may need a higher function limit: agree one number, do not disable the rule.

## Python: Ruff

    [tool.ruff.lint]
    extend-select = ["C901", "PLR0912", "PLR0913", "PLR0915", "ERA001"]

    [tool.ruff.lint.mccabe]
    max-complexity = 10

    [tool.ruff.lint.pylint]
    max-args = 4
    max-statements = 30

Ruff counts statements, not lines, and has no file-length rule. Add a small script to `check` for file length.

## Other stacks

Use the standard linter: golangci-lint (`funlen`, `gocyclo`, `nestif`), Checkstyle or PMD for Java, detekt for Kotlin, Clippy for Rust, RuboCop Metrics for Ruby. If a limit has no rule, add a small script to `check` or leave it to the code reviewer.

## Existing projects

Do not fail the build on old code. Apply the limits to new and changed files, or set each limit at today's worst value and lower it over time.
