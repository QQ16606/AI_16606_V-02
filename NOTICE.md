# NOTICE — 许可与第三方组件

## 本项目自有源码（`源码/` 及项目原创逻辑）

- 许可：**GPL-3.0-or-later + 商业授权的双许可模式**，见 [`LICENSE`](LICENSE) 与 [`COMMERCIAL.md`](COMMERCIAL.md)。
- 默认 GPLv3：**允许商业使用与收费**；但对外分发修改版、集成版、衍生作品或二进制（包括重写、改写、换语言实现全部逻辑）时，必须以 GPLv3 公开**完整对应源码**并保留声明，不得闭源。
- 闭源商用需另行取得作者的书面商业授权。本项目许可仅约束原创部分，不覆盖第三方组件，也不改变其许可；未经授权闭源分发即超出本项目授权范围。

## 内置 FFmpeg（随发布二进制分发）

- 来源：gyan.dev，`FFmpeg 9.1-essentials_build-www.gyan.dev`
- 对应源码提交：`74e4393595cf2b5857f0da925c4e0dd74ea306e5`
- 许可证：**GPL-3.0-or-later**（编译配置含 `--enable-gpl --enable-version3 --enable-static`）
- 对应源码附件、二进制/源码哈希、实际 configure、版本清单、许可全文见 [`ffmpeg/FFMPEG-SOURCE.md`](ffmpeg/FFMPEG-SOURCE.md)
- FFmpeg 主源码树外还静态链接 libx264、libx265、libxvid、libvidstab、librubberband、AviSynth+ 等；完整版本、许可提示和上游源码见 [`ffmpeg/licenses/FFmpeg-EXTERNAL-LIBRARIES.md`](ffmpeg/licenses/FFmpeg-EXTERNAL-LIBRARIES.md)、[`ffmpeg/GYAN_BUILD_INFO/GPL-LIBRARIES.txt`](ffmpeg/GYAN_BUILD_INFO/GPL-LIBRARIES.txt)。这些独立库的源码不在 FFmpeg 主源码包内，再分发者须一并确认其对应源码可获取。

## Electron 与前端/构建依赖

| 组件 | 版本 | 许可 | 说明 |
|---|---|---|---|
| Electron | 35.5.1 | MIT（内含 Chromium 等另有各自许可） | 桌面运行时；npm 包内 `LICENSE`、`LICENSES.chromium.html` 等上游声明适用 |
| electron-builder | 24.13.3 | MIT | 构建期打包 |
| npm 传递依赖 | 锁定于 `源码/package-lock.json` | 各包 LICENSE | 包含 `@electron/asar`、`7zip-bin`、`builder-util` 等；不属本项目原创代码 |

Electron 打包版通常随附 `LICENSE.electron.txt`、`LICENSES.chromium.html` 等运行时分发声明；再分发时请保留。上述第三方许可不适用本项目商业授权。

## 说明

本 NOTICE 用于归属与许可提示，如与随附许可证原文冲突，以对应许可证原文为准；不构成法律意见。
