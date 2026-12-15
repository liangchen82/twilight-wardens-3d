# App Store 上架文案与元数据

> 除已固定的名称与 Bundle ID 外，带 `<…>` 的信息需要账号持有人在提交前填写或确认。版本号、价格和版权署名由你最终决定。

## 基本信息

| 字段 | 建议填写值 |
| --- | --- |
| App 名称（≤30 字符） | `暮光守卫`（若已被占用，可改用 `暮光守卫：极光塔防` 或 `Twilight Wardens`） |
| 副标题 Subtitle（≤30 字符） | `极光云端 · 3D 塔防` |
| Bundle ID | `com.liangchen82.twilightwardens`（与 Xcode 工程及 Apple Developer 后台的 App ID 保持一致；可在提交前改为你自己的域名反向标识） |
| SKU | `twilightwardens001` |
| 主要语言 | 简体中文 |
| 类别 | 游戏 › 策略（Games › Strategy） |
| 次级类别 | 可留空，或选择 游戏 › 休闲 |
| 版本号 | `1.0`，Build 号 `1`（`archive.sh` 默认会自动生成新的 Build 号） |
| 价格 | **付费**：团队政策不做免费游戏，起步价 **US$1.99**。暮光守卫已设为 US$1.99（无内购、无广告），2026-12-16 生效。 |
| 销售范围 | 已设置 175 个国家或地区 |
| 版权 | `© 2026 <你的姓名或组织名称>`（提交前替换为真实署名） |
| 年龄分级 | 请按实际问卷填写：包含轻度卡通/幻想战斗与爆炸特效，通常对应 **9+**；以 App Store Connect 问卷计算结果为准。不包含用户生成内容、赌博、恐怖或性内容。 |
| 广告 / 内购 | 无广告、无 App 内购买、无订阅 |
| 登录 | 不需要；无需提供演示账号 |

## 链接

| 字段 | 值 |
| --- | --- |
| 支持 URL（必填） | `https://github.com/liangchen82/twilight-wardens-3d/issues` |
| 隐私政策 URL（必填） | 启用 GitHub Pages（`main` 分支 `/docs` 目录）后使用：`https://liangchen82.github.io/twilight-wardens-3d/app-store/privacy-policy.html` |
| 隐私政策备用 URL（未启用 Pages 时可用） | `https://github.com/liangchen82/twilight-wardens-3d/blob/main/docs/app-store/privacy-policy.md` |
| 营销 URL（选填） | `https://github.com/liangchen82/twilight-wardens-3d` |
| 版权 / 联系方式 | App Store Connect 会要求在「App 审核信息」中填写联系人姓名、电话和邮箱，请填写你本人的真实信息。 |

> 推荐在 GitHub 仓库 Settings › Pages 中将 Source 设为 `main` 分支的 `/docs` 文件夹，即可获得干净的 HTTPS 隐私政策页面；隐私政策 HTML 位于 `docs/app-store/privacy-policy.html`。

## 推广文字 Promotional Text（≤170 字符）

```text
三波敌人已踏上云端小径，箭塔、冰塔与炮塔等你来布阵。极光云海上的 3D 塔防，离线畅玩。
```

## 关键词 Keywords（≤100 字符，英文逗号分隔）

```text
塔防,3D,策略,单机,离线,暮光守卫,箭塔,冰塔,炮塔,守城,极光,休闲
```

## 描述 Description（≤4000 字符）

```text
在暮色降临前，守住云海之上的最后一座要塞。

《暮光守卫》是一款以极光云海为舞台的 3D 塔防游戏。深蓝网格战场、象牙白砖石小径、珠光质感的防御塔与敌人，搭配浅色毛玻璃界面和细腻动效，让每一场守卫战都像一件精致的小小艺术品。

◆ 三种防御塔，自由布阵
· 箭塔：单体高伤，优先锁定最接近基地的敌人
· 冰塔：命中减速 50%，持续 2 秒，为队友争取时间
· 炮塔：抛物线炮弹，范围溅射伤害，专治成堆的敌人

◆ 三波来敌，层层升级
从暗影小鬼、荒原掠夺者与疾风劣魔，到最终登场的灰烬领主 Boss。每座塔最多可升级至 Lv.3，升级后伤害 +30%、射程 +15%，让每一次金币投入都更有底气。

◆ 触手可及的精致操作
单指拖拽旋转视角，双指捏合缩放战场；轻点底部塔坞选塔，再轻点发光网格即可建造；轻点已建成的塔打开升级面板。支持 iPhone 与 iPad 竖屏、横屏，并配有细腻的系统触感反馈。

◆ 纯粹的游戏体验
· 完全离线运行，无需联网
· 无需注册登录，无广告、无内购、无追踪
· 不收集任何个人数据

现在，选好你的第一座防御塔，让暮光为你闪耀。
```

## 此版本的新增内容 What's New

```text
首次发布 · 版本 1.0

· 极光云海 3D 塔防世界：三种防御塔、三波敌人与灰烬领主 Boss
· 浅色毛玻璃界面、底部升级抽屉与细腻的弹性动效
· 支持单指旋转、双指缩放与系统触感反馈
· iPhone 与 iPad 横竖屏适配
· 完全离线运行，无广告、无内购、无数据收集
```

## 截图（App Store Connect 按顺序上传）

文件位于 `docs/app-store/screenshots/`。iPhone 与 iPad 两组分别上传到对应设备尺寸；先上传主视觉「极光之上的 3D 塔防」，再上传升级与胜利画面。

| 顺序 | 带灵动岛的 iPhone 中等显示屏（1206×2622） | iPad 13 英寸（2064×2752） | 画面 |
| --- | --- | --- | --- |
| 1 | `iphone-6.1-6.3-01-hero.png` | `ipad-13-01-hero.png` | 极光之上的 3D 塔防（战斗主视觉） |
| 2 | `iphone-6.1-6.3-02-upgrade.png` | `ipad-13-02-upgrade.png` | 轻点升级，守住每一波（升级面板） |
| 3 | `iphone-6.1-6.3-03-victory.png` | `ipad-13-03-victory.png` | 三波守卫，完美收官（Victory 结算） |

App 预览视频（可选）未提供。

## App 审核信息

### 需要登录？

否。应用完全单机，无账号系统，无需提供测试账号。

### 审核备注（可复制到 App Store Connect › App Review Information › Notes）

```text
感谢审核！《暮光守卫》是一款完全离线的单机 3D 塔防游戏，无需登录、无内购、无广告，所有内容均已内置在 App 中，无需联网即可游玩。

操作说明：
1. 在底部选择箭塔、冰塔或炮塔，再轻点地面发光网格建造。
2. 轻点已建成的防御塔可打开升级面板；在手机上该面板会从底部滑出。
3. 单指拖拽旋转视角，双指捏合缩放；电脑模拟器上可使用鼠标拖拽与滚轮。
4. 按 1 / 2 / 3 或点击底部卡片选择塔种；按 Esc 或点击空白处关闭面板。

触感反馈：放置、升级、受击等操作会调用系统触感引擎提供轻微反馈，所有内容均在本地运行，不收集任何数据。

完整玩法：初始 150 金币、20 生命，共 3 波敌人；清空三波获胜，生命归零则 Game Over。无需账号，无最低年龄限制以外的限制内容。

联系邮箱：<your-email@example.com>（请替换为开发者本人邮箱）
```

### App 隐私（App Privacy）

- 数据收集：选择 **“否，我们不收集数据” / Data Not Collected**。
- 追踪：**不使用追踪**；不跨 App 或网站追踪用户。
- 第三方 SDK / 广告 / 分析：无。
- 权限：不请求任何相机、定位、通讯录、照片等权限。
- 隐私清单：`ios/TwilightWardens/PrivacyInfo.xcprivacy` 已声明不追踪、不收集数据。

### 出口合规（Export Compliance）

- 是否使用加密：**否**（App 不进行网络通信，也未实现自定义或标准加密算法）。
- 已在 Info.plist 构建设置中设置 `ITSAppUsesNonExemptEncryption = NO`，上传后通常无需重复填写。

### 内容版权

- 画面、角色、名称与代码由项目作者创作；唯一第三方程序库为 Three.js r168（MIT License，见 `ios/THIRD_PARTY_NOTICES.md`）。
- 如 App Store Connect 询问是否包含第三方内容，请按你的实际权属如实作答。

## 可选：英文元数据

如果后续添加英文（美国）本地化，可使用：

- Name: `Twilight Wardens`
- Subtitle: `Aurora Tower Defense`
- Promotional Text: `Three waves, three towers, one floating castle in the sky. A tactile, offline 3D tower defense.`
- Keywords: `tower,defense,3d,strategy,offline,td,arcade,aurora,minimal,premium`
- What's New: `First release: a 3D tower defense in an aurora cloud sea, with three tower types, three enemy waves, offline play and haptic feedback.`

> 首次提交建议先完成简体中文；英文界面需要额外的本地化文件与英文截图后再添加。
