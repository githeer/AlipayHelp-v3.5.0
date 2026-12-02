# v3.3.28-ci 源码还原产物说明

## 骨架来源（用户指定）
- 唯一骨架：`AntForestTrollFools-main/`（v3.2.x，7 个类，PortEntry.m 213 KB）。
- **未使用** `AntForestTrollFools-main-3.3.1/`（用户明确要求）。
- 上游语义参考：`references/Sesame-GR/`（GPLv3，用户已确认接受）；详见 `references/GR-XR-ASSESSMENT.md`。
- **许可证变更**：因融合 GPLv3 上游，`ManagerRestored/` 产物按 GPLv3 提供（骨架原文件仍为 MIT）。

## 目录结构
```
rebuild/
├── PortEntry.m               ← main 骨架原始文件（未改动）
├── Makefile                  ← main 骨架构建脚本（未改动）
├── antforest/                ← main 骨架工程文件（未改动）
├── antforest.xcodeproj/      ← main 骨架 Xcode 工程（未改动）
├── docs/ tests/              ← main 骨架文档与测试（未改动）
├── LICENSE / README.md       ← MIT 许可与原项目说明（未改动）
├── recovered/                ← 符号级恢复（第一轮）
│   ├── README.md             ← 恢复头文件索引
│   ├── *.h                   ← 20 个 class-dump 等价头文件
│   ├── AFPRecoveredConstants.h ← 设置键/RPC端点/默认值常量
│   ├── ExtModulesSkeleton.h  ← 扩展模块骨架头文件
│   └── AntForestExtModules.m ← 扩展模块注册中心占位实现
└── ManagerRestored/          ← AntForestManager 全量方法体还原（本轮，GPLv3）
    ├── AntForestManager.h    ← 329 方法声明 + 81 ivar（与 .m 严格一致）
    ├── AntForestManager.m    ← 329 方法实现（分层，见下）
    └── recovery-report.json  ← 证据台账：每方法地址/等级/伪代码/block_invoke 路径
```

## AntForestManager 还原分层（重要）
`ManagerRestored/AntForestManager.m` 的 329 个方法按证据强度分四层，**不是全部都能跑**：

| 层级 | 数量 | 含义 | 能否运行 |
|---|---|---|---|
| M-人工逐句 | 4 | 对照伪代码逐句翻译成 ObjC，含 block_invoke 逻辑 | ✅ 有真实实现 |
| L1-精确 | 144 | ivar getter/setter、简单常量/分支，机械翻译 | ✅ 有真实实现 |
| L2-结构 | 107 | 控制流来自 Ghidra，方法体内为伪代码注释 + TODO | ⚠️ 方法存在但行为为空 |
| L3-引用 | 74 | >100 行复杂方法，仅签名 + 伪代码路径引用 | ⚠️ 方法存在但行为为空 |

即：**148 个方法有真实实现，181 个方法是可编译占位（TODO）**。整体满足"能编译"，但不满足"能跑"——L2/L3 需继续人工翻译。

### 关键资产
- **81 个 ivar**：来自 `_OBJC_IVAR_$_AntForestManager.*` 符号，偏移与类型由反编译推断。
- **75 个偏移→属性映射**：由 getter 的单一偏移读取反推，L1 翻译的基础。
- **62 个 block_invoke**：64 个 Manager 相关块体伪代码，关联到 25 个方法（含 5 秒 GCD 定时器、跨日 `LogUpdated` 通知等真实逻辑）。
- 每个方法都标注 `0x` 地址与 `capture/decompiled-arm64/...` 证据路径。

## 如何继续迭代（在 macOS + Xcode + iOS SDK 环境）
1. 从 `recovered/*.h` 选取需要的类签名，对照 `analysis.md` 的 Finding 编号确认证据强度。
2. 将可信的方法签名移植到 `PortEntry.m` 或新建 `.m` 文件；**保留骨架原有的 7 个类**。
3. 用 `recovered/AFPRecoveredConstants.h` 的键名替换硬编码字符串，保证与 v3.3.28-ci 一致。
4. 扩展模块行为从 `AntForestExtModules.m` 的占位实现起步，按 `spec.md` S-006 补齐。
5. 编译：`make`（输出 arm64 + arm64e 通用 dylib）；测试：`make test`。
6. 注入：TrollFools 注入支付宝；先移除旧版插件避免重复 Hook。

## 证据边界（必须阅读）
- **能确证**：18 个类、689 个方法签名、1411 个方法名、1658 个 C 函数名、1440 个字符串常量、RPC 端点、未加密 fat 通用二进制结构。
- **不能确证**：方法体实现、参数/返回类型、property/ivar 布局、UI 精确样式与文案、动态 Hook 点、各模块内部脚本与运行时行为。
- 恢复头文件中的 `(id)` 与 `// TODO` 标记表示无静态证据，不是原版声明。
- 占位实现刻意不实现任何自动化动作，避免伪造原版行为。

## 全量攻：骨架合并（2026-12-02）
- 按用户「没有优先，全部攻」决策，生成 `antforest/AntForestManagerV3328Merged.m`：骨架 153 个真实方法 + 179 个 v3.3.28-ci 新增/缺失方法，共 332 个方法，0 重复。
- `Makefile` 已切换到合并文件；`AntForestManager.h` 补入 13 个恢复 ivar（GR 模块开关与庄园 manure 状态）。
- 云端 CI 已验证：骨架版（run 46812927704）与合并版（run 46813323506）均成功产出 `arm64 + arm64e` dylib；合并版 2518 符号，fat32 通用二进制。
- 剩余工作：把 181 个 TODO 方法逐句翻译，并接入其余 17 个类 / 1543 个 C 函数。
