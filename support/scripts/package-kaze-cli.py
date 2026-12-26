"""Build and smoke-test the native Kaze terminal client from the repository root."""

import os
import platform
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


def package(version):
    host = platform.system()
    windows = host == "Windows"
    mac = host == "Darwin"
    if not mac and platform.machine().lower() not in {"x86_64", "amd64"}:
        raise ValueError("The Windows and Linux packages require an x64 runner")
    suffix = {"Windows": "windows-x64", "Linux": "linux-x64", "Darwin": "macos-universal"}[host]
    binary = "kaze-cli.exe" if windows else "kaze-cli"
    build = ["cargo", "build", "--locked", "--release", "--package", "kaze-cli"]
    env = dict(os.environ, KAZE_RELEASE_VERSION=version, CARGO_PROFILE_RELEASE_STRIP="symbols")
    target = Path(env.get("CARGO_TARGET_DIR", "target"))

    with tempfile.TemporaryDirectory() as temp:
        stage = Path(temp) / "package"
        stage.mkdir()
        shutil.copyfile("LICENSE", stage / "LICENSE")
        if mac:
            slices = []
            for arch in ("aarch64-apple-darwin", "x86_64-apple-darwin"):
                subprocess.run([*build, "--target", arch], env=env, check=True)
                slices.append(target / arch / "release" / binary)
            subprocess.run(["lipo", "-create", *slices, "-output", stage / binary], check=True)
            subprocess.run(["codesign", "--force", "--sign", "-", stage / binary], check=True)
        else:
            subprocess.run(build, env=env, check=True)
            shutil.copy2(target / "release" / binary, stage / binary)

        base = f"dist/Cedarflake-Kaze-{version}-cli-{suffix}"
        archive = shutil.make_archive(base, "gztar" if host == "Linux" else "zip", stage)
        extracted = Path(temp) / "check"
        if mac:
            # The system extractor restores the executable bit stored in the ZIP.
            subprocess.run(["unzip", "-q", archive, "-d", extracted], check=True)
        else:
            shutil.unpack_archive(archive, extracted)
        exe = extracted / binary
        if (extracted / "LICENSE").read_bytes() != Path("LICENSE").read_bytes():
            raise ValueError("Missing or altered license")
        if mac:
            subprocess.run(["lipo", exe, "-verify_arch", "arm64", "x86_64"], check=True)
            subprocess.run(["codesign", "--verify", "--strict", exe], check=True)
        actual = subprocess.check_output([exe, "--version"], text=True, timeout=15).strip()
        if actual != f"kaze-cli {version}":
            raise ValueError(f"Unexpected executable version: {actual}")
        subprocess.run([exe, "send", "--help"], check=True, timeout=15)
        print(archive)


if __name__ == "__main__":
    package(sys.argv[1])
