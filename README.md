# Flawless Screen Capture-Al_16606

原名 ProStream Recorder / AI_16606。基于 Electron 的 Windows x64 桌面录屏工具：WebCodecs / MediaRecorder 采集编码，内置 FFmpeg 封装，另含 `focus-rig` 光标运镜引擎。v5.0.0 为把产品/进程名改为 **Flawless Screen Capture-Al_16606** 并完成全部窗口录制兼容优化的开源版本。

## 功能

- 视频编码 AV1 / VP9 / H.264 / VP8；分辨率 4K / 2K / 1080p / 720p；帧率最高 240 FPS
- 容器 WebM（推荐）与 MP4（实验性）；系统声音环回、增益 / BBEE / Limiter
- **整屏和全部窗口录制**：Electron 35 默认 WGC 窗口采集对多数外部窗口报 `Source is not capturable` / `NotReadableError`；项目改用 GDI 窗口采集回退，并验证枚举到的全部窗口可采集
- 选择器按「屏幕 / 全部窗口」分组，支持标题搜索、应用图标/占位图、键盘选择、窗口缩放
- 光标运镜：录制时旁路采集鼠标轨迹，录完自动生成放大/取景版，原片保留不覆盖

## 目录结构

```text
.
├── README.md                     # 本说明
├── LICENSE                       # GPLv3 全文
├── NOTICE.md                     # 第三方组件与许可总览
├── COMMERCIAL.md                 # GPLv3 + 商业授权双许可说明
├── publish-release.bat           # 交互式一键 GitHub 发布脚本
├── 源码/                         # Electron 应用源码、package.json / lock
├── ffmpeg/                       # FFmpeg 合规资料（针对本次 essentials 构建）
│   ├── FFMPEG-SOURCE.md          # 实际构建、哈希、对应源码、静态库与许可
│   ├── GYAN_BUILD_INFO/          # 实测 configure/version、库版本、参考脚本
│   ├── licenses/                 # GPL/LGPL 全文、FFmpeg LICENSE / CREDITS、库清单
│   ├── source/                   # FFmpeg 9.1 源码归档备份（.tar.gz，tracked）
│   ├── buildconf.txt             # 60 个实测 configure 开关
│   ├── checksum.txt              # 原始 ffmpeg.exe SHA-256
│   ├── version.txt               # 实测 ffmpeg -version 输出
│   └── README.txt                # gyan 官方包 README 原件
└── releases/                     # 本地 Release 附件（二进制被 Git 忽略）
    ├── RELEASE_NOTES.md          # 发布说明（tracked）
    ├── SHA256SUMS.txt            # 全部二进制/源码附件哈希（tracked）
    ├── Flawless-Screen-Capture-Al_16606.exe
    ├── ffmpeg-9.1.exe            # 可选：单独调用 FFmpeg 9.1 essentials
    └── ffmpeg-9.1-source.tar.xz  # 必需：FFmpeg 源码 + GYAN_BUILD_INFO
```

## 构建

环境：Windows 10/11 x64、Node.js 20+、npm registry 可达。

```powershell
cd 源码
npm ci
npm start       # 本地运行
npm run build   # 产物：源码\dist\Flawless Screen Capture-Al_16606.exe
```

源码仓库不提交二进制。构建前把 gyan.dev 的 **FFmpeg 9.1 release essentials** 放到 `源码/ffmpeg.exe`；本发布版本的原始 FFmpeg SHA-256 为 `ed8f66cb877087a96f5bbb40a2944f0e764f2ad8870d5cb647360d912e62bc07`。详细参数、为什么保留 `GYAN_BUILD_INFO`、许可证边界见 [`ffmpeg/FFMPEG-SOURCE.md`](ffmpeg/FFMPEG-SOURCE.md)。

## 下载与 Releases

预编译程序、可选的独立 FFmpeg 程序、FFmpeg 对应源码包和校验清单通过 **GitHub Releases** 发布，不进入 Git 历史：

| Release 附件 | 说明 |
|---|---|
| `Flawless-Screen-Capture-Al_16606.exe` | Windows x64 便携主程序，106,017,704 字节；SHA-256 `3be4915d…c30422`。GitHub 上传会把空格规范为连字符，本 Release 资产即用此名；本地 `npm run build` 产物仍为带空格文件名 |
| `ffmpeg-9.1.exe`（可选） | gyan.dev FFmpeg 9.1 essentials 原始二进制，110,590,976 字节；SHA-256 `ed8f66…bc07` |
| `ffmpeg-9.1-source.tar.xz` | **GPLv3 必需**：FFmpeg 9.1 完整源码 + `GYAN_BUILD_INFO/` + `licenses/`，12,136,672 字节；SHA-256 `02530d…7d67` |
| `SHA256SUMS.txt` | 上列全部附件的 SHA-256 |

`releases/SHA256SUMS.txt` 与 `releases/RELEASE_NOTES.md` 可随仓库跟踪；EXE、FFmpeg 源码 tar.xz 等由 `.gitignore` 排除。仓库 `ffmpeg/source/` 的 `.tar.gz` 是 FFmpeg 源码的 Git 内备份（不含构建信息与许可副本），与 Release 附件中的源码部分等价。运行 `publish-release.bat` 可按提示一键 push、打 tag 并通过 `gh` 上传附件。

## 许可（务必阅读）

- 项目自有源码默认 **GPL-3.0-or-later**：允许商业使用与收费，但对外分发程序/衍生作品必须按 GPLv3 提供完整对应源码、保留版权和许可，不能闭源分发。
- 如需闭源商业授权，须另行取得版权持有人的书面许可，详见 [`COMMERCIAL.md`](COMMERCIAL.md)。该商业授权不覆盖任何第三方组件。
- **内置 FFmpeg 及其静态库**是第三方组件，按各自原始许可证授权；本具体 gyan 9.1 essentials 构建为 **GPL-3.0-or-later**，不适用本项目双许可。对应源码、官方包/二进制哈希、实际 configure、外部库版本和许可全文见 [`ffmpeg/FFMPEG-SOURCE.md`](ffmpeg/FFMPEG-SOURCE.md) 与 [`ffmpeg/GYAN_BUILD_INFO/`](ffmpeg/GYAN_BUILD_INFO/)。
- Electron / electron-builder / Chromium / npm 依赖的许可见 [`NOTICE.md`](NOTICE.md) 及各包自带 LICENSE。

## 发布合规要点

1. **只上传 EXE 不够**：同一 Release 必须同时包含 `ffmpeg-9.1-source.tar.xz`；推荐也附带独立 `ffmpeg-9.1.exe` 与 `SHA256SUMS.txt`。
2. 发布前确认 `ffmpeg/checksum.txt`、`ffmpeg/version.txt`、实际二进制与源码归档哈希互相一致；若更换 FFmpeg 版本/构建/库，必须同步更新所有声明、版本、哈希与附件。
3. gyan.dev 的 GPLv3 静态构建还链接 libx264、libx265、libxvid、libvidstab、librubberband、AviSynth+ 等独立项目；FFmpeg 主源码包不等于这些库的源码合集。公开分发预编译二进制时，应取得并向下载者提供这些库对应的源码/构建材料，或自行从源码构建并发布完整对应材料。详见 `ffmpeg/licenses/FFmpeg-EXTERNAL-LIBRARIES.md`。

本仓库是工程合规资料，不构成法律意见。
