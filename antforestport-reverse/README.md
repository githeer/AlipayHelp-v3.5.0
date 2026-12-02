# antforestport-reverse — 逆向交付

- 目标: `AntForestPort-v3.3.28-ci.dylib`（3,011,384 字节，fat arm64 + arm64e，未加密）
- 骨架: `AntForestTrollFools-main`（用户指定，未使用 3.3.1）
- 交付: ① 静态分析报告 ② 源码骨架还原（可编译占位 + class-dump 等价头文件）③ **Ghidra 批量反编译的方法体 C 伪代码**
- 还原程度: 符号/字符串证据完整恢复；**方法体已用 Ghidra 反编译**（692 个 ObjC 方法 + 1543 个 C 函数伪代码）。仍是 C 伪代码而非可直接编译的 ObjC 源码，需人工翻译。
- **编译约束**: iOS dylib 只能在 macOS + Xcode 编译，本机 Windows 无法编译；用户已确认本阶段只做反编译产物。
- 安全检测: 未执行（无 Docker daemon，且目标非上线服务），见 security.md。

## 快速结论
1. v3.3.28-ci 相对 main 骨架做了大规模面向对象重构：main 的 7 个类全部保留，新增 11 个类，`AntForestManager` 单类承载 332 个方法。
2. 从符号表恢复出 18 个类、689 个方法签名、1411 个方法名、1658 个 C 函数名；从 `__cstring` 恢复 1440 个字符串常量（含 24 个设置开关键、12 个 RPC 端点、日志路径）。
3. 新增核心架构：`AntForestExtModules`（按 URL 识别模块 + 开关 + 冷却调度 + 状态汇总）和 `AFStepSimulator`（步数模拟 Hook）。
4. 未加密、无 code signature、只链接系统框架，符合 TrollFools 注入场景的 CI 中间产物特征。

## 如何运行 / 继续迭代
- 源码骨架在 `rebuild/`：骨架原有文件未改动，新增内容在 `rebuild/recovered/`。见 `rebuild/RECOVERY.md`。
- **方法体伪代码在 `capture/decompiled-arm64/`**：`objc-methods/<类>/<方法>.c` 和 `c-functions/`。见该目录 `README.md`。
- 工具环境（JDK 25 + Ghidra 12.2，含下载地址/校验/复现命令）见 `tools/ENVIRONMENT.md`。
- 继续还原流程：查 `capture/decompiled-arm64/objc-methods/` 对应方法体 → 对照 `analysis.md`/`evidence-ledger.md` 确认证据 → 人工翻译成 ObjC → 移植到 `rebuild/`。
- 编译（需在 Mac 上）：进入 `rebuild/` 执行 `make`（arm64+arm64e 通用 dylib）；`make test` 跑骨架测试。

## 证据边界（没有证据所以未还原）
- 方法体伪代码是 **C 语言**（Ghidra 产出），不是原始 ObjC 源码；参数/返回类型为 Ghidra 推测（`int param_1`、`ID IVar2`）。
- 480 个反编译失败目标是编译器桩/跳板，不影响业务方法覆盖（ObjC 699 中 696 成功）。
- property/ivar 精确类型、UI 文案/样式、动态 Hook 点：仍需人工/动态取证。
- 禁止事項：未运行目标、未联网请求目标、未 patch 二进制、未复制任何资产（图标/文案/图片）。

## 文件索引
- `scope.md` 授权与范围（S0）
- `route.md` 定性与路线（S1，PRIMARY=macos-reverse）
- `evidence-ledger.md` 证据台账（E-001~E-008）
- `analysis.md` 结论（F-001~F-010，确定/不确定两段）
- `spec.md` 实现规格（S-001~S-007）
- `diff.md` 证据—产物一致性校验（12/12 通过）
- `security.md` 安全检测（未执行）
- `capture/` 原始观测：`macho-v3.3.28-ci.json`, `source-diff.json`, `evidence-report.md`, `decompile-targets.json`
- `capture/decompiled-arm64/` **Ghidra 反编译方法体伪代码**（692 ObjC + 1543 C，含 README 索引）
- `capture/slice-arm64.dylib` / `slice-arm64e.dylib`：提取的单架构 slice
- `tools/` 取证脚本：`macho_forensics.py`, `compare_source.py`, `gen_evidence.py`, `gen_headers.py`, `verify.py`, `extract_slice.py`, `export_targets.py`, `summarize_decomp.py`
- `tools/ghidra_scripts/` Ghidra Java 脚本：`ExportObjCDecomp.java`, `ExportByAddress.java`
- `tools/ENVIRONMENT.md` 工具链安装记录（JDK 25 + Ghidra 12.2）
- `rebuild/` 源码骨架还原产物
- `rebuild/ManagerRestored/` **AntForestManager 全量还原**（329 方法：M 人工 4 + L1 精确 144 有真实实现；L2 107 + L3 74 为可编译 TODO 占位），GPLv3
- `references/GR-XR-ASSESSMENT.md` GR/XR 上游评估：GR 端点重合 87%，XQuickEnergy 零新增贡献
- `references/Sesame-GR/`、`references/XQuickEnergy-*/` 上游源码（取证用，GPLv3 / Apache-2.0）
- `tools/translate_manager.py` + `tools/manual_overrides.py` Manager 翻译生成器（可复跑）
- `tools/remaining_bodies.py` + `tools/remaining_manager_bodies.py` + `tools/apply_remaining.py`
  第 5 批 61 个证据支撑的逐句翻译（含 8 个作用域纠偏），幂等重放；
  `--force` 用于模板改动后重放，`add()` 带 `$k` 越界/引号守卫，写出后有字面量回归门禁
- `../.github/workflows/build.yml` macOS CI（`xcrun --sdk iphoneos`）；失败时把 `build.log`
  写进 job summary 并发出 `::error::` 注解，未登录态可从 check-run annotations 读编译错误
- `rebuild/RecoveredV3328/classes/AFP33Support.h` 由 `tools/gen_support_header.py` 从
  `__objc_arrayobj` / `__cfstring` 还原的共享静态数据（35 数组 + 9 模块 JS + UI 清单）
- `capture/method-constants.json` / `const-arrays.json` / `ext-js-bodies.json` 逐方法常量取证
- `rebuild/RecoveredV3328/TRANSLATION-QUEUE.md` 剩余行为翻译队列：**0 条**（58 个 TODO 已清空）
