# Flawless Screen Capture-Al_16606 — Release 说明

Windows x64 便携录屏程序 v5.0.0（原 ProStream Recorder / AI_16606）。这是产品/进程名改为 **Flawless Screen Capture-Al_16606**、并完成全部窗口录制兼容后的开源发布。

## 重点更新

- **全部窗口录制**：Electron 35 默认 WGC 窗口采集在 Windows 11 对多数外部窗口报 `Source is not capturable` / `NotReadableError`；改用 GDI 窗口采集回退后，整屏及枚举到的全部窗口均可实际录制，系统声音环回、WebM/MP4 链路均已验证。
- 录制源选择器按「屏幕 / 全部窗口」分组，支持标题搜索、应用图标或占位图、键盘选择与缩放。
- 取消选择时明确取消，不再自动回退整屏录制；仅当请求系统音频时才授予环回。
- 保留 WebM（VP9/Opus）与 MP4（H.264/AAC）录制、AV1/VP8、光标运镜 `focus-rig`（录后自动出片、原片保留）等功能。

## 资产（作为 Release 附件上传）

| 附件 | 大小 | SHA-256 | 说明 |
|---|---:|---|---|
| `Flawless-Screen-Capture-Al_16606.exe` | 106,017,704 字节 | `3be4915daad8bdd6687c20b5450fbc3ca637120d45b941154d03a68544c30422` | 主程序，Electron x64 便携版，内置 FFmpeg（GitHub 资产名用连字符；本地构建产物原名带空格） |
| `ffmpeg-9.1.exe` | 110,590,976 字节 | `ed8f66cb877087a96f5bbb40a2944f0e764f2ad8870d5cb647360d912e62bc07` | 可选：gyan.dev FFmpeg 9.1 essentials 原始程序，供单独调用 |
| `ffmpeg-9.1-source.tar.xz` | 12,136,672 字节 | `02530d38a717ba27ddaa848c1314e4f8055a3cfdb264781d7e76bf24da7b7d67` | **GPLv3 必需**：FFmpeg 9.1 完整对应源码 + `GYAN_BUILD_INFO/` + `licenses/` |
| `SHA256SUMS.txt` | — | 汇总上列附件 | 全部资产的 SHA-256 校验清单 |

主程序已内置 FFmpeg，普通用户只需下载主程序；独立 FFmpeg 可选。**任何情况下都必须把 `ffmpeg-9.1-source.tar.xz` 与 EXE 放在同一个 Release。**

下载后请核对 `SHA256SUMS.txt`。主程序未配置商业代码签名，Windows SmartScreen 可能提示未知发布者；核对 SHA-256 后再运行。

## 许可与合规

- **项目自有源码**：GPLv3-or-later + 商业授权双许可，默认 GPLv3，允许商业使用与收费；对外分发须开源完整对应源码，闭源商用需另行取得版权持有人的书面商业授权。见仓库根目录 `LICENSE` / `COMMERCIAL.md`，第三方见 `NOTICE.md`。
- **内置 FFmpeg**：gyan.dev `9.1-essentials_build-www.gyan.dev`，GCC 16.2.0 / MSYS2，`ffmpeg -L` 为 **GPL-3.0-or-later**。它属于第三方组件，不适用本项目双许可。
- **对应源码**：本 Release 的 `ffmpeg-9.1-source.tar.xz` 是官方 FFmpeg 9.1 源码树（提交 `74e4393595cf2b5857f0da925c4e0dd74ea306e5`）加 `GYAN_BUILD_INFO/`（实测 configure/version、外部库版本、许可与复现参考脚本）和 `licenses/`。仓库 `ffmpeg/source/ffmpeg-9.1-src-74e4393595.tar.gz` 另备一份不含构建信息的等价 FFmpeg 源码归档。
- 完整说明见仓库 `ffmpeg/FFMPEG-SOURCE.md`。gyan essentials 还静态链接 libx264、libx265、libxvid、libvidstab、librubberband、AviSynth+ 等独立项目；完整清单见 `ffmpeg/GYAN_BUILD_INFO/GPL-LIBRARIES.txt` 与 `ffmpeg/licenses/FFmpeg-EXTERNAL-LIBRARIES.md`。这些库的源码不自动包含在 FFmpeg 主源码包内；再次公开分发该预编译二进制时，应确认其对应源码/构建材料可获取，或自行从源码构建并随发布提供完整对应材料。

## 源码

应用完整源码在本仓库 `v5.0.0` tag；二进制不入 Git 历史，统一作为 GitHub Release 附件。FFmpeg 对应源码同时以同一 Release 的 `ffmpeg-9.1-source.tar.xz` 和仓库内 `ffmpeg/source/` 备份提供。
