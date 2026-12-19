FFmpeg 9.1 对应源码包（gyan.dev essentials 构建）
=================================================

本目录是 Flawless Screen Capture-Al_16606 v5.0.0 内置 FFmpeg 的构建信息，
随 FFmpeg 9.1 对应源码一起打包进 GitHub Release 的 ffmpeg-9.1-source.tar.xz，
也单独保存在仓库的 ffmpeg/GYAN_BUILD_INFO/，供任何人审阅和复现。


一、对应的二进制
----------------
程序内置的 FFmpeg 来自 gyan.dev：

  ffmpeg version 9.1-essentials_build-www.gyan.dev
  built with gcc 16.2.0 (Rev6, Built by MSYS2 project)
  libavutil      61. 19.100 / 61. 19.100
  libavcodec     63. 24.100 / 63. 24.100
  libavformat    63. 16.100 / 63. 16.100
  libavdevice    63.  5.100 / 63.  5.100
  libavfilter    12.  8.100 / 12.  8.100
  libswscale     10.  5.100 / 10.  5.100
  libswresample   7.  6.100 /  7.  6.100

  ffmpeg.exe  110590976 bytes  sha256=ed8f66cb877087a96f5bbb40a2944f0e764f2ad8870d5cb647360d912e62bc07

上游官方包（完整包，不是仅 exe）：
  https://github.com/GyanD/codexffmpeg/releases/tag/9.1
  ffmpeg-9.1-essentials_build.7z
  bytes:  36671021
  sha256: 835b9a733445ba7a56a37a26cf7bde84e2f3ce7da2a8ec984276bb2abb1b922c
  已下载并解包核对：其 bin/ffmpeg.exe 与上面本项目内置 ffmpeg.exe 哈希完全一致。


二、对应的上游源码
------------------
gyan.dev 官方包 README.txt 声明的源码位置：

  https://github.com/FFmpeg/FFmpeg/commit/74e4393595cf2b5857f0da925c4e0dd74ea306e5

即 FFmpeg 9.1 release 树（提交说明 doc/APIchanges: add 9.1 cut line）。
官方发布源码 tarball：https://ffmpeg.org/releases/ffmpeg-9.1.tar.xz
本仓库 ffmpeg/source/ffmpeg-9.1-src-74e4393595.tar.gz 为同版本源码树备份，
不含本目录 GYAN_BUILD_INFO 或 licenses 许可副本；Release 附件
ffmpeg-9.1-source.tar.xz 则把 FFmpeg 9.1 源码与本目录 GYAN_BUILD_INFO、
licenses 许可资料一起打包，并已与官方 tarball 解压内容逐文件核对。

两份归档的 FFmpeg 源码部分是同一官方源码树，均已与官方 tarball 解压内容核对。


三、构建与安装信息
------------------
本目录：
  configure.txt           从发布 ffmpeg.exe 的 ffmpeg -version 实测提取的 60 个 configure 开关
  build-essentials.sh     根据实测配置与外部库版本编写的复现参考脚本
  GPL-LIBRARIES.txt       GPL 家族主要外部编码库：版本 + 许可提示 + 源码地址
  external-libraries.txt  gyan 官方 9.1 essentials README 的外部库版本块（37 项）
  gyan-official-README.txt gyan 官方包内未经修改的 README.txt（构建配置、版本、许可证）
  version.txt             本发布 ffmpeg.exe 的 ffmpeg -version 实测输出

说明：gyan.dev 未公开发布其内部完整构建脚本。build-essentials.sh 是根据实测
configure 参数与官方版本清单编写的参考脚本，不是 gyan 官方脚本；本次发布没有
声称逐库完整重放该脚本。实际二进制来自上面按 SHA-256 核对的官方 gyan 包，
其构建配置、工具链、外部库版本均已如实记录。

vanilla ffmpeg-9.1 源码按默认参数不能直接生成 gyan 的 essentials 配置，因此
除完整源码外还需这些配置/版本信息。它们共同说明发布二进制的来源。


四、许可
--------
该构建启用 --enable-gpl --enable-version3，ffmpeg -L 输出：

  GNU General Public License, version 3 of the License, or (at your option) any later version.

整体按 GPL-3.0-or-later 分发。FFmpeg: Copyright (c) 2000-2026 the FFmpeg developers。
许可证原文位于 ../licenses/GPL-3.0.txt、LGPL-2.1.txt、LGPL-3.0.txt、GPL-2.0.txt，
上游 LICENSE 说明见 ../licenses/FFmpeg-LICENSE.md，署名见 ../licenses/FFmpeg-CREDITS.txt。

gyan essentials 静态构建还链接 libx264、libx265、libxvid、libvidstab、librubberband、
AviSynth+ 等独立项目；它们各自的源码不在 FFmpeg 主源码树中，详见 GPL-LIBRARIES.txt
与 ../licenses/FFmpeg-EXTERNAL-LIBRARIES.md。若要公开再分发此预编译二进制，应确认
这些库对应源码与构建材料也可获取，或自行从源码构建并发布完整对应材料。

本说明是工程技术资料，不构成法律意见。


五、包内结构（Release 的 ffmpeg-9.1-source.tar.xz）
---------------------------------------------------
  ffmpeg-9.1/                       FFmpeg 9.1 官方源码树（11,025 个文件）
  ffmpeg-9.1/GYAN_BUILD_INFO/       本目录：构建配置、实测输出、外部库版本与声明
  ffmpeg-9.1/licenses/              GPL/LGPL/FFmpeg LICENSE、CREDITS 与外部库完整清单副本
                                    （与仓库 ffmpeg/licenses/ 一致，方便只下载对应源码包的人自查）
