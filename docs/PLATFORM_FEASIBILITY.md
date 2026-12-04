# Web 与微信小程序可行性评估

评估对象：Funme v1.0（15 款游戏，Flutter 单体代码库）
评估日期：2026-12-03
评估方式：代码结构统计 + `flutter analyze` / `flutter test` + 实际构建 Web 包并在 iPhone 视口下跑通主流程 + 浏览器运行时取证

> **实现进展**：本文是可行性评估。Web 端的落地情况、构建方式与遗留问题见
> [WEB.md](WEB.md)；音频解锁、CJK 字体本地化、CanvasKit 本地化、AI Web Worker 均已完成。

---

## 0. 结论

| 目标 | 可行性 | 一句话结论 |
| --- | --- | --- |
| **Web 版（Flutter Web / PWA）** | **★★★★★ 高** | 不是"能不能做"，而是"收尾"。实测已能完整游玩，补 4 个坑即可发布，约 **5–8 人日** |
| **微信小程序（小游戏）** | **★★☆☆☆ 技术可行、合规受限** | 技术上等于**重写渲染层**；商业上个人主体开不了小游戏类目，需企业主体 + 版号 + 实名防沉迷。建议只做 5 款 MVP |

一句话决策：**Web 现在就能上，微信要当"新产品"立项。**

---

## 1. 评估依据

| 指标 | 数值 | 对移植的含义 |
| --- | --- | --- |
| 游戏数量 | 15 款（`lib/games/catalog.dart`） | 15 个独立对局页 |
| Dart 代码总量 | 46,191 行（`lib/`） | 中等体量，重写成本主要在 UI |
| 纯规则层 | **4,878 行 / 15 文件**，零 Flutter import | 可机械移植到 TS/JS，是最值钱的资产 |
| 渲染与交互层 | **12,766 行 / 19 文件**，38 个 `CustomPainter`，102 处 `AnimationController`/`Ticker` | 换平台必须重写 |
| 通用 UI 与主题 | 8,650 行（core）+ 3,066 行（features） | 换平台必须重写 |
| 音频资源 | 50 个 WAV，3.7 MB，22050 Hz 16 bit 单声道 | 小程序主包放不下，必须转码 |
| 插件面 | 仅 `audioplayers` + `shared_preferences` | 依赖极干净，利于移植 |
| 质量基线 | 305 个测试全过，`flutter analyze` 0 issue | 规则层有回归网，重写可对照 |
| Web 构建 | `flutter build web` 30.7 s 成功 | Web 目标本身是健康的 |

最重的四款（决定小程序工期上限）：

| 游戏 | 总行数 | 其中规则 | 备注 |
| --- | ---: | ---: | --- |
| 弹珠机 danzhu | 5,557 | 374 | 自定义 2.5D 物理 + 弹道投影，最难移植 |
| 飞行棋 ludo | 2,135 | 568 | 逐格跳跃/飞越动画多 |
| 围棋 weiqi | 1,371 | 577 | 规则重、AI 重 |
| 象棋 xiangqi | 1,318 | 677 | AI 在 isolate 里跑 |

---

## 2. Web 版

### 2.1 已经具备的条件（不是从零开始）

- `web/` 目录齐全，`manifest.json` 已是"趣玩岛"PWA 配置（standalone、竖屏、图标）。
- 文件导入导出已有 Web 分支：`record_file_transfer.dart` 用条件导入切到 `record_file_transfer_web.dart`（`dart:js_interop` 实现 Blob 下载 / `<input type=file>` 上传）。
- 插件 Web 实现已注册：`audioplayers_web`、`shared_preferences_web`（见 `.flutter-plugins-dependencies`）。
- 响应式布局有测试兜底：`test/layout/screen_sizes_test.dart` 覆盖 7 种屏幕尺寸；平板横屏有侧栏方案。
- 渲染没有用 `BackdropFilter` / `ImageFilter` / shader，全是 `CustomPainter` + `TextPainter` + `PathMetric`，CanvasKit 兼容性没有坑。

实测（`flutter build web` + 本地静态服务 + iPhone 14 视口 390×844）：

| 首页 | 对局 |
| --- | --- |
| ![Web 首页](images/web/home.jpg) | ![Web 飞行棋](images/web/ludo.jpg) |

主流程 **首页 → 开局设置 → 飞行棋对局** 全部可用，中文渲染正常，动画正常，触控正常。

### 2.2 实测暴露的问题（按优先级）

**P0-1 BGM 被浏览器自动播放策略拦截**

控制台实测：

```
SoundService: music failed: NotAllowedError: play() failed because the user
didn't interact with the document first.
```

且失败后 `_musicPrepared` 被重置，每次重试都会重新拉一次 **756 KB 的 bgm.wav**（实测首屏就拉了 3 次）。修法：首个 `pointerdown` 里再 `resume`、失败后不重复 `setSource`、BGM 转 mp3。

**P0-2 中文字体与 CanvasKit 都走 gstatic，国内等于白屏**

实测网络请求：

```
https://www.gstatic.com/flutter-canvaskit/<rev>/chromium/canvaskit.wasm
https://fonts.gstatic.com/s/roboto/...
https://fonts.gstatic.com/s/notosanssc/v37/...woff2   ×约 20 个分片
```

虽然 `build/web/canvaskit/` 里有本地副本，但默认仍从 gstatic 取；CJK 没有打包字体，CanvasKit 只能去 `fonts.gstatic.com` 逐片下载 Noto Sans SC。**国内网络下 = CanvasKit 加载失败白屏 / 中文豆腐块。** 修法：`--dart-define=FLUTTER_WEB_CANVASKIT_URL=/canvaskit/` 用本地副本；把 Noto Sans SC 子集（或按语言分别打包）放进 `assets/fonts`，并在 `flutter_bootstrap.js` 里把字体回退源指向自建 CDN。

**P1-3 首屏体积偏大**

`main.dart.js` 3.5 MB（gzip 1.07 MB）+ `canvaskit/chromium/canvaskit.wasm` 5.7 MB + `assets` 5.1 MB。4G 首屏约 4–8 s。修法：按游戏 `deferred` 分包、音频按需加载并转 mp3（3.7 MB → 约 0.35 MB）、brotli + CDN、Service Worker 预缓存。

**P1-4 `compute()` 在 Web 退化为主线程**

全仓 10 处 `compute`（象棋、围棋、五子棋、军棋、跳棋、黑白棋、四子棋、数独、斗兽棋、飞行棋）。Web 上 `compute` 不另起线程，**困难档 AI 思考时会卡动画**。修法：把 AI 放进 Web Worker（`dart:js_interop` + 独立 entrypoint），或困难档改时间切片/降搜索深度。

**P2-5 平台能力降级（可接受）**

- 震动：`HapticFeedback` 在 Web 无效，静默降级。
- 音量键：`funme/volume_keys` 是鸿蒙原生通道，Web 上抛 `MissingPluginException`，已被 `catchError` 兜住，不崩。
- 屏幕方向锁定：`SystemChrome.setPreferredOrientations` 在 Web 无效；已有平板横屏布局，可接受。
- `--wasm` 构建不可用：`audioplayers_web` 仍依赖 `dart:html` / `package:js`，构建器已警告。要上 skwasm 得先换音频实现。

### 2.3 工作量（单人、熟悉代码库）

| 项 | 人日 |
| --- | ---: |
| 音频解锁 + 单次加载 + mp3 转码 + 音效预载 | 1.5 |
| CJK 字体子集打包 + 本地 CanvasKit + 启动配置 | 1 |
| 分包/deferred + 资源压缩 + CDN/PWA 缓存 | 1 |
| AI 移入 Worker（或降档方案） | 2–3 |
| iOS Safari / Android Chrome / 微信内置浏览器回归 | 1–1.5 |
| **合计** | **5–8 人日** |

### 2.4 发布与合规

- **海外/自用**：任意静态托管（GitHub Pages / Cloudflare Pages / Vercel）+ PWA，可离线，**无需版号**。这是最快路径。
- **国内**：自定义域名需 ICP 备案；微信内置浏览器（XWeb/WKWebView）需实测；严格合规解读下，H5 游戏对外商业化运营同样属于网络游戏出版范畴，需版号——**家庭自用、内测、海外发布不受此限**。
- 记录/设置存 `localStorage`，无后端、无账号，隐私面最小，这点对儿童产品是加分项。

---

## 3. 微信小程序

### 3.1 先厘清"小程序"还是"小游戏"

- 微信运营规范：**小程序不得提供游戏内容**，游戏必须以**小游戏**类目提交。所以本项目的目标类目是"小游戏"，不是"小程序"。
- 小游戏运行环境：只有 Canvas / WebGL，**没有 DOM、没有 `web-view`、没有 `dart:io`、没有 isolate**；JS 主线程，`wx.createWorker` 只能跑 JS。
- 因此 **"Flutter Web 塞进 web-view"这条路直接死掉**：小游戏没有 `web-view`；退一步走小程序类目用 `web-view` 套网页，属于"网页套壳"，审核必拒。

### 3.2 四条技术路线

| 路线 | 代码复用 | 到 MVP 工期 | 主要风险 | 结论 |
| --- | --- | ---: | --- | --- |
| A. Flutter Web + `web-view` 套壳 | 100% | 1 天 | 小游戏无 `web-view`；小程序套壳游戏违反规范 | **不可行** |
| B. MPFlutter（Dart → 小程序） | 逻辑层高 | 2–4 周（含踩坑） | 社区项目、更新慢、只覆盖 Flutter 子集；38 个 `CustomPainter`、102 处动画、无 isolate | **先做 2 天 spike，再决定** |
| C. 原生 Canvas 2D + TS/JS | 规则层可移植（4,878 行） | 6–8 周 | 全部 UI/动画重写 | **推荐（若自研）** |
| D. Cocos Creator / LayaAir | 规则层可移植 | 8–12 周 | 美术与交互体系全部重做 | **推荐（正式小游戏）** |

> B 的关键不确定性是"自定义绘制"和"动画保真度"，不是逻辑。建议用**井字棋**做 1–2 天 spike：若连井字棋的糖果按钮质感都还原不了，就不要赌全量。

### 3.3 能力映射与改造点

| 能力 | 当前实现 | 小游戏做法 | 风险 |
| --- | --- | --- | --- |
| 渲染 | 38 个 `CustomPainter` + `AnimatedPositioned` | Canvas 2D / WebGL 重画 | **高**，弹珠机 5,557 行最难 |
| 音效 | `audioplayers` 5 路池 + BGM 循环 | `wx.createInnerAudioContext` 池 / WebAudio | 中，短音效延迟 100 ms+，同时播放数有限 |
| 音频资源 | 50 个 WAV，3.7 MB | 转 mp3/ogg（≈0.35 MB）或分包 | 中，主包 4 MB 放不下 |
| 存储 | `SharedPreferences` | `wx.setStorageSync`（单 key 上限/总 10 MB） | 低，`AppStore` 抽象层可直接换实现 |
| AI | `compute()` 10 处 | 无 isolate，`wx.createWorker` 只跑 JS | **高**，需重写为 JS 或降档 |
| 震动 | `HapticFeedback` | `wx.vibrateShort` | 低 |
| 音量键 | 鸿蒙原生 `MethodChannel` | 无对应能力，删掉 | 低 |
| 屏幕方向 | 运行时锁定竖屏/平板可旋转 | 小游戏启动参数定横竖屏 | 低 |
| 记录导入导出 | 原生文件选择器 / Web Blob | `wx.shareFileMessage` / 剪贴板 | 低 |
| 排行榜 | 本地 Top 10 | 开放数据域（子域 + 关系链授权） | 中，儿童场景不建议 |
| 包体 | — | 主包 ≤ 4 MB，总包约 20–30 MB | 中，需分包与资源压缩 |
| 启动 | — | 小游戏首屏要求高 | 中，3.5 MB JS 那套不能照搬 |

### 3.4 合规：这才是真正的门槛

| 事项 | 要求 | 对本项目的影响 |
| --- | --- | --- |
| 主体资质 | 小游戏类目**不支持个人主体**，需企业/组织 | 个人开发者直接卡死 |
| 游戏版号 | 游戏类目需《网络游戏出版物号》（或备案），通过出版单位申请，周期通常 3–12 个月 | 上线前必须拿到，成本与周期不可控 |
| 实名 + 防沉迷 | 所有网络游戏必须接入实名认证；未成年人仅周五六日及法定节假日 20:00–21:00 可玩 | 与"离线、零收集"的定位冲突，隐私说明要重写 |
| 儿童个人信息 | 面向 14 岁以下需符合《儿童个人信息网络保护规定》 | 家长中心/隐私文案要补 |
| 变现 | 广告需流量主资质，内购需虚拟支付（均需版号） | 与"零广告零内购"原则冲突，商业模型要重新设计 |

> 以上为公开规范层面的判断，**具体类目材料请以微信开放平台最新类目页为准**。可行的一条捷径：先发**体验版**（限人数）给亲友内测，体验版不涉及版号，可用于验证玩法与留存。

### 3.5 工作量（单人、熟悉代码库）

| 阶段 | 内容 | 工期 |
| --- | --- | ---: |
| Spike | MPFlutter vs Cocos 对照（井字棋） | 2–3 天 |
| MVP | 5 款轻游戏（井字棋 / 四子棋 / 2048 / 数独 / 贪吃蛇）：规则移植 + UI 重写 + 音频/存储适配 | 4–6 周 |
| 全量 | 15 款对齐（含弹珠机、飞行棋、棋类 AI） | 3–4 个月（1 人）/ 1.5–2 个月（2–3 人） |
| 合规 | 软著 1–2 个月，版号 3–12 个月 | 可与开发并行，但**不可压缩** |

### 3.6 建议

1. **不要叫"移植"，叫"重做"**：能复用的只有 4,878 行纯规则 + 305 个测试用例（可作对照基线），其余 24,000+ 行 UI 与通用层要重写。
2. **只做 5 款 MVP**：井字棋、四子棋、2048、数独、贪吃蛇——规则简单、无 AI 重计算、无物理，能最快验证"小游戏环境下这套糖果风格是否成立"。
3. **优先 Cocos Creator**（若目标是正式小游戏）：分包、音频池、开放数据域、广告 SDK 都是现成的；自研 Canvas 只在"只做 5 款、且想保持 Flutter 观感"时更划算。
4. **合规先行**：主体、软著、版号是 3–12 个月的长周期项，决定做就同步启动，否则代码写完也上不了线。

---

## 4. 推荐路径

| 你的目标 | 建议 | 周期 |
| --- | --- | --- |
| 先让产品"能玩、能分享、能装" | Web/PWA 收尾上线（海外 + 家庭内测） | 1 周 |
| 验证微信生态的传播/获客价值 | 小游戏 5 款 MVP + 体验版内测，同步启动资质 | 6 周 + 合规 |
| 国内正式商业化 | 企业主体 + 版号 + 全量 15 款 | 6–12 个月 |
| 只想"低成本多一个入口" | 不做小游戏；做 Web + 分享卡片 | 1 周 |

分阶段计划：

1. **第 1 周**：Web 收尾（音频、字体、体积、AI Worker），部署海外站点，真机回归。
2. **第 2 周**：小程序 spike（井字棋双路线对照），产出"能否保真"的结论。
3. **第 3–8 周**：若 spike 通过 → 5 款 MVP + 体验版内测；同时注册主体、申请软著。
4. **第 9 周起**：按内测数据决定是否投入全量 + 版号。

---

## 5. 风险清单

| 风险 | 影响 | 缓解 |
| --- | --- | --- |
| 国内网络下 gstatic 不可达 | Web 白屏/豆腐块 | 本地 CanvasKit + 打包 CJK 字体子集 |
| 浏览器自动播放策略 | 首屏无 BGM、重复下载 | 首次手势解锁 + 单次加载 |
| Web 上 AI 卡主线程 | 困难档掉帧 | Worker / 降档 / 时间切片 |
| 小程序渲染保真度 | 糖果质感丢失，返工 | 先 spike 井字棋 |
| 版号周期 | 上线时间不可控 | 提前启动，先发体验版 |
| 实名防沉迷与"零收集"定位冲突 | 产品承诺需改写 | 隐私文案与家长中心同步调整 |
| 音频转码后音质/延迟 | 手感变差 | 短音效保留高码率，BGM 用 mp3 |

---

## 6. 需要你确认的问题

1. 小程序的目标是**品牌曝光**还是**变现**？（决定要不要碰广告/内购/版号）
2. 是否已有**企业主体、软著、版号**？没有的话，是否接受 3–12 个月的合规周期？
3. 是否接受在微信端引入**实名认证与未成年人时段限制**（与当前"完全离线、零收集"的定位冲突）？
4. Web 版优先面向**海外/分享链接**，还是**国内微信内打开**？（决定字体、CDN、备案的优先级）

---

## 附录：复现命令

```sh
# 静态检查与测试
flutter analyze --no-pub          # No issues found
flutter test --no-pub             # 305 tests passed

# Web 构建（30.7s，产物 build/web 41 MB）
flutter build web --no-pub

# 本地预览并取证
cd build/web && python3 -m http.server 8099
# 浏览器打开 http://127.0.0.1:8099/ ，控制台可见：
#   SoundService: music failed: NotAllowedError ...
#   VolumeKeys: not observing system volume: MissingPluginException ...
# performance.getEntriesByType('resource') 可见 gstatic 的 canvaskit 与 notosanssc 分片
```

**局限**：未在微信开发者工具/真机验证（需小游戏账号）；未在微信内置浏览器验证；小程序工期为代码结构推算，未经实际 spike。
