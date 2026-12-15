# 发布到 Apple App Store

> **当前状态**：已于 2026-12-16 在真实 Mac（Xcode 27.2）上完成归档、分发签名与上传，App Store Connect App ID `6847702257`、Bundle ID `com.liangchen82.twilightwardens`。版本 1.0（Build 1）已提交审核，当前状态为 **等待审核**（提交 ID `831ac470-8542-4209-9b68-94421eb9a155`）。  
> **尚待完成**：Apple 审核通过后，由开发者手动发布版本；只有发布完成才代表 App 正式上架。
>
> **中国大陆合规**：安全评估与 AIGC 服务声明均已提交，两项状态均为“有效”。
>
> **定价政策**：不做免费游戏，起步价 **US$1.99**。暮光守卫美区当前价 US$1.99（175 个国家或地区，2026-12-16 生效）；账号下其余付费 App 均不低于 US$1.99。

## 已准备好的内容

| 内容 | 位置 |
| --- | --- |
| 原生 iOS 工程（SwiftUI + WKWebView） | `ios/TwilightWardens.xcodeproj` |
| 原生外壳代码 | `ios/TwilightWardens/TwilightWardensApp.swift`、`GameView.swift` |
| 完全离线的游戏包（Three.js r168 已内嵌） | `ios/TwilightWardens/index.html` |
| 1024×1024 App 图标（RGB，无透明通道） | `ios/TwilightWardens/Assets.xcassets/AppIcon.appiconset/AppIcon-1024.png` |
| 隐私清单 | `ios/TwilightWardens/PrivacyInfo.xcprivacy` |
| Mac 归档脚本 | `ios/archive.sh` |
| App Store 完整文案与问卷建议 | `docs/app-store/app-store-listing.md` |
| 中英文隐私政策（Markdown + HTML） | `docs/app-store/privacy-policy.md`、`privacy-policy.html` |
| iPhone 6.1/6.3" 截图 ×3（1206×2622） | `docs/app-store/screenshots/iphone-6.1-6.3-*.png` |
| iPad 13" 截图 ×3（2064×2752） | `docs/app-store/screenshots/ipad-13-*.png` |
| 第三方许可 | `ios/THIRD_PARTY_NOTICES.md` |

### 原生外壳做了什么

- 用 SwiftUI 的 `UIViewRepresentable` 承载 `WKWebView`，从 App Bundle 读取 `index.html`，**不加载任何远程页面**。
- 使用临时性的 `WKWebsiteDataStore.nonPersistent()`，不保存网站数据；禁用 WebView 自身滚动、回弹、页面缩放、链接预览和前进后退手势，把交互交给游戏。
- 注入 `window.__twHaptic` 桥接：放置防御塔、升级成功、金币不足、敌人到达基地、波次来临与胜负结算会触发 `UIImpactFeedbackGenerator` / `UINotificationFeedbackGenerator` 原生触感。
- 仅允许 `file://` 与 `about:` 导航；不请求相机、定位、通讯录、通知等任何权限。
- Info.plist 由 Xcode 构建设置生成，声明离线使用、暗色启动界面、iPhone/iPad 横竖屏，以及 `ITSAppUsesNonExemptEncryption = NO`。

## 上架前你需要准备

1. **Mac + Xcode**：从 Mac App Store 安装当前版本的 Xcode，首次启动同意许可并安装附加组件。Apple 对提交构建所用的 Xcode / SDK 版本有要求，请保持更新。
2. **Apple 开发者账号**：付费的 Apple Developer Program 个人会员（你已确认具备）。在 Xcode › Settings › Accounts 中用该 Apple ID 登录。
3. **Team ID**：登录 [Apple Developer Account](https://developer.apple.com/account)，在 Membership details 中查看 10 位 Team ID。
4. **默认 Bundle ID**：工程默认使用 `com.liangchen82.twilightwardens`。若该标识不可用，可改成你拥有的反向域名标识；Xcode 会自动为该 Bundle ID 创建 App ID 与描述文件（自动签名）。App Store Connect 的 App 记录必须使用同一个 Bundle ID。
5. **确认商店信息**：App 名称是否可用（如被占用可改用 `暮光守卫：极光塔防`）、价格（**付费制，团队起步价 US$1.99**）、版权署名与审核联系人信息。详见 `docs/app-store/app-store-listing.md`。
6. **隐私政策公网地址**：在仓库 Settings › Pages 中将 Source 设为 `Deploy from a branch`，分支选 `main`、目录选 `/docs`，保存后访问  
   `https://liangchen82.github.io/twilight-wardens-3d/app-store/privacy-policy.html`。  
   若暂不启用 Pages，可先使用 GitHub 上的 Markdown 页面作为备用 URL（见商店文案文档）。

## 在 Mac 上完成发布

### 第 1 步：拿到工程并用 Xcode 验证

```bash
git clone git@github.com:liangchen82/twilight-wardens-3d.git
cd twilight-wardens-3d
open ios/TwilightWardens.xcodeproj
```

1. 左侧 Project navigator 选中 **TwilightWardens** 工程，再在 TARGETS 中选中 **TwilightWardens**。
2. 打开 **Signing & Capabilities** 标签页：Team 选择你的开发者团队；确认 Bundle Identifier（默认 `com.liangchen82.twilightwardens`）可用；保持 **Automatically manage signing** 勾选。
3. 可先选择任意 iPhone 模拟器，按 `⌘R` 运行，确认画面、触控建造、双指缩放、升级面板与触感都正常。建议同时在真机测试。

> 工程采用通用的 Xcode 工程格式（`objectVersion 56`），可由 Xcode 15 及更新版本打开；提交时请使用 Apple 当前要求的 Xcode / iOS SDK 版本。由于准备环境是 Windows，尚未实际执行 `xcodebuild`；若 Xcode 给出编译或工程警告，请把完整日志发给开发者继续修正。

### 第 2 步：创建 App Store Connect 应用记录

打开 [App Store Connect](https://appstoreconnect.apple.com) › **Apps** › 左上角 **+** › **New App**：

- **Platform**：iOS
- **Name**：`暮光守卫`（被占用则用 `暮光守卫：极光塔防`）
- **Primary Language**：简体中文
- **Bundle ID**：选择与 Xcode 中一致的 `com.liangchen82.twilightwardens`
- **SKU**：`twilightwardens001`（唯一即可，不会展示给用户）
- **User Access**：Full Access

创建后，在 App 信息中填写：

- 主要类别：**游戏 › 策略**
- 内容分级：按实际问卷填写（轻度卡通/幻想战斗，以问卷结果为准）
- 价格与销售范围：**不做免费游戏，起步价 US$1.99**；暮光守卫已设为 US$1.99（全部 175 个国家或地区，美区基准价）
- App 隐私：选择 **Data Not Collected / 不收集数据**，不进行追踪
- 隐私政策 URL、支持 URL：见 `docs/app-store/app-store-listing.md`

### 第 3 步：归档、上传 Build

推荐直接使用 Xcode Organizer（最稳妥）：

1. 在 Xcode 顶部工具栏选择 **Any iOS Device (arm64)**（不要选模拟器）。
2. 菜单 **Product › Archive**，等待编译与归档结束。
3. 归档完成后 Organizer 会自动打开；选择刚生成的 Archive，点击 **Distribute App**。
4. 选择 **App Store Connect** › **Upload**，按向导确认签名、图标与内容后上传。
5. 上传完成后等待 App Store Connect 处理 Build（通常数分钟到数十分钟，会有邮件通知）。

也可以先在终端生成归档，再交给 Organizer 上传：

```bash
cd ios
chmod +x archive.sh
TEAM_ID=你的10位TeamID ./archive.sh
```

脚本会用自动签名归档，并在完成后打开 Xcode Organizer，随后按上面的第 3–5 步上传即可。  
可选：`BUNDLE_ID=com.你的域名.twilightwardens VERSION=1.0 BUILD_NUMBER=1 ./archive.sh` 可覆盖默认值。

> 如果你想走纯命令行导出/上传，仓库内有 `ios/ExportOptions.plist` 供 `xcodebuild -exportArchive` 使用；上传可通过 Xcode Organizer 或 Apple 官方的 Transporter App / App Store Connect API Key 完成。首次上架建议使用 Organizer，少踩签名与凭证的坑。

### 第 4 步：填写商店页面并提交审核

1. 在 App Store Connect 的版本页面 **1.0 Prepare for Submission** 中，从 `docs/app-store/app-store-listing.md` 复制：
   - 推广文字、关键词、描述、What's New
   - 带灵动岛的 iPhone（中等显示屏）三张截图与 iPad 13" 三张截图，分别上传到对应尺寸槽位
   - 支持 URL、隐私政策 URL、版权
2. 在 **App Review Information** 中填写你的真实联系人信息，并粘贴文档中的「审核备注」（记得把邮箱替换为你的邮箱）。
3. 确认 Build 已选择处理完成的版本；出口合规选择不使用加密（与 Info.plist 的 `ITSAppUsesNonExemptEncryption = NO` 一致）。
4. **App 发布** 建议先选「手动发布此版本」，方便你在审核通过后自行确认上线。
5. 点击 **Add for Review** / **Submit for Review**。后续 Apple 可能会在 Resolution Center 向你提问；按真实情况回复即可。

### 第 5 步：审核通过后发布

审核通过后，在 App Store Connect 中手动发布（或由你事先选择自动发布）。App Store 的审核时长与是否通过由 Apple 决定，本项目不能保证具体时间或结果。

## 关于审核风险的说明

- 本 App 是 **HTML5 / Three.js 游戏**，通过原生 WKWebView 运行，并加入了离线资源、原生触感与完整触控适配。这类 HTML5 游戏可被 App Store 接受，但 Apple 的 App Review Guideline 4.2（Minimum Functionality）会审查「仅把网页套壳」的应用；如果审核员认为功能不足，可能要求补充原生能力或拒绝。
- 若遇到 4.2 反馈，可考虑的增强方向：Game Center 成就与排行榜、iCloud 存档、原生菜单/暂停/设置界面、更多原生触感与辅助功能、本地通知等。不要用隐藏功能或误导审核员的方式规避审核。
- 请勿在 App Store 文案或截图中宣称与 Apple 官方有关联；本项目名称、图标与内容均为独立作品。
- 本仓库不能代替你的法律、税务或版权确认；提交前请确保名称、图标和内容不存在第三方权利冲突，并按你所在地区要求完成 Apple 的开发者协议与税务设置。

## 已完成的验证（本仓库侧）

- `ios/TwilightWardens/index.html` 在禁用网络的浏览器上下文中正常启动、进行波次与战斗、触摸建塔、升级与结算，**网络请求数为 0**，控制台零报错。
- 离线包中不包含 jsDelivr、importmap 或外部图片/字体/脚本引用；Three.js r168 以 esbuild IIFE 内嵌，MIT 许可声明随 HTML 与应用仓库一并保留。
- 触感桥接在离线包中通过模拟验证：放置 → `medium`、金币不足/非法建造 → `warning`、升级 → `success`。
- 工程文件通过 `pbxproj` 解析校验；资源、Info.plist 构建设置与 plist 文件均通过静态检查。

## 尚未完成、无法在 Windows 环境代替完成的部分

- 在真实 Mac 上打开工程、编译、在模拟器/真机运行。
- 用你的 Apple 开发者团队签名并上传 Build。
- 在 App Store Connect 创建应用记录、填写价格/联系人、提交给 Apple 审核。
- Apple 审核与最终在 App Store 上架。

完成这些后，请把 Xcode 构建日志或 App Store Connect 的反馈发回来，我可以继续协助修复或迭代。
