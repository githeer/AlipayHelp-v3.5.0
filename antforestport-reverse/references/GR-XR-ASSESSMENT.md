# GR / XR 上游可用性评估

> 背景：作者称 v3.3.28-ci 是「融合 GR 和 XR」的产物。本文记录对 GR 源码的实取验证，以及对 XR 的追查结果。
> 日期：2026-12-02

## 1. GR = Dragon813/Sesame-GR（已确认，已取源码）

| 项 | 值 |
|---|---|
| 仓库 | https://github.com/Dragon813/Sesame-GR |
| 本地路径 | `antforestport-reverse/references/Sesame-GR/` |
| 技术栈 | Android / Java / Gradle / Xposed(LSPosed) |
| 规模 | 8.0 MB，279 个 `.java` |
| 许可证 | **GPLv3**（禁止商用、禁止闭源再发布） |
| 上游 | TKaxv-7S/Sesame-TK、constanline/XQuickEnergy、pansong291/XQuickEnergy（均 Apache-2.0） |
| 最新提交 | 2.0.2（2026-12-01） |

### 1.1 与 dylib 的证据重合（实取比对，非推测）

- dylib 中提取到 **81 个 RPC 端点/操作名**，GR 源码中有 **641 个**。
- **交集 68 个（84%）**，覆盖：森林收能量/浇水/保护罩、海洋清扫与任务、蚂蚁庄园与芭芭农场、芝麻任务、神奇物种(Dodo)、保护地(Neverland)、运动、金豆、贷款推广、阅读。
- dylib 独有 13 个（多为 iOS 侧 H5 操作方法，如 `takeLook`、`waterReminder`、`exchangeVitality`，以及 `GreenFinanceTickService.submitTick`、`GrowthTaskRpcManager.pushDailyTask`）。

### 1.2 模块开关一一对应

dylib 的 8 个 `enableModule*` 键与 GR 的 `model/task/` 子包对应：

| dylib 键 | GR 源码模块 |
|---|---|
| `enableModuleReading` | `antBookRead/AntBookRead.java`、`antForest/ReadForestTask.java` |
| `enableModuleSesame` | `antMember/AntMember.java` |
| `enableModuleAntstall` | `antStall/AntStall.java` |
| `enableModuleDodo` | `antDodo/AntDodo.java` |
| `enableModuleNeverland` | `protectEcology/ProtectEcology.java` |
| `enableModuleSports` | `antSports/AntSports.java` |
| `enableModuleGoldenbean` | `antOrchard/GoldenBean.java` |
| `enableModuleLoanpromo` | `consumeGold/ConsumeGold.java`、`greenFinance/GreenFinance.java` |

### 1.3 对还原的实际价值

**GR 是业务逻辑的语义真值，不是可直接编译的代码。** 技术栈不同（Java/Xposed vs ObjC/Runtime Hook），但：

1. RPC 请求构造（`RpcBridge`/`NewRpcBridge`/`mtop/MtopCaller`）里有完整的 operationType、request data、headers、sceneCode —— 可直接翻译成 ObjC 的 bridge 消息。
2. 任务流程（`ModelTask` 子类）里的分支条件、冷却、黑白名单、领奖顺序 —— 可用来给 Ghidra 的 C 伪代码补语义。
3. `antFarm`/`antOcean`/`protectEcology` 等模块的字段名与回包结构 —— 与 dylib 的字符串常量互相印证。

**用法**：不要整段搬代码。以 dylib 的反编译文件为准确定"这里做了什么"，用 GR 同名模块的 Java 源码确定"为什么这么做、参数和返回结构是什么"，再翻译成 ObjC。

### 1.4 许可证风险（必须注意）

GR 是 **GPLv3**，明确禁止闭源再发布。骨架 `AntForestTrollFools-main` 是 **MIT**。若还原产物实质融合了 GR 的实现，**整体需按 GPLv3 开源**，不能继续以 MIT 发布。这一点需要在动工前确认。

## 2. XR = 未定位（公开渠道查无确切项目）

追查过程：

- GitHub 仓库搜索 `Sesame XR` / `XR 蚂蚁森林` / `XQuickEnergy` / `AntForestPort` / `AntForestTrollFools`；
- 作者仓库 `walt-chenp/AntForestTrollFools` 的全部 release notes；
- Web 搜索中文关键词。

结论：**没有找到名为「XR」的蚂蚁森林开源项目**。release notes 最高只到 v3.2.8，无 GR/XR/融合字样；README 中出现的 "XR" 仅指 iPhone XR 机型。

可能的解释（按证据强度排序）：

1. **XQuickEnergy 系**（`constanline/XQuickEnergy`、`pansong291/XQuickEnergy`，Apache-2.0）—— GR README 明确致谢的上游，作者口中的「XR」可能是它的简称/误记。
2. **Sesame-TK**（`TKaxv-7S/Sesame-TK`）—— GR 的模块化架构来源。
3. 某个私有/小范围分发的分支，公开渠道不可得。

### 2.1 XQuickEnergy 实取验证（用户指示「按 XQuickEnergy 处理」后执行）

已克隆 `constanline/XQuickEnergy`（2.1 MB / 72 Java）与 `pansong291/XQuickEnergy`（544 KB / 36 Java）到 `references/`，做三方端点比对：

| 来源 | 源码端点数 | 与 dylib 交集 | 覆盖率 |
|---|---|---|---|
| Sesame-GR | 641 | 68 | **87%** |
| XQuickEnergy-constanline | 300 | 47 | 60% |
| XQuickEnergy-pansong291 | 59 | 13 | 16% |
| 三源并集 | 668 | **68** | **87%** |

**结论：XQuickEnergy 对 dylib 端点覆盖零贡献**——GR 的 641 个端点已经完全包含 XQE 中与之相关的部分，三源并集等于 GR 单源。dylib 中 10 个三源都没有的端点是 iOS 侧操作（`takeLook`、`waterReminder`、`exchangeVitality`、`queryFriendList` 等）或 iOS 特有调用。

所以「XR」即便真是 XQuickEnergy，对还原也没有新增信息；**以 GR + 反编译产物为准即可**。若作者原话指向别的私有项目，再单独处理。

## 3. 现有可用资产清单

- `references/Sesame-GR/`：GR 完整源码（已取，可直接 grep）
- `capture/decompiled-arm64/objc-methods/`：692 个 ObjC 方法 C 伪代码
- `capture/decompiled-arm64/c-functions/`：1543 个 C 函数伪代码
- `capture/macho-v3.3.28-ci.json`：符号/字符串/元数据
- `rebuild/`：以 main 为骨架的还原产物（未使用 3.3.1）

## 4. 建议的下一步

1. ~~确认 GR 的 GPLv3 是否可接受~~ → **用户已确认接受 GPLv3**。
2. ~~XR 来源~~ → **用户指示按 XQuickEnergy 处理；实取验证显示零新增贡献，以 GR 为准**。
3. 当前优先任务：**AntForestManager 全量 329 个方法还原**，按「伪代码定行为 + GR 定语义」逐类翻译。
