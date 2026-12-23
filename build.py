"""Build the portable launcher bundle using pinned uv wheels."""
import hashlib
import io
import json
from pathlib import Path
import shutil
import urllib.request
import zipfile

root = Path(__file__).resolve().parent
out = root / "dist" / "Musicdl-Portable"
if out.exists():
    raise SystemExit("dist/Musicdl-Portable already exists; move it before rebuilding.")
tools = out / "runtime-tools"
tools.mkdir(parents=True)
for name in ("启动 macOS.command", "Start-Windows.bat", "使用说明.txt"):
    shutil.copy2(root / name, out / name)
shutil.copytree(root / "licenses", out / "licenses")
manifest = json.loads((root / "uv-manifest.json").read_text())
for name, item in manifest.items():
    with urllib.request.urlopen(item["url"], timeout=120) as response:
        data = response.read()
    if hashlib.sha256(data).hexdigest() != item["sha256"]:
        raise SystemExit("Wheel checksum mismatch: " + name)
    with zipfile.ZipFile(io.BytesIO(data)) as wheel:
        executable = "uv.exe" if name.endswith(".exe") else "uv"
        member = next(n for n in wheel.namelist() if n.endswith("/" + executable))
        (tools / name).write_bytes(wheel.read(member))
    (tools / name).chmod(0o755)
shutil.make_archive(str(out.parent / "Musicdl-Portable"), "zip", out.parent, out.name)
print(out.parent / "Musicdl-Portable.zip")
