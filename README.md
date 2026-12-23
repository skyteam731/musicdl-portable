# Musicdl Portable Launcher

为 [Musicdl](https://github.com/CharlesPikachu/musicdl) 提供 macOS 和 Windows 的便携启动器。此仓库维护启动脚本及打包工具。Musicdl 本体由上游维护，首次启动时从 PyPI 安装固定版本 2.14.2。

## 使用

从 Releases 下载 Musicdl-Portable.zip，完整解压后运行：

- macOS（Apple Silicon / Intel）打开 `启动 macOS.command`。
- Windows x64 打开 `Start-Windows.bat`。

首次运行需要联网下载 Python 3.12 和依赖。运行环境与下载结果保存在解压目录中，歌曲默认位于 `musicdl_outputs`。搜索后用方向键移动、空格选择、Enter 确认。部分音源还需要上游文档列出的额外工具。仅下载有权使用的内容并遵守平台条款。

已运行过的目录迁移后，请按使用说明清理自动生成的环境，再启动。macOS 如缺少执行权限，可对启动文件执行 chmod +x。

## 上游源码

上游 Musicdl 2.14.2 以 Git 子模块形式引用，路径为 `vendor/musicdl`。克隆后运行 `git submodule update --init --recursive` 获取源码。子模块固定到具体提交，源码由上游仓库提供。启动器仍从 PyPI 安装已发布版本。

## 从源码打包

需要 Python 3。运行 `python3 build.py`，脚本从 PyPI 获取固定版本 uv 工具并核对清单中的 SHA-256。输出位于 `dist/`。Windows 可使用 `py build.py`。

macOS Apple Silicon 的初始化和版本启动已验证。Windows 和 Intel macOS 尚未实机验证。

## 上游与许可

Musicdl 的许可及使用限制见[上游仓库](https://github.com/CharlesPikachu/musicdl)。本项目不打包 Musicdl 本体。随发行包提供的 uv 工具许可见 `licenses/`，来源为 [uv](https://github.com/astral-sh/uv)。
