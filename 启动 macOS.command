#!/bin/zsh
set -e
cd "${0:A:h}"
export UV_PYTHON_INSTALL_DIR="$PWD/.python"
export UV_CACHE_DIR="$PWD/.cache"
case "$(uname -m)" in
  arm64) UV="$PWD/runtime-tools/uv-macos-arm64" ;;
  x86_64) UV="$PWD/runtime-tools/uv-macos-x64" ;;
  *) echo "Unsupported architecture"; exit 1 ;;
esac
if [[ ! -x "$UV" ]]; then chmod +x "$UV"; fi
if [[ ! -x .venv/bin/python ]]; then
  echo "首次运行需要联网安装 Python 和 Musicdl。"
  "$UV" python install 3.12 --no-bin --no-registry
  "$UV" venv --managed-python --python 3.12 .venv
fi
if ! .venv/bin/python -c 'import importlib.metadata as m; assert m.version("musicdl") == "2.14.2"' 2>/dev/null; then
  "$UV" pip install --python .venv/bin/python "musicdl==2.14.2" --index-url https://pypi.org/simple
fi
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
exec .venv/bin/python -c 'import sys; sys.argv[0]="musicdl"; from musicdl.musicdl import MusicClientCMD; MusicClientCMD()' "$@"
