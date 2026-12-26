"""Point the Kaze READMEs at the published files from this build."""

import json
import re
import sys
from pathlib import Path

ANDROID = {
    "arm64-v8a": "ARM64",
    "armeabi-v7a": "ARMv7",
    "x86_64": "x86_64",
}
CLI = {
    "cli-windows-x64.zip": "Windows x64",
    "cli-macos-universal.zip": "macOS universal",
    "cli-linux-x64.tar.gz": "Linux x64",
}
PACKAGES = (
    "windows-x64-setup.exe",
    "windows-x64-portable.zip",
    *(f"android-{abi}.apk" for abi in ANDROID),
    "macos-universal.zip",
    "linux-x64.tar.gz",
    "ios-unsigned.ipa",
    *CLI,
)


def update_downloads(version, manifest, readmes, release):
    tag = f"v{version}"
    if release["draft"] or release["tag_name"] != tag:
        raise ValueError(f"Expected published release {tag}")

    root = "https://github.com/Cedarflake/Cedarflake-Kaze/releases/download"
    assets = {asset["name"]: asset for asset in release["assets"]}
    checksums = {name: digest for digest, name in (line.split() for line in manifest.read_text().splitlines())}
    documents = {path: path.read_bytes().decode("utf-8") for path in readmes}

    # Migrate the single Android link only after the first split release is live.
    legacy = re.compile(
        rf' · <a href="({re.escape(root)}/v([\w.+-]+)/Cedarflake-Kaze-\2)-android\.apk">Android APK</a>'
    )
    for path, content in documents.items():
        if legacy.search(content):
            links = ' · '.join(
                rf'<a href="\g<1>-android-{abi}.apk">{label}</a>' for abi, label in ANDROID.items()
            )
            documents[path] = legacy.sub(f'<br>\n  Android APK · {links}', content)

    # Add the CLI row once, after its first verified release.
    ios = re.compile(rf'(<a href="{re.escape(root)}/v[\w.+-]+/Cedarflake-Kaze-[\w.+-]+-ios-unsigned\.ipa">[^<]+</a>)(\r?\n)(?=</p>)')
    cli_links = " · ".join(
        f'<a href="{root}/{tag}/Cedarflake-Kaze-{version}-{suffix}">{label}</a>' for suffix, label in CLI.items()
    )
    for path, content in documents.items():
        documents[path] = ios.sub(rf"\1<br>\2  CLI · {cli_links}\2", content)

    for suffix in PACKAGES:
        name = f"Cedarflake-Kaze-{version}-{suffix}"
        url = f"{root}/{tag}/{name}"
        asset = assets[name]
        if asset["state"] != "uploaded" or asset["size"] <= 0 or asset["browser_download_url"] != url:
            raise ValueError(f"Download unavailable for {name}")
        if asset["digest"] != f"sha256:{checksums[name]}":
            raise ValueError(f"Checksum mismatch for {name}")

        link = re.compile(rf'href="{re.escape(root)}/v([\w.+-]+)/Cedarflake-Kaze-\1-{re.escape(suffix)}"')
        for path, content in documents.items():
            documents[path], count = link.subn(f'href="{url}"', content)
            if count != 1:
                raise ValueError(f"Expected one {suffix} link in {path}, found {count}")

    for path, content in documents.items():
        path.write_bytes(content.encode("utf-8"))


if __name__ == "__main__":
    update_downloads(sys.argv[1], Path(sys.argv[2]), map(Path, sys.argv[3:]), json.load(sys.stdin))
