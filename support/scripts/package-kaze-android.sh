#!/usr/bin/env bash
set -euo pipefail

version=${1:?Expected the Kaze version followed by the target ABIs}
shift
output=app/build/app/outputs/flutter-apk
tools="$ANDROID_HOME/build-tools/36.0.0"
build=$(sed -n 's/^version: .*+\([0-9][0-9]*\).*/\1/p' app/pubspec.yaml)
shopt -s nullglob
files=("$output"/*.apk)
if [[ -z "$build" || $# == 0 || ${#files[@]} != "$#" ]]; then
  echo "Expected one APK per requested ABI ($*), found: ${files[*]}" >&2
  exit 1
fi

for abi in "$@"; do
  apk="$output/app-$abi-release.apk"
  test -s "$apk"
  unzip -tq "$apk"
  badging=$("$tools/aapt" dump badging "$apk")
  grep -F "package: name='com.cedarflake.kaze' versionCode='$build' versionName='${version%%-*}'" <<< "$badging"
  grep -F "application-label:'Kaze'" <<< "$badging"
  if grep -q '^application-debuggable' <<< "$badging"; then
    echo "Debuggable APK: $apk" >&2
    exit 1
  fi
  entries=$(unzip -Z1 "$apk")
  actual=$(awk -F/ '$1 == "lib" && NF >= 3 {print $2}' <<< "$entries" | sort -u)
  if [[ "$actual" != "$abi" ]]; then
    echo "$apk must contain only $abi, found: $actual" >&2
    exit 1
  fi
  grep -Fx 'assets/flutter_assets/assets/LocalSend-LICENSE.txt' <<< "$entries"
  if grep -Eq '^assets/flutter_assets/assets/img/(logo\.ico|logo-256\.png|logo-32-white\.png)$' <<< "$entries"; then
    echo "Desktop assets found in $apk" >&2
    exit 1
  fi
  for lib in libapp.so libflutter.so librust_lib_localsend_app.so; do
    grep -Fx "lib/$abi/$lib" <<< "$entries"
  done
done
