# Ghidra 反编译产物 — AntForestPort-v3.3.28-ci (arm64)

## 采集信息
- 工具: Ghidra 12.2 headless + JDK 25（见 `tools/ENVIRONMENT.md`）
- 输入: `capture/slice-arm64.dylib`（从 fat dylib 提取的 arm64 slice）
- 脚本: `tools/ghidra_scripts/ExportByAddress.java`（按符号表精确地址反编译）
- 目标清单: `capture/decompile-targets.json`（从 Python 符号表导出 2368 个地址）

## 统计
- 目标总数: 2368
- 反编译成功: 1888
- ObjC 方法成功: 696 / 699
- 失败: 480（多为 objc_msgSend 桩/跳板/无函数体区域）
- 落盘伪代码: ObjC 692 个 + C 1543 个

## 按类方法数

| 类 | 方法数 | 目录 |
|---|---:|---|
| AntForestManager | 329 | `objc-methods/AntForestManager/` |
| CSToastStyle | 47 | `objc-methods/CSToastStyle/` |
| AntForestLogPanel | 30 | `objc-methods/AntForestLogPanel/` |
| AntForestExtModules | 29 | `objc-methods/AntForestExtModules/` |
| AntForestGoddessPanel | 28 | `objc-methods/AntForestGoddessPanel/` |
| AFStepSimulator | 26 | `objc-methods/AFStepSimulator/` |
| AntForestWaterPanel | 26 | `objc-methods/AntForestWaterPanel/` |
| AntForestHomePanel | 24 | `objc-methods/AntForestHomePanel/` |
| AntForestSettingsPanel | 22 | `objc-methods/AntForestSettingsPanel/` |
| UIView_Toast_ | 22 | `objc-methods/UIView_Toast_/` |
| AntForestSchedulePanel | 21 | `objc-methods/AntForestSchedulePanel/` |
| AntForestStepSimulatorPanel | 17 | `objc-methods/AntForestStepSimulatorPanel/` |
| AntForestWaterSchedulePanel | 17 | `objc-methods/AntForestWaterSchedulePanel/` |
| AntForestTaskListPanel | 16 | `objc-methods/AntForestTaskListPanel/` |
| AntForestGoddessSettingsPanel | 13 | `objc-methods/AntForestGoddessSettingsPanel/` |
| CSToastManager | 13 | `objc-methods/CSToastManager/` |
| Tool | 5 | `objc-methods/Tool/` |
| AntForestIntervalPanel | 1 | `objc-methods/AntForestIntervalPanel/` |
| UIView_Toast__clearToastQueue | 1 | `objc-methods/UIView_Toast__clearToastQueue/` |
| UIView_Toast__cs_activeToasts | 1 | `objc-methods/UIView_Toast__cs_activeToasts/` |
| UIView_Toast__cs_toastQueue | 1 | `objc-methods/UIView_Toast__cs_toastQueue/` |
| UIView_Toast__hideAllToasts | 1 | `objc-methods/UIView_Toast__hideAllToasts/` |
| UIView_Toast__hideToast | 1 | `objc-methods/UIView_Toast__hideToast/` |
| UIView_Toast__hideToastActivity | 1 | `objc-methods/UIView_Toast__hideToastActivity/` |

## 证据边界（重要）
- 这些是 **C 伪代码**，不是 Objective-C 源码。Ghidra 把 ObjC 调用还原为 `objc_stub::method(...)` 或 `Class::method(...)` 形式。
- 方法名/归属有符号表证据（E-003）；伪代码逻辑来自 Ghidra 反编译，属「中等置信度」——需人工核对汇编。
- 参数/返回类型、ivar 布局仍是 Ghidra 推测（`int param_1`、`ID IVar2` 等），不是原始声明。
- 480 个失败目标未产出伪代码，主要是编译器生成桩函数，不影响业务方法覆盖（ObjC 699 中 696 成功）。
- 不含任何 UI 文案/图标/图片/字体资产；不复制原版代码文本。

## 如何使用
例如查看 `AntForestManager` 的 `addLog:` 方法体：
```bash
cat objc-methods/AntForestManager/addLog_.c
```
对照 `analysis.md` 的 Finding 与 `evidence-ledger.md` 的 E 编号确认证据强度后，
再人工翻译成 ObjC 并移植到 `rebuild/`（骨架为 AntForestTrollFools-main）。