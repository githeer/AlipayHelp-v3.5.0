# 能量雨「点进去一直 loading」修复说明

> 对应问题：在森林首页点「能量雨」入口后，页面内容始终出不来，只有 loading 转圈。
> 适用范围：`rebuild/` 源码（`alipayHelp-3.5.0` 产物）与 v4.0.12 融合层；本文只讲这一处修复。

## 1. 现场事实（来自三次确认）

1. 卡点在**点入口之后、页面渲染之前**，不是「立即开启」之后，也不是点插件设置里的「能量雨」开关。
2. 卡住时**支付宝本身还能返回、能打开插件面板** → 不是主线程死锁，是页面在**等某条 RPC/回包**。
3. 把「自动收取能量」「好友浇水」「后台循环」「领奖励 & 森林寻宝」「其他模块」全关掉，**仍然卡** → 功能级自动化不是元凶。
4. `AntForestPort-v4.0.12-ci.dylib` 与自建 `alipayHelp-3.5.0` **两个包都卡** → 问题在两者共有的代码里。

## 2. 先证伪的怀疑项（都做过证据核对）

| 怀疑 | 结论 | 依据 |
| --- | --- | --- |
| 点插件「能量雨」开关触发导航/请求 | 不是 | `-[AntForestLogPanel toggleAutoRain:]` @ 0x21364 只写 `enableAutoRain` + NSUserDefaults，无导航无网络 |
| 注入 JS 的 `bufferSubData` wrapper 吞掉上传导致不渲染 | 不是 | 脚本末尾 `catch(_){} return f.call(this,target,offset,data,...v)` 一定转发原实现 |
| 悬浮按钮挡住触摸 | 不是 | `_addLogButton` 只加 48×48 按钮，无全屏遮罩、不改 `userInteractionEnabled` |
| 计步 hook 干扰 | 不是 | `installAvailableHooks` 只 swizzle `APStepInfo/CMPedometerData/HKStatistics` 的步数 |
| `updateBridgeReadyStatus` 顺序回归 | 不是 | 二进制与源码都是**先调 original** 再判断能量雨 |
| 能量雨页面回包被 `transformResponseData` 的“森林启发式”改写 | 部分相关 | 识别成功时会整包透传；识别失败则落入森林分支（见 §3 第 2 项） |

## 3. 真正能动回包的三处，按嫌疑排序

### 3.1 `af_silent_` 回包被改写（主因）

`portTransformResponseData` 里原来有：

```objc
NSString *respId = dict[@"responseId"] ?: dict[@"callbackId"];
if (respId.length && [respId containsString:@"af_silent_"]) {
    NSDictionary *safeResp = @{ @"resultStatus": @1000, @"resultCode": @"SUCCESS",
                                @"success": @YES,
                                @"resData": @{ @"success": @YES, @"resultCode": @"SUCCESS" },
                                @"responseId": respId };
    return originalTransformResponseData(self, _cmd, safeResp);
}
```

`af_silent_` **不是插件独占前缀**：二进制里存在 `af_silent_collect_`(0x1321b8)、`af_silent_friend_`(0x132858)、
`af_silent_rank_`(0x131a78)、`af_silent_ocean`(0x131398) 等常量，Manager 也用
`[respId containsString:@"af_silent_collect_"]` 判断收取回包——说明 **H5 页面自己也会用这个前缀发起静默调用**。

于是：页面初始化阶段的某条静默 RPC（回调 id 里带 `af_silent_`）一旦命中，插件就把真实回包替换成
“空成功包”，页面拿不到数据 → **永久 loading**（正好符合“页面级等待、UI 不阻塞”）。

修复后只改写插件自己发的那种 id：

```objc
if (respId.length && [respId hasPrefix:@"rpc_af_silent_"]
    && (!ctrlUrl || isForestHomeURL(ctrlUrl))) { ... }
```

### 3.2 能量雨页识别不全 → 落入森林启发式

`isEnergyRain` 原来只认 `energyrain/energy_rain/68687791/68687130/rain.html/energyrainhome` 等 URL，
以及 controller 的 `title/appId/name` 里出现 `能量雨`。新版页面若换 URL（例如 GamesAPI 小游戏
`2021005113684028`、`sljyd` 路径），就识别不到，页面会被当成森林页绑上 `jsBridge/rewardTaskBridge`。

修复做了两件事：

1. 识别 token 增加 `2021005113684028`、`sljyd`；
2. 增加**运行期标记**：`_doFlushMessageQueue:url:` 里抽到 operationType 命中
   `energyrain/energy_rain/sljyd` 时，在该 bridge 上打 `RainPageBridgeKey`；
   `portTransformResponseData` 看到标记且该页不是森林首页 → 整包透传。

### 3.3 插件逻辑抛异常时跳过 original 透传

`portTransformResponseData` 的所有分支都依赖最后一行 `return originalTransformResponseData(...)`；
若插件自身逻辑抛异常（数组越界、nil 转字典等），就会跳过这一行 → 回包丢失 → 页面等不到。

修复：把插件主体包进 `@try { ... } @catch (NSException *e) { NSLog(...); }`，保证异常也能走到末尾透传。

## 4. 变更清单（都在 `rebuild/` 内）

| 文件 | 位置 | 内容 |
| --- | --- | --- |
| `PortEntryV3328Merged.m`（Makefile 实际编译） | `isEnergyRain` | controller/URL token 增加 `2021005113684028`、`sljyd` |
| 同上 | 顶部 helper | `RainPageBridgeKey`、`isEnergyRainOperation`、`isRainPageBridge` |
| 同上 | `portDoFlushMessageQueue` | 命中能量雨 operationType 时打标记（首次记录 `能量雨 · 检测到页面 RPC：%@`） |
| 同上 | `portTransformResponseData` 入口 | 标记桥 + 非森林首页 → 直接透传 original |
| 同上 | `portTransformResponseData` 中段 | `af_silent_` 改写收窄为 `rpc_af_silent_` 前缀 + 森林首页条件 |
| 同上 | `portTransformResponseData` 主体 | `@try/@catch` 保证末尾 original 必被调用 |
| `PortEntry.m` | 同上五处 | 同源镜像（不参与编译，保留以免下次还原覆盖） |

## 5. 防覆盖（保证下一次合并/重生成不会丢掉修复）

- `tools/portentry_overlay.py`：6 组锚点检查 + `--apply` 自动补回；`--check` 失败即红色。
- `tools/apply_remaining.py`：生成链最后一跳强制 `enforce_rain_guard()`，失败抛
  `RuntimeError("能量雨修复锚点缺失且无法自动恢复…")` 中止，不会写出“看起来成功”的产物。
- `tools/selftest_overlay.py`：内存里模拟“修复被冲掉”，验证能补回、且补不回时必须报错。
- `tools/negtest_rain_guard.py`：把源码真的改回旧写法，跑真实生成链，确认退出码 1（已实测通过）。
- `rebuild/tests/check_energy_rain_guard.sh`：6 条 grep 锚点 + 禁止 `containsString:@"af_silent_"` 回归。
- `tools/manager_v4_guard.py`：Manager 侧的 v4 接线（含海洋黑名单文案）同样有 7 条锚点。

## 6. 设备上怎么验证

1. 安装新产物后进入森林首页 → 点「能量雨」。
2. 若修复生效：页面能正常出内容；日志里（Console.app 过滤 `alipayHelp`）应看到
   `能量雨 · 检测到页面 RPC：<operationType>`（**每个页面桥只打一次**）。
3. 若仍卡：先看是否有 `[AntForestPort] transformResponseData exception:`（说明是插件逻辑异常）；
   再确认页面 URL/标题是否仍未被识别（把 Console 里的 `moduleIdForURL`/`effectiveUrlForBridge` 日志发出来即可）。

## 7. 风险与未验证项

- 本机没有 clang / iOS SDK，**修复未经编译**；编译验证需推仓库触发 macOS CI。
- `af_silent_` 收窄后，插件自己那批 `rpc_af_silent_*` 回包仍按原逻辑改写（行为不变）；
  但若某个页面回包恰好在森林首页上下文里使用 `rpc_af_silent_` 前缀，仍会被改写——概率极低，已在 §3.1 条件里加森林首页限定。
- 能量雨页 URL 若再次变化，识别会失效；此时靠 `RainPageBridgeKey` 的运行期标记兜底，仍不命中就需要新增 token。

## v2 采集器（2026-12-03，真机反馈「不卡 loading 了，但进入后没有自动点击」）

现场：页面已能正常渲染（说明 `isEnergyRain` 识别 + 回包透传已生效），但没有任何雨滴被点到。
结论：问题在**采集器**（`installEnergyRainCollector` 注入的 JS）不再产生点击，不在 loading 修复。

可能原因（按优先级，均已用 v2 覆盖）：
1. 页面 canvas 不是 `document.querySelector('canvas')` 的第一个（多 canvas / 同源 iframe）；
2. 游戏改用 `bufferData`（或每帧重传整块顶点）而不是 `bufferSubData`，旧 hook 收不到帧；
3. 顶点坐标是裁剪空间（-1..1）或归一化（0..1），旧代码把数值直接当像素，`cx>10 && cx<383 && cy>80 && cy<780` 永远不成立；
4. 游戏把 canvas 换掉/重建，旧 hook 绑在旧 canvas 上（`this.canvas===c` 不成立）；
5. 纯 JS 合成 `TouchEvent` 不生效（部分引擎只认真实触摸 / `isTrusted`）；
6. 引擎根本不更新顶点缓冲（纯 uniform/纹理驱动），hook 无命中。

v2 脚本改动（`capture/energyrain-script-src.js`，同时注入两份 PortEntry）：
- **多 canvas 探测**：`document` + 同源 `iframe`，优先「能取到 WebGL 上下文」的 canvas，其次面积最大者；并在 hook 里跟随实际绘制用的 canvas（`c=this.canvas`）。
- **同时 hook** `WebGLRenderingContext` / `WebGL2RenderingContext` 的 `bufferSubData` **与** `bufferData`。
- **坐标自动换算**：按每帧顶点幅值猜 `clip`（|v|≤1.6）/`norm`（≤2.6）/`px`，再用 `getBoundingClientRect()` 把画布坐标换成页面 CSS 坐标（含 `canvas.width` 与 `clientWidth` 缩放）。
- **去重**：同 40px 网格 + 420ms 内不重复点同一处。
- **兜底网格**：3.5s 内没点到任何雨滴时，按 3×3 网格（画布 28%~72% 宽、45%~75% 高）每 260ms 轮换点一次——雨滴下落必然穿过这些点。
- **统计**：`window.__antForestRainStats = {frames,samples,rects,taps,grid,mode,canvas,css,scale}`；点击队列 `window.__antForestRainTapQueue`。

native 侧改动（`PortEntryV3328Merged.m` / `PortEntry.m`）：
- 注入成功即 `recordStage:@"能量雨 · 采集器已注入：<canvas>"`（日志面板可见）；`canvas unavailable` 仍每秒重试。
- 新增 `afRainStartPolling:` 每 **0.3s** `evaluateJavaScript` 一次：取出队列里最多 8 个页面坐标，按 `webView.bounds / window.innerWidth` 换算后调用 `simulateNativeTapOnView:`（合成 `UITouch` + `touchesBegan/touchesEnded`，比 JS 触摸事件更接近真实手指）；同时读取 stats，`taps` 变化时打 `[AntForestRain] stats taps=… grid=… frames=… rects=… scale=… canvas=…`。
- 轮询上限 300 tick（≈90s），webView 去重（同一 webView 只挂一个定时器）。

怎么判断卡在哪一步（日志面板搜「能量雨」）：
- 有 `能量雨 · 采集器已注入：…` → 注入成功，问题在“检测不到雨滴”，看 stats 的 `taps` 是否为 0、`grid` 是否在增长；
- 反复 `canvas unavailable` → 页面还没建 canvas 或 canvas 在跨域 iframe 里；
- 完全没有「能量雨」行 → `isEnergyRain(url,self)` 没命中该页，或「自动能量雨」开关没开。

仍未覆盖：若引擎完全不更新顶点缓冲（第 6 类），顶点 hook 永远无命中，只能依赖网格兜底；网格兜底会点到画布内的非雨滴区域，属于「保证有点击」的取舍，不影响能量雨次数（点空不消耗）。
### v2.1 两次真机反馈后的调整（2026-12-03）

用户反馈：「修复了，就是点的太快了，能量还没完全出现了，稍微延迟两秒」。改动：

- **入口延迟 2s**：`delayMs=2000`，`startAt=Date.now()+2000`；`process()`（顶点命中点）与网格兜底都在 `now<startAt` 时 return，注入后前 2 秒不产生任何点击。
- **每滴确认两帧再点**：首次看到某个 40px 单元格只记账（`lastCell[cell]={y,t}`）不点击；下一帧确认 `|Δy|>0.5`（确实在下落）才点，避免点在「刚冒出、还没成形」的雨滴上。
- 想微调延迟：改 `capture/energyrain-script-v2.js` 里的 `delayMs`，再跑 `tools/extract_rain_js.py` 反查注入串是否一致。

## 真机验证记录

- 2026-12-03：3.5.1 起能量雨页面可正常渲染并自动点击；用户反馈“点的太快”，3.5.3 又按日志修掉 `dispatchResponse:` 的 12 连全树递归后，用户确认“没有卡顿”。
