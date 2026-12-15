# Twilight Wardens · iOS

这是《暮光守卫》的原生 iOS 外壳工程（SwiftUI + WKWebView）。完整的上架步骤、签名与 App Store Connect 设置见仓库根目录的 [APP_STORE.md](../APP_STORE.md)。

## 快速开始（macOS + Xcode）

```bash
open TwilightWardens.xcodeproj
```

在 Xcode 中选中 **TwilightWardens** target › Signing & Capabilities › 选择你的 Team，然后选择真机或模拟器运行。

生成 Release Archive 并打开 Organizer：

```bash
TEAM_ID=你的10位TeamID ./archive.sh
```

随后在 Xcode Organizer 中选择 **Distribute App › App Store Connect › Upload**。

## 文件说明

- `TwilightWardensApp.swift` — SwiftUI App 入口。
- `GameView.swift` — `WKWebView` 包装、离线加载、触感桥接与导航白名单。
- `index.html` — 离线构建的完整游戏，Three.js r168 与所有 CSS/JS/图标均已内嵌。
- `Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png` — App Store 图标（1024×1024，RGB 无透明）。
- `PrivacyInfo.xcprivacy` — 隐私清单（不追踪、不收集数据）。
- `ExportOptions.plist` — 可选命令行导出配置。
- `THIRD_PARTY_NOTICES.md` — Three.js 的 MIT 许可声明。

> 当前仓库准备环境为 Windows，尚未在真实 Mac 上执行 `xcodebuild`；首次在 Xcode 中打开时如遇签名或编译问题，请提供日志。
