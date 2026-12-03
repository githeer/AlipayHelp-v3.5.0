# alipayHelp 3.5.0 · 全量还原产物（GPLv3）

> 取证来源是 `AntForestPort-v3.3.28-ci.dylib`；标题中的 `3.5.0` 是**本交付项目的发布版本**。
> 目录名 `RecoveredV3328/` 与生成文件头注释里的 `v3.3.28-ci` 仍指该来源二进制，刻意保留。
> 产品身份（面板标题 / 版本 / 日志标签）由 `tools/apply_remaining.py` 在重放链最后一步统一写入。

按用户「没有优先，全部攻」决策，把 arm64 符号表里的**全部** ObjC 方法与 C 函数
落地成可编译源码。骨架仍然是 `AntForestTrollFools-main`（main），未使用 3.3.1。

## 目录

| 路径 | 内容 |
|---|---|
| `classes/*.h` / `*.m` | 5 个骨架中不存在的新类：`AntForestExtModules`、`AntForestGoddessPanel`、`AntForestGoddessSettingsPanel`、`AntForestHomePanel`、`AntForestTaskListPanel`。ivar 名来自 `_OBJC_IVAR_$_` 符号（高置信度） |
| `c-functions/rec_XX.m` | 1669 个 C 符号的可编译桩，函数名 `afp33_c_<addr>` 唯一化，避免与骨架 block helper / objc 桩冲突；原始 Ghidra 伪代码逐行保留为注释 |
| `manifest-objc.json` | 每个类的方法覆盖、分层、骨架冲突台账 |
| `c-functions/manifest.json` | 1669 个 C 符号的地址、原名、证据路径台账 |
| `../PortEntryV3328Merged.m` | 骨架 `PortEntry.m` 的合并副本，注入 v3.3.28 新增 selector（放在 rebuild 根以保留相对 `#import`） |

## 覆盖率

- ObjC：`capture/decompile-targets.json` 中 **699** 个 `-[Class sel]` / `+[Class sel]` 目标，**全部有可编译实现**。
  - `AntForestManager`：332 个方法由 `antforest/AntForestManagerV3328Merged.m` 单独承载（骨架 153 + 还原 179）。
  - 5 个新类：完整 `@interface` + `@implementation`，共 **105** 个方法（含 46 个由伪代码提升的真实 getter/setter）。
  - 12 个骨架已有类：**2** 个新增 selector 注入 `PortEntryV3328Merged.m`；其余 258 个目标由骨架原实现或
    `@property` 自动合成的 getter/setter 承载，**刻意不重复生成**（手工实现 property accessor 会抑制
    clang auto-synthesis，导致原骨架代码里的 `_enabled` / `_maxWidthPercentage` 等 ivar 未声明）。
  - 综合：新生成 **107** 个方法，其余 592 个由骨架/property 提供，699 全覆盖。
- C：**1669** 个符号全部生成定义，其中 **1155** 个附带 Ghidra 伪代码，其余 514 个为
  `_OBJC_$_CLASS_METHODS_*` / `_OBJC_$_INSTANCE_METHODS_*` 等元数据符号及反编译失败的桩，
  已明确标注「无伪代码」。

> 一个有价值的结论：v3.3.28「融合 GR / XR」的增量并不在 UI 面板类——12 个骨架已有类
> 几乎 selector 级无变化；增量集中在 `AntForestManager`（332 方法）与 5 个新增类
> （扩展模块注册中心、Goddess / Home / TaskList 面板）。这与 GR 的 `model/task/` 模块
> 开关一一对应的证据吻合。

## 证据分层（诚实边界）

| 层级 | 含义 | 数量 |
|---|---|---|
| M 人工逐句 | 第 1–2 批按伪代码逐句翻译，有真实行为 | 23（详见下节） |
| L1-exact | 伪代码可直接提升为真实 ivar getter/setter | 46（新类） |
| L1-structural | 短伪代码、结构占位 | 54 |
| L2-structural | 中等控制流、结构占位 | 41 |
| L3-structural | 长方法、结构占位 | 12 |
| 骨架真实实现 | 原 main 源码中已实现的方法 | 453 selector + 109 个 property 派生 accessor |

**这些结构占位能编译，但不等于行为还原。** 每个方法体都保留：

```
// AFP33 <层级> | addr <地址> | <Class> -[selector]
// evidence: capture/decompiled-arm64/...
// ---- Ghidra pseudocode (verbatim) ----
...
// TODO: 行为未还原（结构占位，可编译）
```

`return nil;` / `return 0;` 是类型占位返回值，不是原版逻辑。真正要「能跑」，
仍需按 evidence 路径逐句人工翻译并与 Sesame-GR 语义对照。

**剩余工作已结构化为可执行队列**：`TRANSLATION-QUEUE.md` / `translation-queue.json`
列出全部 **82** 个真实待翻译方法，按伪代码行数升序（26 个 ≤20 行、41 个 21–80、
10 个 81–200、5 个 >200），每条带地址、evidence 路径与目标文件。

队列已按实际构建文件重建（`tools/build_translation_queue.py`）：旧队列基于过时的
`ManagerRestored/recovery-report.json`，把 153 个已被骨架真实实现覆盖的 L2/L3 项、
以及 61 个不在 dylib 符号表里的假占位（Ghidra C 函数名 `foo_` 被误当 ObjC selector）
也算成「待翻译」。假占位由 `tools/prune_spurious_stubs.py` 从合并文件中清除。

## 第 1–3 批逐句翻译（2026-12-02）

人工翻译集中保存在 `tools/translate_short_methods.py`，用 `--batch 1` / `--batch 2` / `--all`
可重放；生成器重跑不会覆盖这些成果。

| 批次 | 内容 | 云端 CI |
|---|---|---|
| 1 | Manager 15 个 `property(copy)` setter → `_ivar = [a0 copy];`（ivar 偏移 +0x50…+0x188，头文件已显式声明，不触发 auto-synthesis 抑制） | run 46820247153 ✅ |
| 2 | ExtModules `init` / `shared` / `allModuleIds` / `blindTrigger` / `setBlindTrigger:`、GoddessSettingsPanel `goddessClose`、TaskListPanel `close`；补 `BOOL _blindTrigger` (+0x8)；删除误生成的 `- (id)sharedLock` 实例占位（原 dylib 只有 `+[AntForestManager sharedLock]`，骨架已实现） | run 46820445019 ✅ |
| 3 | 清理 61 个假占位；队列 143 → 82；全套结构校验 + `verify.py` 12/12 | run 46820998086 |

`allModuleIds` 的模块顺序数组元素无法从 `__objc_arrayobj` 常量段完整取证，按二进制里
8 个 `enableModuleXxx` 开关给出等价集合并在注释中注明；语义（`dispatch_once` 单例
常量数组）与 `AFXExtOrder()` 原文一致。这是本批唯一「语义真实、数据保守」的方法。

## 为什么这样设计

1. **不重复定义类**：骨架已有的 12 个类不新建 `@implementation`，新增 selector 只注入
   `PortEntry.m` 的副本；`@property` 派生的 accessor 一律跳过，避免 duplicate symbol
   与 auto-synthesis 被抑制。
2. **不污染运行时符号**：C 桩统一加 `afp33_c_` 前缀，与骨架的
   `__copy_helper_block_*`、objc_msgSend 桩完全隔离。
3. **iOS14 兼容包同链路**：Makefile 的 iOS15 / iOS14 两组 clang 命令都吃同一份
   `SOURCES`，全量还原同时进入两个 dylib。

## 复现

```sh
python tools/analyze_all_targets.py      # 符号冲突分析 -> capture/full-recovery-plan.json
python tools/translate_all.py            # ObjC 全量 -> RecoveredV3328/classes + merged 文件
python tools/translate_c_functions.py    # C 全量    -> RecoveredV3328/c-functions
python tools/gen_support_header.py       # 静态常量   -> classes/AFP33Support.h
python tools/translate_short_methods.py --all   # 第 1–4 批逐句翻译（幂等）
python tools/apply_remaining.py                # 第 5 批 61 个条目（幂等）
python tools/apply_remaining.py --force         # 模板改动后强制重放全部方法体
cd rebuild && make                       # macOS + Xcode
```

## 第 5 批：58 个结构占位全部清空（2026-12-02）

用户「58 个全部攻，不分批了」。此前队列里的 L2/L3 方法体只是「逐行伪代码注释 + TODO」，
本轮把它们全部换成有证据支撑的 ObjC 实现，`translation-queue.json` 归零。

| 类别 | 数量 | 主要依据 |
|---|---:|---|
| ExtModules | 11 | `AFXExtOrder` / `AFXExtMeta` / 9 段 JS body（0x139550 等常量数组 + `__cfstring` 片段） |
| HomePanel | 5 | 4 个开关 key、4 个按钮标题/图标、日志 cell 与布局常量 |
| TaskListPanel | 7 | 5 级覆盖清单（0x1388f0…）、5 档 badge 文案与颜色 |
| GoddessSettingsPanel | 4 | 4 个 `@{t, items}` 分区（0x139640…）与 ACTION 行 |
| GoddessPanel | 8 | 日志分类关键字、Tab 标题/图标、Toast、表格与自动布局 |
| Manager | 23 | 逐方法机器码常量引用 + RPC 模板 + 节流/回执/日志导出逻辑 |

取证与重放工具：`tools/dump_cfstrings.py`、`tools/scan_const_refs.py`、
`tools/dump_const_arrays.py`、`tools/dump_js_bodies.py`、`tools/slim_decomp.py`、
`tools/gen_support_header.py`、`tools/remaining_bodies.py`、
`tools/remaining_manager_bodies.py`、`tools/apply_remaining.py`。
证据产物：`capture/constants-arm64.json`、`capture/method-constants.json`、
`capture/const-arrays.json`、`capture/ext-js-bodies.json`、`capture/decompiled-arm64/slim/`。

8 个 `AntForestManager` 方法在二进制里只有 `+` 类方法：5 个删掉误产的实例占位
（骨架已实现 `+` 版本），3 个（`noteRpcSent`、`afpDescribeProbe:`、`afpPickWuaFromProbe:`）
重建为真正的 `+` 实现并补私有声明。`apply_remaining.py` 同时把 BOOL / void / NSInteger /
NSTimeInterval 签名同步回 `.h`，并补齐所需 `#import`。

### 云端编译排错
第 5 批推送后 macOS CI 分两轮暴露编译错误，均由生成器写法而非还原语义引起：
`$k<N>` 常量占位被重复包引号（`@"@"text""`）、`id` getter 上的 Auto Layout 点语法、
以及 cast 接收者后跟裸属性名。现已在 `remaining_bodies.py` 的 `add()` 加引号守卫、
在 `apply_remaining.py` 加写出后的字面量门禁，并把两处布局改用强类型局部变量。
CI 失败时 workflow 会把 `build.log` 写进 job summary 并发出 `::error::` 注解，
便于在未登录态下从 `check-runs/<job_id>/annotations` 读取编译器原文。
最终门禁：run `46839193232` / commit `667969c` **success**，artifact 1,987,859 字节。

### 诚实边界
- 这些实现是**对 Ghidra 伪代码的逐句语义还原**，不是原作者源码；伪代码里被 ARC 优化掉的
  retain/release、寄存器复用导致的可变参数丢失，按最合理的调用链补齐并在注释中标注。
- UI 精确样式、RPC 的服务端语义、动态 Hook 时机仍需动态取证。
- 融合 GR 的部分按 GPLv3；骨架 MIT。
