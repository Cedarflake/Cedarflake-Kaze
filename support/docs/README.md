# Kaze development

| Topic | Guide |
| --- | --- |
| Ownership and dependency rules | [Architecture](architecture.md) · [Feature migration](architecture/migration.md) |
| Layout, file selection and system sharing | [App and host](architecture/workspace.md) |
| Sessions, workers, discovery and the protocol | [Transfer boundaries](architecture/transfers.md) |
| Clipboard, destinations, history and settings | [Files and profiles](architecture/storage.md) |
| Toolchains, tests and packaging | [Verification](verification.md) |
| Engineering and delivery conventions | [Repository guidelines](../../AGENTS.md) |

## Run Kaze

[Product overview](../../README.md) · [Toolchain setup](verification.md#toolchains-and-generation)

### Desktop and mobile

```powershell
Set-Location app
flutter pub get --enforce-lockfile
flutter run -d windows
```

The Windows example starts in the repository root. On Linux and macOS the targets are
`linux` and `macos`. Mobile targets use `flutter devices` and
`flutter run -d <device-id>` from `app/`. Apple builds require CocoaPods.
Physical iOS devices also require signing, an app group and provisioning for
both the app and its share extension.

Kaze and LocalSend have separate profiles and the same default port.
Concurrent receivers on one host require distinct ports.

## Run Kaze CLI

Build the terminal client with `cargo build --locked -p kaze-cli`. Run
`target/debug/kaze-cli --help` for the available commands, or run it without
arguments to receive files. On Windows the executable is `kaze-cli.exe`.

```sh
kaze-cli --port 53318
kaze-cli send --to "My phone" photo.jpg
```

Kaze CLI stores its configuration, identity and paired devices in
`$XDG_CONFIG_HOME/kaze-cli` or `~/.config/kaze-cli`. The first launch creates
a separate identity. LocalSend CLI settings and trust records
remain separate. Existing peers require a new pairing. Use `KAZE_ALIAS`, `KAZE_PORT`
and `KAZE_DESTINATION` to override the CLI settings. Explicit flags take precedence.

## Project references

- [Contribution guide](../../CONTRIBUTING.md) covers translations, screenshots and pull requests.
- [Screenshot inventory](../readme/images/README.md) describes the sample data and views.
- [LocalSend at the fork point](https://github.com/localsend/localsend/tree/c9c3e3fc01fbf96a835838b067a30f51787344bc) preserves upstream platform notes and release history.
- [Protocol reference](https://github.com/localsend/protocol) describes interoperability with LocalSend.

## Dependency Diagram

[D2](https://d2lang.com) source and output paths are relative to the repository root.

```sh
d2 --theme 4 --dark-theme 200 --layout elk --pad 32 support/docs/dependency-hierarchy.d2 support/docs/dependency-hierarchy.svg
```
