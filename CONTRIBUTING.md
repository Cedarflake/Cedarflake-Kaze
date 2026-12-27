# Contributing to Cedarflake Kaze

The [Alpha 8 feature freeze](AGENTS.md#feature-freeze) applies to all apps and the CLI.

Kaze shares one desktop workspace and one phone interface. Read the [product overview](README.md) for the user
workflow and the [development guide](support/docs/README.md#run-kaze) to run it locally.

Open a pull request against `Cedarflake/Cedarflake-Kaze` on `main`. Explain the change
from the user's perspective, the platforms you checked and any behavior that still needs
a device. Use [focused checks](support/docs/verification.md#choosing-checks) for the affected
code. Review generated changes alongside their sources. Keep personal files, device
identifiers, credentials and raw logs out of examples.

## Translations

The [English resource](app/assets/i18n/en.json) is the source and fallback for Slang.
Edit the corresponding files in [app/assets/i18n](app/assets/i18n). Keep placeholders,
plural forms and translator metadata intact. Provide new interface strings in every supported
locale. Match localized release entries to the order in [the changelog](app/assets/CHANGELOG.md).
Files named `_missing_translations_*.json` are reports, not active translations.

Follow the [generation instructions](support/docs/verification.md#toolchains-and-generation).
Check the affected screens in the target language. Include the generated Dart output
for the locales you changed.

## README and screenshots

Keep [English](README.md), [Simplified Chinese](support/readme/README_ZH.md) and [Japanese](support/readme/README_JA.md)
in sync. Describe the available product and link to Kaze packages only when published.
Use the [screenshot guide](support/readme/images/README.md) when a visible workflow changes.

## Bump Flutter

1. Update [`.fvmrc`](.fvmrc) and the Flutter and Dart constraints in the [workspace](pubspec.yaml),
   [app](app/pubspec.yaml) and [isolate package](packages/localsend_isolates/pubspec.yaml).
2. Point `support/submodules/flutter` and `FLUTTER_VERSION` in the [workflows](.github/workflows)
   at the same release. Do not change the checkout of a shared SDK used by another project.
3. Review [upgrade checks](support/docs/verification.md#upgrade-checks), regenerate affected
   files and verify all five hosts.

## Attribution

Kaze is maintained independently. Keep the [license](LICENSE), bundled
[LocalSend license](app/assets/LocalSend-LICENSE.txt) and relevant credit notices.
Follow the [upstream guide](https://github.com/localsend/localsend/blob/main/CONTRIBUTING.md)
when contributing directly to LocalSend.
