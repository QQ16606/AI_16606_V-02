# FFmpeg 对应源码与许可声明

本仓库随发布二进制提供的 FFmpeg 为 gyan.dev 的 **9.1-essentials_build** 静态构建，构建配置含 `--enable-gpl --enable-version3`，按 **GPL-3.0-or-later** 分发。按 GPLv3 第 6 条，分发二进制时须同时提供对应源码与构建信息；`ffmpeg/` 目录即为此设置。

- 应用源码：Electron / JavaScript（本仓库 `源码/`），项目自有代码采用参考同类项目的 **GPLv3-or-later + 商业授权双许可**；默认 GPL-3.0-or-later，闭源商用需另行书面授权，详见 [`COMMERCIAL.md`](../COMMERCIAL.md)。该双许可不适用于 FFmpeg 等第三方。
- 内置 FFmpeg：gyan.dev FFmpeg **9.1 essentials**，GPL-3.0-or-later。
- 实际发行程序：`Flawless-Screen-Capture-Al_16606.exe` v5.0.0（GitHub Release 规范化后的资产名；本地构建产物原名带空格），SHA-256 `3be4915daad8bdd6687c20b5450fbc3ca637120d45b941154d03a68544c30422`。
- Release 对应源码附件：`releases/ffmpeg-9.1-source.tar.xz`（FFmpeg 9.1 源码 + `GYAN_BUILD_INFO/` + `licenses/`）。
- 仓库内源码备份：`ffmpeg/source/ffmpeg-9.1-src-74e4393595.tar.gz`。

## 1. 内置二进制

| 项目 | 内容 |
|---|---|
| 组件 | FFmpeg |
| 版本 | `9.1-essentials_build-www.gyan.dev` |
| 构建者 | gyan.dev（<https://www.gyan.dev/ffmpeg/builds/>） |
| 工具链 | gcc 16.2.0（Rev6，Built by MSYS2 project），静态链接 |
| 版权 | Copyright (c) 2000-2026 the FFmpeg developers |
| 许可证 | **GPL-3.0-or-later**（`ffmpeg -L` 实测输出） |
| 上游标注源码提交 | `FFmpeg/FFmpeg` `74e4393595cf2b5857f0da925c4e0dd74ea306e5` |
| 随应用内置的原始 `ffmpeg.exe` | 110,590,976 字节，SHA-256 `ed8f66cb877087a96f5bbb40a2944f0e764f2ad8870d5cb647360d912e62bc07` |

上游官方二进制包核对：

- gyan.dev 官方 GitHub Release：<https://github.com/GyanD/codexffmpeg/releases/tag/9.1>（2026-11-20）。
- 官方包 `ffmpeg-9.1-essentials_build.7z`：36,671,021 字节，SHA-256 `835b9a733445ba7a56a37a26cf7bde84e2f3ce7da2a8ec984276bb2abb1b922c`。
- 本项目已下载此包并核对 SHA-256；解出的 `bin/ffmpeg.exe` 为 110,590,976 字节、SHA-256 `ed8f66...bc07`，与项目内置的 `源码/ffmpeg.exe`、`releases/ffmpeg-9.1.exe` **逐字节相同**。
- 原始 FFmpeg 校验：`ffmpeg/checksum.txt`；构建输出：`ffmpeg/version.txt`。

## 2. 对应源码的两份归档

| 归档 | 文件名与 SHA-256 | 内容 |
|---|---|---|
| Release 主附件（含构建信息） | `releases/ffmpeg-9.1-source.tar.xz`，12,136,672 字节，SHA-256 `02530d38a717ba27ddaa848c1314e4f8055a3cfdb264781d7e76bf24da7b7d67` | 顶层 `ffmpeg-9.1/`：FFmpeg 9.1 官方源码树 + `GYAN_BUILD_INFO/`（7 个文件）+ `licenses/`（7 个文件）；共 11,039 个文件、93,796,460 字节 |
| 仓库内跟踪备份（无构建信息） | `ffmpeg/source/ffmpeg-9.1-src-74e4393595.tar.gz`，18,049,085 字节，SHA-256 `0d780687e57a378003b8c32fadfc03ebfe4d42752dded2ee50115c1bb7242c80` | 顶层 `FFmpeg-74e4393595/`：同一官方源码树，**不含** `GYAN_BUILD_INFO/`、`licenses/` |

两份归档的 FFmpeg 源码部分等价，仅顶层目录名不同；构建信息 `GYAN_BUILD_INFO/`、`licenses/` 在 Release 的 `tar.xz` 内含有一份，同时在仓库 `ffmpeg/GYAN_BUILD_INFO/`、`ffmpeg/licenses/` 单独跟踪，便于审阅。仓库内备份 `.tar.gz` 已实际提交到 Git，可在 GitHub main 取得。

官方 FFmpeg 9.1 发布源码 tarball 基准：

- <https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz>，12,557,532 字节，SHA-256 `1a4d394ae63d190a526cd052eb4415c156b5c5e2df37efab41a7de0b8fde2433`。
- 解压：11,025 个文件、93,638,336 字节，顶层 `ffmpeg-9.1/`。
- 本项目提供的 FFmpeg 源码已与此官方 tarball 解压树逐个 SHA-256 比较：**11,025 个文件全部相同**。
- Release 的 `ffmpeg-9.1-source.tar.xz` 是用此官方树重新打包，并加入 `GYAN_BUILD_INFO/` 与 `licenses/`；所以它是“对应源码+构建信息+许可资料”，不是官方 tarball 的未修改原字节。官方 tarball 的哈希单独列在此用于溯源。
- 与上游 Git 提交 `74e4393595cf2b5857f0da925c4e0dd74ea306e5` 树比较：所有共同源码文件 blob 相同；GitHub 树另有 27 个 .gitignore/.gitattributes 维护文件，而发布 tarball 不含它们并带生成的 `FF_VERSION=9.1`。

### 为什么除源码外还要构建信息

gyan 的 essentials 构建并非 FFmpeg 默认 vanilla 配置：它使用静态编译、`--disable-autodetect`、多组外部库、MSYS2/MinGW 工具链。仅拿官方源码按默认参数不能复现这个二进制。故将实际 configure 开关、工具链版本、外部库精确版本与许可证信息随源码一起提供，内容在 `ffmpeg/GYAN_BUILD_INFO/`：

| 文件 | 说明 |
|---|---|
| `README.txt` | 本构建的二进制、源码、构建信息与许可证索引 |
| `configure.txt` | 从发布 `ffmpeg.exe -version` 实测提取的 60 个 configure 开关 |
| `version.txt` | 本发布 `ffmpeg.exe` 的 `ffmpeg -version` 完整实测输出 |
| `external-libraries.txt` | gyan 官方 9.1 essentials 包 README 的全部外部库版本块（37 项） |
| `GPL-LIBRARIES.txt` | GPL 家族静态编码库的版本、许可提示、上游源码地址 |
| `gyan-official-README.txt` | gyan 官方包内原始 README.txt，未修改 |
| `build-essentials.sh` | 依据实测配置和版本编写的复现参考脚本；**不是 gyan 内部脚本，本次发布未声称逐库完整重放** |

Release 包内的 `ffmpeg-9.1/licenses/` 与仓库 `ffmpeg/licenses/` 相同，另放入 7 个许可/库清单文件，使 `GYAN_BUILD_INFO` 文案引用的 `../licenses/...` 在只下载 tar.xz 时同样存在（包括 GPL/LGPL 原文、FFmpeg LICENSE/CREDITS、外部库明细）。

gyan.dev 未公开发布其内部完整构建脚本；本项目如实标注参考脚本的边界，不虚构“官方一键构建脚本”。实际发布二进制来自已校验哈希的官方 gyan 9.1 包。

## 3. 第三方静态链接库

gyan essentials 构建静态链接多个独立项目，它们的源码不在 FFmpeg 主源码树中：

- **GPL 家族**：libx264 `0.165.3223`、libx265 `4.3-107-g0aa41217`、libxvid `1.3.7-5`、libvidstab `v1.1.0-291-ge2445c4`、librubberband `v4.0.0-2-ge4296ac`、AviSynth+ `v3.7.6-82-gb5ec8855` 等。它们与 FFmpeg 合并分发时整体按 GPL-3.0-or-later 约束。
- **其它库**：libaom、libvpx、libvmaf、libopus、libvorbis、libwebp、lame、openjpeg、zimg 等，采用 LGPL/MPL/BSD/MIT/zlib/Apache 类许可，保留各自声明。

准确版本、角色、许可提示和上游地址：

- `ffmpeg/GYAN_BUILD_INFO/GPL-LIBRARIES.txt`：简明 GPL/主要库清单。
- `ffmpeg/licenses/FFmpeg-EXTERNAL-LIBRARIES.md`：按 9.1 版本整理的完整工程清单。
- `ffmpeg/GYAN_BUILD_INFO/external-libraries.txt` / `gyan-official-README.txt`：gyan 原始版本证据。

**对应源码范围提示**：官方的 FFmpeg 主源码包与 `GYAN_BUILD_INFO` 并不自动包含所有第三方库的源码/构建材料。若要公开再分发此预编译 gyan 二进制，应向其确认并随 Release 提供完整对应构建材料，或自行从源码重建并随包发布所有对应源码；不能把清单或上游链接说成已经包含了全部库源码。本仓库只如实提供已取得的 FFmpeg 主源码与构建信息。

## 4. 许可证文本

| 文件 | 来源/说明 |
|---|---|
| `ffmpeg/licenses/GPL-3.0.txt` | GNU GPL v3 全文（FFmpeg `COPYING.GPLv3` / gyan 包 `LICENSE`） |
| `ffmpeg/licenses/GPL-2.0.txt` | GNU GPL v2 全文 |
| `ffmpeg/licenses/LGPL-2.1.txt` | GNU LGPL v2.1 全文 |
| `ffmpeg/licenses/LGPL-3.0.txt` | GNU LGPL v3 全文 |
| `ffmpeg/licenses/FFmpeg-LICENSE.md` | FFmpeg 上游许可证总览 |
| `ffmpeg/licenses/FFmpeg-CREDITS.txt` | FFmpeg 官方 CREDITS |

FFmpeg 本身的 `LICENSE.md` 说明大多数文件 LGPL2.1+，但本具体构建启用 `--enable-gpl --enable-version3`，因此整体实际输出与分发许可为 GPL-3.0-or-later。许可证是第三方各自授权，不适用本项目对自有代码的双许可选择。

## 5. 发布与再分发注意

1. GitHub Release 同时上传 `releases/Flawless-Screen-Capture-Al_16606.exe`、可选的 `releases/ffmpeg-9.1.exe`、`releases/ffmpeg-9.1-source.tar.xz`、`releases/SHA256SUMS.txt` 与 `releases/RELEASE_NOTES.md`（本地 `npm run build` 产物原名带空格，发布暂存时重命名为连字符，GitHub 上传不会再把连字符变成点）。
2. `releases/` 中二进制被 `.gitignore` 排除，不入 Git；`v5.0.0` tag 对应的仓库源码与上述源码附件共同构成可获取版本。
3. 不要删除历史 Release 的 FFmpeg 对应源码附件；若更换 FFmpeg 版本、构建、工具链或任何静态库，必须更新本目录所有声明、版本、哈希、源码归档并重新核对。
4. 若将项目重新打包，`源码/package.json` 的 `extraResources` 会把 `源码/ffmpeg.exe` 放进应用包内 `resources/ffmpeg.exe`；请确保它是已核对的 GPL 兼容构建。

本文件为项目整理的工程合规说明，不构成法律意见。
