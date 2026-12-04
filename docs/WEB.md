# Web 目标

Funme 的 Web 版本不是"预览用"的附赠品：它是目前唯一不依赖应用商店审核的发布渠道，
可以挂在任意静态托管上、加到主屏离线玩。这份文档记录 Web 端的构建方式、与原生端的
差异，以及仍然存在的欠账。

## 构建与本地预览

```sh
tool/build_web.sh             # 根路径部署
tool/build_web.sh /funme/     # 子路径部署（base href）
cd build/web && python3 -m http.server 8099
```

产物是纯静态站点：`index.html` + `main.dart.js` + `canvaskit/` + `assets/` + `icons/`，
没有任何后端依赖，记录只存在浏览器本地。

## 已经处理好的平台差异

| 能力 | 原生端 | Web 端的坑 | 处理方式 |
| --- | --- | --- | --- |
| 字体 | 系统字体（PingFang / HarmonyOS Sans） | CanvasKit 没有系统字体，缺字会逐片去 `fonts.gstatic.com` 下载 | 打包 1,807 字的 Noto Sans CJK 子集（`assets/fonts`，299 KB/字重），别名成 `Roboto`，并在启动前预注册。所有 `CustomPainter` 里的 `TextStyle` 必须显式写 `fontFamily: FunFonts.family`，否则引擎会把缺字回落到网络字体（曾因象棋图标里的「帥」触发，首页就发起一次 gstatic 请求） |
| 渲染后端 | Skia | CanvasKit 默认从 `www.gstatic.com` 拉取 | `web/flutter_bootstrap.js` 把 `canvasKitBaseUrl` 指到构建产物里的 `canvaskit/` |
| 音频启动 | 直接播放 | 浏览器禁止无交互播放，启动时报 `NotAllowedError` | 启动只准备音源，首次 `pointerdown` 在事件内 `resume()`；失败不重新下载 `bgm.wav` |
| 困难档 AI | `compute()` 跑在 isolate | Web 上 `compute()` 不换线程，1.5 s 的搜索会冻结画面 | 规则/AI 代码额外编译成 `ai_worker.dart.js`（Web Worker），实测象棋困难档搜索 3.2 s 期间主线程最大帧间隔 17 ms；worker 缺失时自动退回 `compute` |
| 音效延迟 | 本地文件 | 每个音效首次播放要发一次网络请求 | 首次点击后预热常用音效到 HTTP 缓存（Service Worker 也会预缓存全部资源） |
| 记录导出/导入 | 原生文件选择器 | 无文件系统 | 条件导入 `record_file_transfer_web.dart`：Blob 下载 + `<input type=file>` |
| 震动 | `HapticFeedback` | 不支持 | 静默降级 |
| 音量键 | 鸿蒙原生通道 | 无原生侧，抛 `MissingPluginException` | 已 catch，不影响启动 |
| 屏幕方向 | 运行时锁定 | 浏览器不允许锁定 | 手机竖屏为主，平板/桌面用已有横屏布局 |

## 仍然存在的欠账

1. **首屏体积**：`main.dart.js` 3.5 MB（gzip 1.07 MB）+ `canvaskit/chromium/canvaskit.wasm`
   5.7 MB。4G 首次进入约 4–8 s，之后由 Service Worker 离线缓存。可按游戏做 `deferred`
   拆分，或换 skwasm（需要先替换依赖 `dart:html` 的 `audioplayers_web`）。
2. **Worker 体积**：`ai_worker.dart.js` 约 135 KB，`tool/build_web.sh` 会先生成它；
   直接 `flutter build web` 不会，此时 AI 退回主线程（功能正常，困难档会掉帧）。
3. **新增绘制文本时容易漏掉字体**：`CustomPainter` 里的 `TextStyle` 不会继承主题，
   新增或修改这类文本时必须带上 `fontFamily: FunFonts.family`，否则会在运行时触发
   gstatic 字体回落。字体覆盖测试只覆盖 ARB/源码字符，不覆盖“样式漏配”。
4. **iOS Safari 真机**：手势解锁逻辑按 Safari 的 user-activation 规则编写，但尚未在
   真机验证；微信内置浏览器同理。

## 部署要点

- 三个部分（JS、`canvaskit/`、`assets/`）必须同源同路径，`base href` 用
  `tool/build_web.sh /sub/` 指定。
- 静态服务器需要正确的 MIME：`.wasm` → `application/wasm`，`.otf` → `font/otf`。
- 发新版本时 Service Worker 会更新缓存；`flutter_bootstrap.js` 里的版本号由构建生成，
  不要手改。
- 面向国内网络部署时，域名需要备案；字体与 CanvasKit 已经本地化，不再依赖被墙的 CDN。

## 校验清单

```sh
flutter analyze --no-pub
flutter test --no-pub                      # 含字体覆盖测试
tool/build_web.sh
# 浏览器里确认：
#  - 网络面板完全没有 fonts.gstatic.com / www.gstatic.com 的请求
#  - 首页、对局页中文无豆腐块
#  - 首次点击后 BGM 开始播放，console 无 NotAllowedError
```
