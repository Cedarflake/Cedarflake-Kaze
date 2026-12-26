# Kaze development and verification

Follow the [agent instructions](../../AGENTS.md). Identify the changed behavior and the failure
a check would catch. Use the smallest relevant checks locally. Combine them when a change spans
boundaries. Reuse successful results while their inputs and environment still apply.

## Choosing checks

| Change | Start with | Also check when relevant |
| --- | --- | --- |
| Guides and agent instructions | Follow links and anchors from each entry point, check UTF-8, line endings and whitespace | Confirm paths, commands and ownership against the current tree. No app build for documentation alone |
| Selection, acceptance, settings or history | App model and provider tests | Restore an isolated profile after restart, including existing preferences and saved history |
| Layout, input, motion or localization | Affected widget tests and the actual page | Keyboard, touch, focus return, long names, text scaling, reduced motion and both brightness modes |
| Paths, file saving or bridge events | Isolate package tests with disposable files | Actual OS permissions, file contents, cancellation and a fresh transfer |
| Discovery, HTTP, web sharing or TLS | Relevant core suite with `full` features | Affected peer or browser flow, refusal, disconnect and reconnect |
| Shared contracts, startup or dependency changes | Analyze and test affected packages and consumers | Production initialization, real host bindings, shutdown and restart |
| Build, packaging or CI changes | Corresponding jobs and affected target builds | Installed identity, version, licenses and upgrade behavior |

[CI](../../.github/workflows/ci.yml) runs on pushes and pull requests to `main`. It checks app
formatting and analysis, app and isolate tests, Rust and packaging metadata. Local check selection
does not change that workflow. Linux-hosted checks do not exercise the Windows or Android UI.

## Test ownership

- Put Dart suites in the package that owns the behavior. Use `app/test/unit/model`,
  `app/test/unit/provider` and `app/test/unit/util` for application rules. Use `app/test/widget`
  for interaction. Within `packages/localsend_isolates/`, use `test/task` and `test/util`
  for transfer tasks and mappings. Follow the behavior even if setup uses Flutter or a real file.
- Name executable suites `<subject>_test.dart` or `<subject>_<scenario>_test.dart` in lower
  snake case. Name cases for an action and observable result. Keep Rust unit tests with their
  modules and public protocol scenarios in `packages/core/tests/<scenario>.rs`.
- Extend existing cases for the same failure. Keep different setup or recovery paths separate.
  Share helpers only when reused, in the closest common support area. Keep generated mocks with
  their source declarations. Never import another executable suite for its fixtures.
- Assert outcomes including data preservation, hit testing, accessible actions, cancellation and
  stale result rejection. Use independently known expectations and explicit events with bounded
  timeouts. Avoid fixed sleeps and permanent tests for wording, icons, colors or pixel spacing.
- When moving or splitting suites, compare discovered cases before and after, including data-driven
  variants. Update imports, commands and CI discovery together. Run the moved cases and consumers
  of shared fixtures. Before removal, identify the surviving coverage or changed requirement.
  Never count a skipped case as a pass.

## Toolchains and generation

Use the Flutter release in [`.fvmrc`](../../.fvmrc) and its bundled Dart. Use a matching shared
SDK or prefix both commands with `fvm`. Check `flutter --version` and `dart --version` first.
Use [rust-toolchain.toml](../../rust-toolchain.toml) for Rust. Check available space and other
builds before heavy work. Run local builds and tests serially. Preserve SDK locks and unrelated
processes. Do not install an extra SDK or switch a shared checkout to work around contention.

Resolve the workspace from `app/` with `flutter pub get --enforce-lockfile`. For intentional
dependency changes, resolve with `flutter pub get` and review the root lockfile. Use the
[app analysis options](../../app/analysis_options.yaml) and
[isolate analysis options](../../packages/localsend_isolates/analysis_options.yaml). Both use
150 columns and preserve trailing commas.

Regenerate only the affected outputs. Review tracked outputs with their inputs. Do not hand-edit
bindings, discard a whole generated file to suppress unrelated noise, or delete `app/lib/gen`
in a shared checkout. CI excludes that directory in its disposable formatting job.

The editable [Kaze artwork](../branding/Kaze-CF.svg) and [banner](../branding/banner.svg)
are standalone vectors. Edit the chipmunk in `Kaze-CF.svg` and the scenery and wordmark in
`banner.svg`. From the repository root, run `pnpm -C support/branding install --frozen-lockfile`
and `pnpm -C support/branding generate`. This refreshes the mascot in the banner, exports
the shared README PNG and rebuilds the platform icons. Check the monochrome face, adaptive
icon crop, and Dock badges at small sizes. Refresh [app screenshots](../readme/images/README.md)
separately when the visible theme changes.

| Changed input | Working directory | Command |
| --- | --- | --- |
| App models, assets or mock declarations | `app/` | `dart run build_runner build` |
| Slang translations or [configuration](../../app/slang.yaml) | `app/` | `dart run slang` |
| Isolate models and Freezed unions | `packages/localsend_isolates/` | `dart run build_runner build` |
| Rust plugin API | `packages/localsend_isolates/` | `flutter_rust_bridge_codegen generate` with the version matching the [plugin](../../packages/localsend_isolates/rust/Cargo.toml) |

Preserve the `dart_mappable` settings in both packages. `fromJson` / `toJson` convert maps,
`deserialize` / `serialize` convert strings. Follow the [FRB configuration](../../packages/localsend_isolates/flutter_rust_bridge.yaml)
for Dart and Rust bindings. The vendored `packages/localsend_isolates/rust_builder/cargokit/build_tool`
resolves separately with `flutter pub get` when reproducing CI setup.

Slang reads `app/assets/i18n` with English as the base and fallback. Preserve translator
metadata, placeholder names and types. Update affected locales, regenerate `app/lib/gen`
and check the changed languages on the actual screen. The locale suite checks compilation
and Material support, not translation completeness.

## Example checks

Choose the relevant commands below. Examples start in the indicated directory. Format only
affected sources, following the repository configuration. The formatting check is read-only.

From `app/`:

```sh
dart format --output=none --set-exit-if-changed lib/provider/receive_history_provider.dart
flutter analyze
flutter test test/unit/provider/receive_history_provider_test.dart
flutter test test/unit/provider/next_receive_folder_test.dart
flutter test test/widget/receive_page_test.dart
flutter test test/unit/i18n_test.dart
```

From `packages/localsend_isolates/`:

```sh
flutter test test/task/server/file_saver_test.dart test/task/server/file_saver_traversal_test.dart
flutter test test/util/rust_test.dart
```

Use `--plain-name` to select a single case, or `flutter test` in each affected Flutter package
for a package-wide pass. Check native prerequisites.
For example, [the cancellation reproduction](../../packages/localsend_isolates/test/task/server/cancel_session_repro_test.dart)
skips without the host debug library. Verify cancel followed by a successful new session
on the affected target.

From the repository root, always enable `full` when checking the core crate directly.
Its default feature set is empty. Use focused suites first, then broader consumers as needed.

```sh
cargo test -p localsend --features full --test v2_server
cargo test -p localsend --features full
cargo clippy -p localsend --features full --all-targets
cargo test -p server
cargo check -p rust_lib_localsend_app -p kaze-cli
```

For local Windows iterations, use the relevant loopback-only targets, for
example `cargo test -p localsend --features full --lib --test connections
--test v2_receive_deadlines --test v2_server`. Ordinary transfer fixtures use
`start_loopback` on IPv4 and IPv6, without advertising LAN addresses. Use the
full CI suite for multicast and interface discovery. Those tests open network
listeners as separate executables and may prompt Windows Firewall. An installed
app transfer on the LAN still needs its own connectivity check.

Use rustfmt on affected handwritten Rust. Avoid reformatting generated bindings or unrelated
upstream files. Check a reported failure at its owner before changing the assertion or scope.

## Real transfers and UI

Use disposable source and destination directories, a test profile and controlled peers.
Keep private selections and live transfer sessions untouched. Use loopback for local protocol
checks. For interoperability, use a separate device or isolated instance with a free port.
Kaze and LocalSend share the default port. Avoid modifying the user's firewall, Explorer
integration or default receive folder as a side effect of testing.

- Exercise the real entry point, accept or decline, verify bytes and destination, then
  cancel mid-transfer and start another batch. Check duplicate names, nested folders,
  permission failure and retry where affected. Confirm no unrelated file changed.
- For a one-shot destination, try a message, decline, replacement choice and matching
  acceptance. Verify the next batch uses the expected folder. Check current-batch UI
  separately from durable history.
- On Windows, verify that a fresh portable build starts and discovers peers without a
  location prompt. Check the displayed addresses with an interface excluded.
- On Windows, macOS and Linux, run the [desktop build](README.md#run-kaze). Resize down to the
  minimum, enlarge, maximize and restore. Check that the rail, both panes and the selection
  remain available. With placement saving on, reopen at the last normal size. For shell changes,
  exercise both Explorer actions with Kaze closed and already running in an isolated environment.
- On Android and iOS, choose the intended device with `flutter devices` and run `flutter run -d <device-id>`
  from `app/`. Check compact touch targets, system Back, the picker and incoming shares.
  On Android, cold-start with no process, service or recent task. With a reachable peer,
  check the first frames for a missing receiver label or a premature empty device list.
  Try an empty folder, cancel the picker, then select a folder with nested files.
  Dismiss a cold gallery share and check that Recents contains no Kaze card.
  Repeat with an in-app draft, leave the share open and switch to Recents. Tap the
  launcher icon and verify that only the original draft remains.
  On a secondary display, dismiss the share and switch back to the same Kaze window
  without relaunching it. The home page must recover even if Android never stopped it.
  Open Kaze from the launcher and share again. Its single home card should remain, and
  a background send should continue when the sheet closes.
  On Android tablets and iPads, rotate and resize the window across the
  [workspace sizes](architecture.md#app-and-host). Check the active page, draft,
  selected recipients and an open share. Exercise the language search with the
  keyboard visible. In a short phone window, check that the picker, draft, share
  sheet and receive prompt use the width left by screen cutouts. Check that the
  scrim above a tall sheet remains visible and tappable after rotation. Scroll to the
  last file without moving the recipient strip or the send button. Keep the
  heading above the avatars. Rotate during a selection and check that the same
  files and devices are still selected. Check a narrow split view as well.
  With photo and video library permissions denied, open Albums, Images and Videos. Check
  the system picker or document fallback, media filters, multi-select, cancellation and
  preservation of earlier selections. Check audio independently in the document picker.
  For URI changes, try multiple items, missing metadata, permission loss, background/resume
  and gallery fallback. Share a mix of JPG and PNG files with different modification dates
  from the system gallery. Compare bytes and modification dates on disk, separately from
  creation and capture dates. On Android 10+ check that received documents appear in system
  Downloads, media in the gallery when enabled, and that a custom folder stays selected.
- Verify progress, cancellation, focus and reduced motion in the running build. Stop test
  listeners, close handles and await cleanup before removing fixtures. Record which checks
  used mocks, local sockets, real devices or a compatible LocalSend peer.

## Upgrade checks

1. Compare the accepted and candidate builds using the same host, devices, fixtures and actions.
   Check affected upstream changes, engine and tool versions, resolution and generated diffs.
   Reuse a matching baseline. A second installed SDK is unnecessary.
2. For Flutter, use the shared [version checklist](../../CONTRIBUTING.md#bump-flutter) for the
   SDK pin, submodule, workflows and workspace constraints. Review `pubspec.lock`. For Rust, align the
   [plugin toolchain](../../packages/localsend_isolates/rust-toolchain.toml) with the root and
   review `Cargo.lock`. Check regenerated bindings if bridge inputs or versions changed.
3. Run affected Dart and Rust checks, build the affected hosts and compare the real transfer
   flows above. For a shared SDK upgrade check both Windows and Android. Check compatibility with
   a LocalSend peer for protocol changes. Confirm release of the listening port on restart.
4. For changes to Flutter on Windows or the host thread policy, exercise real clicks, typing, scrolling, navigation,
   minimize/restore and accessibility during continuous progress updates. Reproduce input
   issues in Debug and assess latency in Profile or Release. Widget input alone bypasses the
   native message queue. On Android, repeat share and resume with an active transfer.

## Packaging checks

The [Kaze release workflow](../../.github/workflows/kaze-release.yml) runs manually on `main`.
The default run (`target=all`) builds and verifies archives for all five platforms. For an authorized release,
`publish=true` publishes eight packages and their SHA-256 sums after all required jobs pass.
Check the public files against the manifest and verify the download links.

- Windows x64 gets an unsigned installer and portable ZIP.
- Android gets three standalone APKs. For a single-device build, leave publication off and
  select `arm64-v8a`, `armeabi-v7a` or `x86_64` as the target. Match the preferred ABI in
  `adb shell getprop ro.product.cpu.abilist`. A single target skips the other platforms.
  Each APK contains only its requested ABI, uses the same build number from the app manifest
  and is signed in an isolated job. Verify its certificate against the pinned fingerprint.
  Increment the build number for every public release, including the first upgrade from
  the universal APK. Recovery runs require `target=all`.
- The Linux x64 tarball includes the Flutter bundle. Extract it and check the executable,
  native libraries and system dependencies on the Ubuntu runner.
- The universal macOS ZIP includes the share extension and login helper. Sign both before
  signing the app, then verify the extracted archive across both architectures. The signatures
  are ad hoc, without Developer ID signing or notarization.
- The iOS device IPA includes the share extension. It requires signing and provisioning for the
  app and extension before installation. Keep the unsigned status visible in every download link.

If only macOS failed before publication, set `retry_macos_from` to the failed release run ID.
The workflow reruns checks and builds macOS. It reuses the other four platforms only after
verifying their successful jobs on `main` and checking that changes are confined to the two
Kaze workflows and this guide. Leave `package_tag` empty. For a new app revision, run the
full release instead.

To recover missing platform packages, set `package_tag` to the existing release tag and leave
`publish` off. This builds only macOS, Linux and iOS from the tag. The run uploads CI artifacts
without creating or modifying a release. Verify the source commit and existing asset hashes
before updating an authorized release. Preserve the tag and all existing binary downloads.

Run [Kaze macOS](../../.github/workflows/kaze-macos.yml) on its own to check the universal
app and share extension without building other platforms. The release workflow calls the same
job. It caches Flutter, pub packages and Cargo dependencies, and checks both arm64 and x86_64
outputs. The CI-only Xcode setting points CargoKit at the cached workspace target directory.
Local Apple builds keep their Xcode temporary directories. If GitHub cannot allocate an
Apple silicon runner, run the macOS workflow with `intel` and the original release tag as
`source`. Both runner pools produce the same universal archive and run both architecture
checks. This recovery job only creates a CI artifact.

Keep direct download links in each README. After publishing, CI verifies the uploaded
assets against the build checksums before updating the links in one commit. The first split
release replaces the single Android link with three architecture links. The push must
fast-forward `main`. If the branch has advanced, review the newer changes before retrying.

Keep copyright and license years consistent and preserve the LocalSend attribution bundled in Kaze. Retain
`# [FOSS_REMOVE]` and paired `// [FOSS_REMOVE_START]` / `// [FOSS_REMOVE_END]` markers used
by [the FOSS script](../scripts/remove_proprietary_dependencies.sh). Run stripping only on a
disposable copy. Before any authorized distribution verify the Kaze executable, publisher,
app identity, resources and destination independently of upstream packaging defaults.
