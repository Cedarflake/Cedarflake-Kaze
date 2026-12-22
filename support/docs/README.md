# Kaze development

- [Agent instructions](../../AGENTS.md) cover project scope, file safety and delivery.
- [Architecture](architecture.md) maps the workspaces, app state, protocol and platform boundaries.
- [Verification](verification.md) covers toolchains, generation, test placement and platform checks.

## Run Kaze

The [product overview](../../README.md) describes sending and receiving files. For a local build,
use the Flutter SDK in [`.fvmrc`](../../.fvmrc) and the Rust toolchain in
[`rust-toolchain.toml`](../../rust-toolchain.toml). Follow the
[toolchain guide](verification.md#toolchains-and-generation) for dependency and code generation commands.

From the repository root, start the Windows app with the matching SDK.

```powershell
Set-Location app
flutter pub get --enforce-lockfile
flutter run -d windows
```

Use `-d linux` or `-d macos` on those desktop hosts. For Android and iOS, run `flutter devices`
in the same directory, then `flutter run -d <device-id>` with the ID of the connected device.
Apple builds use CocoaPods. Configure your own signing team, app group and provisioning
for the app and share extension before installing on a physical iPhone.
Use a second device on the same local network for
transfer checks. Kaze and LocalSend have separate profiles but share a default port.
Run one receiver per port on each device.

## Project references

- [Contribution guide](../../CONTRIBUTING.md) covers translations, screenshots and pull requests.
- [Screenshot inventory](../readme/images/README.md) describes the sample data and views.
- [LocalSend at the fork point](https://github.com/localsend/localsend/tree/c9c3e3fc01fbf96a835838b067a30f51787344bc) preserves the upstream CLI instructions, platform notes and release history.
- [Protocol reference](https://github.com/localsend/protocol) describes interoperability with LocalSend.

## Dependency Diagram

From the repository root, generate the SVG with [D2](https://d2lang.com):

```sh
d2 --theme 4 --dark-theme 200 --layout elk --pad 32 support/docs/dependency-hierarchy.d2 support/docs/dependency-hierarchy.svg
```
