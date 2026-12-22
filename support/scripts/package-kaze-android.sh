#!/usr/bin/env bash
set -euo pipefail

version=$1
apk=app/build/app/outputs/flutter-apk/app-release.apk
tools="$ANDROID_HOME/build-tools/36.0.0"
test -s "$apk"
unzip -tq "$apk"
"$tools/aapt" dump badging "$apk" > "$RUNNER_TEMP/badging.txt"
grep -F "package: name='com.cedarflake.kaze'" "$RUNNER_TEMP/badging.txt" | grep -F "versionName='${version%%-*}'"
grep -F "application-label:'Kaze'" "$RUNNER_TEMP/badging.txt"
if grep -q '^application-debuggable' "$RUNNER_TEMP/badging.txt"; then
  echo 'Debuggable APK' >&2
  exit 1
fi
unzip -Z1 "$apk" > "$RUNNER_TEMP/apk-files.txt"
grep -Fx 'assets/flutter_assets/assets/LocalSend-LICENSE.txt' "$RUNNER_TEMP/apk-files.txt"
for abi in armeabi-v7a arm64-v8a x86_64; do
  for lib in libapp.so libflutter.so librust_lib_localsend_app.so; do
    grep -Fx "lib/$abi/$lib" "$RUNNER_TEMP/apk-files.txt"
  done
done
