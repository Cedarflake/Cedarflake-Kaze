import runpy
import tempfile
import unittest
from pathlib import Path


SCRIPT = Path(__file__).with_name("update-kaze-downloads.py")
ROOT = SCRIPT.parents[2]
UPDATE = runpy.run_path(str(SCRIPT))["update_downloads"]
SUFFIXES = (
    "windows-x64-setup.exe", "windows-x64-portable.zip",
    "android-arm64-v8a.apk", "android-armeabi-v7a.apk", "android-x86_64.apk",
    "macos-universal.zip", "linux-x64.tar.gz", "ios-unsigned.ipa",
    "cli-windows-x64.zip", "cli-macos-universal.zip", "cli-linux-x64.tar.gz",
)


class DownloadLinks(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.manifest = Path(temp.name) / "SHA256SUMS.txt"
        self.documents = []
        for relative in ("README.md", "support/readme/README_ZH.md", "support/readme/README_JA.md"):
            copy = Path(temp.name) / Path(relative).name
            copy.write_bytes((ROOT / relative).read_bytes())
            self.documents.append(copy)

    def release(self, version):
        base = "https://github.com/Cedarflake/Cedarflake-Kaze/releases/download"
        assets = []
        with self.manifest.open("w") as manifest:
            for index, suffix in enumerate(SUFFIXES):
                name = f"Cedarflake-Kaze-{version}-{suffix}"
                digest = f"{index:064x}"
                manifest.write(f"{digest}  {name}\n")
                assets.append({
                    "name": name, "state": "uploaded", "size": 1024, "digest": f"sha256:{digest}",
                    "browser_download_url": f"{base}/v{version}/{name}",
                })
        return {"tag_name": f"v{version}", "draft": False, "assets": assets}

    def test_every_locale_links_all_builds_across_releases(self):
        for version in ("1.2.3-alpha.1", "1.2.3-alpha.2"):
            release = self.release(version)
            UPDATE(version, self.manifest, iter(self.documents), release)
            for path in self.documents:
                content = path.read_text(encoding="utf-8")
                self.assertNotIn("-android.apk", content)
                self.assertEqual(content.count("CLI · "), 1)
                for asset in release["assets"]:
                    self.assertEqual(content.count(asset["browser_download_url"]), 1)

    def test_incomplete_release_leaves_every_readme_intact(self):
        before = [path.read_bytes() for path in self.documents]
        for missing in (True, False):
            release = self.release("1.2.3")
            if missing:
                release["assets"].pop(4)
            else:
                release["assets"][-1]["digest"] = "sha256:wrong"
            with self.assertRaises((KeyError, ValueError)):
                UPDATE("1.2.3", self.manifest, self.documents, release)
            self.assertEqual([path.read_bytes() for path in self.documents], before)
