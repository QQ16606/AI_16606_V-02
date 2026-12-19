#!/usr/bin/env bash
# ============================================================================
# build-essentials.sh
# 复现 gyan.dev FFmpeg 9.1-essentials_build 外部库布局的参考脚本
#
# 重要说明（请先读）：
#   1. gyan.dev 没有公开发布其内部构建脚本；本文件不是 gyan 官方脚本。
#   2. 本脚本依据发布 ffmpeg.exe 的 version.txt / configure.txt 实测配置，
#      以及官方 gyan 9.1 essentials 包 README 的外部库版本清单编写。
#   3. 它作为“构建与安装信息”的参考，并未在本项目发布流程中做过逐库完整重放。
#      不同库的构建系统、版本与参数会变化，实际重建需按各库文档逐项调整。
#   4. 本发布二进制本身来自经过 SHA-256 核对的官方 gyan 包（见 ../checksum.txt
#      与 ../FFMPEG-SOURCE.md），不是本脚本的构建产物。
#
# 目标环境：Windows 10+、MSYS2 UCRT64、gcc 16.2.0（Rev6, MSYS2 project）、
#           POSIX shell / make / cmake / meson / ninja / pkg-config / nasm / yasm。
# 外部库：先按 external-libraries.txt、GPL-LIBRARIES.txt 获取对应源码并静态安装
#         到 $PREFIX。不同库的构建选项请参考上游；下面仅示例通用流程。
# FFmpeg：使用 ffmpeg/ 对应源码（commit 74e4393595… 的 9.1 release 树）。
# ============================================================================
set -euo pipefail

PREFIX="${PREFIX:-/local64}"
FFMPEG_SRC="${FFMPEG_SRC:-$PWD/ffmpeg-9.1}"
JOBS="${JOBS:-$(nproc)}"
mkdir -p "$PREFIX"

if [ ! -f "$FFMPEG_SRC/configure" ]; then
  echo "请设置 FFMPEG_SRC 指向 FFmpeg 9.1 源码目录（含 configure）" >&2
  exit 1
fi

# ---------------------------------------------------------------------------
# 1) 外部库
# 源码与版本获取：
#   - GPL 家族：见 GPL-LIBRARIES.txt 的仓库与版本提示。
#   - 全部外部库版本：见 external-libraries.txt、gyan-official-README.txt。
# gyan 使用 MSYS2/MinGW 静态工具链；通常每个库以 ./configure --prefix="$PREFIX"
# --enable-static --disable-shared 或 CMake/Meson 的静态选项安装到 $PREFIX。
# 建议逐库记录实际 checkout commit 与 configure 参数并保存补丁。
# 以下不伪造可在所有环境一键成功的完整第三方构建命令。
# ---------------------------------------------------------------------------
echo "[1/2] 请先按 GPL-LIBRARIES.txt / external-libraries.txt 准备静态外部库到 $PREFIX"

# ---------------------------------------------------------------------------
# 2) FFmpeg：以下 60 个开关逐字来自本发布 ffmpeg.exe 的 `ffmpeg -version`。
#    toolchain 的 pkg-config / 交叉编译环境需使这些 --enable-* 被检测到。
# ---------------------------------------------------------------------------
mapfile -t FFMPEG_FLAGS < <(grep '^--' "$(dirname "$0")/configure.txt")
"$FFMPEG_SRC/configure" \
  --prefix="$PREFIX" \
  "${FFMPEG_FLAGS[@]}"

make -j"$JOBS"
echo "构建完成后可用生成程序检查：./ffmpeg -hide_banner -version"
echo "若版本、许可证或外部库集合改变，必须更新所有声明、源码与哈希，不可直接沿用原发布标记。"
