# 恢复的 Objective-C 头文件（class-dump 等价物）

来源: `capture/macho-v3.3.28-ci.json` 中 arm64 slice 的 N_SECT 符号。
采集: `tools/macho_forensics.py` + `tools/gen_headers.py`。

## 证据边界
- 方法名（selector）逐字来自符号表，置信度 high。
- 参数/返回类型未从静态证据解析，统一用 `id` 占位并标注 TODO。
- 这些头文件用于结构参考，不是可直接编译的原始接口声明。

- [`AFStepSimulator.h`](AFStepSimulator.h) — 25 个方法
- [`AntForestExtModules.h`](AntForestExtModules.h) — 28 个方法
- [`AntForestGoddessPanel.h`](AntForestGoddessPanel.h) — 27 个方法
- [`AntForestGoddessSettingsPanel.h`](AntForestGoddessSettingsPanel.h) — 12 个方法
- [`AntForestHomePanel.h`](AntForestHomePanel.h) — 23 个方法
- [`AntForestIntervalPanel.h`](AntForestIntervalPanel.h) — 1 个方法
- [`AntForestLogPanel.h`](AntForestLogPanel.h) — 29 个方法
- [`AntForestManager.h`](AntForestManager.h) — 331 个方法
- [`AntForestSchedulePanel.h`](AntForestSchedulePanel.h) — 20 个方法
- [`AntForestSettingsPanel.h`](AntForestSettingsPanel.h) — 21 个方法
- [`AntForestStepSimulatorPanel.h`](AntForestStepSimulatorPanel.h) — 16 个方法
- [`AntForestTaskListPanel.h`](AntForestTaskListPanel.h) — 15 个方法
- [`AntForestWaterPanel.h`](AntForestWaterPanel.h) — 25 个方法
- [`AntForestWaterSchedulePanel.h`](AntForestWaterSchedulePanel.h) — 16 个方法
- [`CSToastManager.h`](CSToastManager.h) — 22 个方法
- [`CSToastStyle.h`](CSToastStyle.h) — 46 个方法
- [`Tool.h`](Tool.h) — 5 个方法
- [`UIView_Toast_.h`](UIView_Toast_.h) — 22 个方法