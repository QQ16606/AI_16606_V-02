# FFmpeg 9.1 essentials 静态构建的外部库清单

本清单对应 **gyan.dev FFmpeg 9.1 release essentials**（`--enable-gpl --enable-version3 --enable-static`）官方包 `ffmpeg-9.1-essentials_build.7z` 内 `README.txt` 的 “release-essentials external libraries' versions”。官方包 SHA-256 `835b9a733445ba7a56a37a26cf7bde84e2f3ce7da2a8ec984276bb2abb1b922c`，其 `bin/ffmpeg.exe` 与本项目内置 FFmpeg 哈希完全一致（`ed8f66...bc07`）。

> 这是上游构建信息与许可提示，不替代各项目具体版本的 LICENSE。许可栏是上游常见许可的概述，最终以各项目随版本发布的许可证为准；不构成法律意见。

## 1. GPL 家族组件（影响整体分发许可）

| 组件 | gyan 9.1 版本/提交 | 用途 | 上游许可提示 | 上游源码 |
|---|---|---|---|---|
| AviSynth+ (`avisynth+`) | `v3.7.6-82-gb5ec8855` | AviSynth 脚本/帧服务 | GPL（见上游；常见 GPL-2.0-or-later） | <https://github.com/AviSynth/AviSynthPlus> |
| libx264 (`x264`) | `0.165.3223` | H.264 / AVC 编码 | GPL-2.0-or-later；另有商业许可 | <https://code.videolan.org/videolan/x264> |
| libx265 (`x265`) | `4.3-107-g0aa41217` | H.265 / HEVC 编码 | GPL-2.0-or-later；另有商业许可 | <https://bitbucket.org/multicoreware/x265_git> |
| libxvid (`xvidcore`) | `1.3.7-5` | MPEG-4 ASP 编码 | GPL-2.0-or-later | <https://labs.xvid.com/> |
| libvidstab (`vidstab`) | `v1.1.0-291-ge2445c4` | 视频去抖 / 稳定 | GPL-2.0-or-later | <https://github.com/georgmartius/vid.stab> |
| librubberband (`rubberband`) | `v4.0.0-2-ge4296ac` | 音频变速 / 变调 | GPL-2.0-or-later；另有商业许可 | <https://github.com/breakfastquay/rubberband> |

FFmpeg 与这些 GPL 组件静态合并后的整体按 **GPL-3.0-or-later** 分发。官方 FFmpeg 包内的 `ffmpeg -L` 明确输出 GPL version 3 or later。

## 2. essentials 构建实际启用的其它外部库

| 组件 | gyan 9.1 版本/提交 | 典型用途 | 上游许可提示（以该版本为准） | 上游源码 |
|---|---|---|---|---|
| cairo | `1.18.6-9-g07adef44b` | 2D 图形（drawvg 等） | LGPL-2.1-only 或 MPL-1.1（双许可） | <https://gitlab.freedesktop.org/cairo/cairo> |
| libaom (`aom`) | `v3.15.3-196-ge0425ecc02` | AV1 编解码 | BSD-2-Clause 类 + 专利条款 | <https://aomedia.googlesource.com/aom/> |
| libass | `0.17.5-25-g21b5a54` | ASS/SSA 字幕渲染 | ISC | <https://github.com/libass/libass> |
| libcurl (`curl`) | `curl-8_23_0-379-g9637d6b844` | HTTP(S) / 网络传输 | curl license（MIT 类） | <https://github.com/curl/curl> |
| libfreetype (`freetype`) | `VER-2-15-0-30-gdbb00e52` | 字体栅格化 | FTL 或 GPL-2.0-only（双许可） | <https://gitlab.freedesktop.org/freetype/freetype> |
| libfribidi (`fribidi`) | `v1.0.18` | 双向文本算法 | LGPL-2.1-or-later | <https://github.com/fribidi/fribidi> |
| libharfbuzz (`harfbuzz`) | `15.1.0-143-g7621b1cf` | 文本 shaping | MIT（旧版措辞） | <https://github.com/harfbuzz/harfbuzz> |
| libgme (`game-music-emu`) | `0.6.3-250-g8238afd` | 游戏音乐格式解码 | LGPL（见上游 COPYING） | <https://github.com/libgme/game-music-emu> |
| libgsm (`gsm`) | `1.0.24-1` | GSM 语音编解码 | 宽松许可（见上游 COPYING） | <https://www.quut.com/gsm/> |
| libmp3lame (`lame`) | `4.0-1` | MP3 编码 | LGPL（LAME 上游声明） | <https://github.com/lameproject/lame> |
| libopencore-amrnb / amrwb (`opencore-amr`) | `0.1.6-1` | AMR-NB / AMR-WB 解码 | Apache-2.0（上游声明） | <https://sourceforge.net/projects/opencore-amr/> |
| libopenjpeg (`openjpeg2`) | `2.5.4-2` | JPEG 2000 编解码 | BSD-2-Clause | <https://github.com/uclouvain/openjpeg> |
| libopenmpt (`openmpt`) | `libopenmpt-0.2.6774-beta20-11233-g8ec17a9c` | 模块音乐解码 | BSD-3-Clause | <https://github.com/OpenMPT/openmpt> |
| libopus (`opus`) | `v1.6.1-101-g0145a624` | Opus 编解码 | BSD-3-Clause | <https://github.com/xiph/opus> |
| libspeex (`speex`) | `Speex-1.2.1-58-g09b569d` | Speex 语音编解码 | BSD-3-Clause 类 | <https://github.com/xiph/speex> |
| libsrt (`srt`) | `v1.5.7-25-g80e0bc4` | SRT 传输 | MPL-2.0 | <https://github.com/Haivision/srt> |
| libssh | `0.12.2-1` | SSH/SFTP | LGPL（见上游 COPYING） | <https://www.libssh.org/> |
| libtheora (`theora`) | `v1.2.0alpha1-224-g28fd5ec` | Theora 视频编解码 | BSD-3-Clause | <https://github.com/xiph/theora> |
| libvmaf (`vmaf`) | `v3.2.1-71-ga6ed0f1` | 视频质量评估 | BSD-3-Clause 类（见上游） | <https://github.com/Netflix/vmaf> |
| libvo-amrwbenc | `v0.1.3-7-g884dd24` | AMR-WB 编码 | Apache-2.0（上游声明） | <https://sourceforge.net/projects/opencore-amr/> |
| libvorbis (`vorbis`) | `v1.3.7-37-g1b75110b` | Vorbis 音频编解码 | BSD-3-Clause | <https://github.com/xiph/vorbis> |
| libvpx (`vpx`) | `v1.17.0-100-ge019cffb8` | VP8/VP9 编解码 | BSD-3-Clause | <https://github.com/webmproject/libvpx> |
| libwebp | `v1.6.0-398-g7c382bd` | WebP 图像编解码 | BSD-3-Clause | <https://github.com/webmproject/libwebp> |
| libzimg (`zimg`) | `release-3.0.6-253-g67e0603` | 缩放/色彩转换 | 见上游 LICENSE（宽松型） | <https://github.com/sekrit-twc/zimg> |
| libzmq (`zeromq`) | `4.3.5-5` | ZeroMQ 消息队列 | MPL-2.0 | <https://github.com/zeromq/libzmq> |
| OpenAL Soft (`openal-soft`) | `255a0e2785` | OpenAL 音频捕获/播放 | LGPL-2.0-or-later（OpenAL Soft） | <https://github.com/kcat/openal-soft> |
| SDL (`SDL`) | `release-3.4.0-1837-gfda4ece27` | 简单 DirectMedia 层 | zlib | <https://github.com/libsdl-org/SDL> |
| VapourSynth | `R82-2-gdfe97e09` | 帧服务 | LGPL（见上游 COPYING） | <https://github.com/vapoursynth/vapoursynth> |

`mediafoundation` 是 gyan 构建开关中的 Windows Media Foundation 系统 API 绑定，不是需要单独打包的独立开源库。

## 3. 基础依赖与硬件加速支持

gyan README 的 External libraries 还列出 `bzlib`、`gmp`、`gnutls`、`iconv`、`libfontconfig`、`libxml2`、`lzma`、`zlib` 等基础依赖；它们由 MSYS2/UCRT 工具链及依赖图引入，README 的外部版本块未单列其版本。常见上游为 bzip2（BSD 类）、GMP（LGPLv3+/GPLv2+ 双许可）、GnuTLS（LGPL-2.1-or-later）、libiconv（LGPL）、fontconfig（MIT 类）、libxml2（MIT）、XZ/liblzma（公共领域/0BSD 类）、zlib（zlib）。

硬件加速支持相关：README 列出版本 `amf-headers 1.5.3-1`、`ffnvcodec n13.1.15.0-4-gf205307`、`libvpl v2.17.0-2-g412c5cf`、`vaapi 2.11.0.pre1-281-gf052e984`，并列出 CUDA、cuVID、NVENC/NVDEC、D3D11VA/D3D12VA/DXVA2、AMF、Intel QSV/libmfx、VAAPI 等。这些主要是 FFmpeg 对显卡驱动/系统 API/厂商头文件的支持；实际运行依赖用户显卡驱动，不表示随包可再分发闭源驱动。

## 4. 再分发者应做什么

1. 保留本清单、`../GYAN_BUILD_INFO/` 中的实测配置/版本资料、`licenses/` 下的 GPL/LGPL/FFmpeg LICENSE 原件，以及项目 `NOTICE.md` / `COMMERCIAL.md` / `README.md`。
2. 在同一 Release 提供含 FFmpeg 9.1 主源码与 `GYAN_BUILD_INFO/` 的 `ffmpeg-9.1-source.tar.xz`。
3. 对静态链接进二进制的 GPL/其它外部库，确认所用版本的源码与构建脚本可获取；GPL 组件需要满足 GPLv3 对应源码要求，不能只提供 FFmpeg 主仓库而忽略它们。本仓库的 FFmpeg 主源码包不等同于 gyan 全部第三方库的源码合集。
4. 若修改二进制/FFmpeg、升级或更换构建，重新核对版本、许可证、哈希和源码可用性，不要沿用旧声明。
5. 上述信息是项目整理的工程技术清单，不替代针对具体分发方式的专业法律意见。

更完整的项目说明见仓库中的 `ffmpeg/FFMPEG-SOURCE.md`（说明文件，不随对应源码 tar.xz 重复打包）；简明的 GPL 库清单见 [GYAN_BUILD_INFO/GPL-LIBRARIES.txt](../GYAN_BUILD_INFO/GPL-LIBRARIES.txt)。
