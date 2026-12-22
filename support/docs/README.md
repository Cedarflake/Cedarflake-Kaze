# Kaze development

- [Agent instructions](../../AGENTS.md) cover project scope, file safety and delivery.
- [Architecture](architecture.md) maps the workspaces, app state, protocol and platform boundaries.
- [Verification](verification.md) covers toolchains, generation, test placement and platform checks.

## Dependency Diagram

From the repository root, generate the SVG with [D2](https://d2lang.com):

```sh
d2 --theme 4 --dark-theme 200 --layout elk --pad 32 support/docs/dependency-hierarchy.d2 support/docs/dependency-hierarchy.svg
```
