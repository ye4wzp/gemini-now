#!/usr/bin/env python3
"""Build the relocatable macOS launcher using native system tools."""
import pathlib
import plistlib
import shutil
import subprocess
import sys

root = pathlib.Path(__file__).resolve().parent
destination = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else root / "dist/Gemini Now.app"
if destination.exists():
    raise SystemExit(f"Refusing to overwrite {destination}")
destination.parent.mkdir(parents=True, exist_ok=True)
subprocess.run(["/usr/bin/osacompile", "-o", str(destination), str(root / "launcher.applescript")], check=True)
resources = destination / "Contents/Resources"
shutil.copy2(root / "launch.zsh", resources / "launch.zsh")
shutil.copy2(root / "GeminiNow.icns", resources / "GeminiNow.icns")
plist_path = destination / "Contents/Info.plist"
with plist_path.open("rb") as stream:
    metadata = plistlib.load(stream)
for key in list(metadata):
    if key.startswith("NS") and key.endswith("UsageDescription"):
        del metadata[key]
metadata.update({
    "CFBundleName": "Gemini Now",
    "CFBundleDisplayName": "Gemini Now",
    "CFBundleIdentifier": "local.gemininow.launcher",
    "CFBundleShortVersionString": "1.0.0",
    "CFBundleVersion": "1",
    "CFBundleIconFile": "GeminiNow",
    "LSUIElement": True,
    "LSMultipleInstancesProhibited": False,
    "NSAppleEventsUsageDescription": "Gemini Now 需要打开终端，在你选择的文件夹中启动 Antigravity CLI (agy)。",
    "CFBundleDocumentTypes": [{
        "CFBundleTypeName": "Folder",
        "CFBundleTypeRole": "Viewer",
        "LSHandlerRank": "Alternate",
        "LSItemContentTypes": ["public.folder"],
    }],
})
with plist_path.open("wb") as stream:
    plistlib.dump(metadata, stream)
subprocess.run(["/usr/bin/codesign", "--force", "--sign", "-", str(destination)], check=True)
print(destination)
