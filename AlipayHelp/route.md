# Route / 目标定性与路线

- 目标类型: file（Mach-O 通用动态库，iOS dylib）
- 判定依据: `AntForestPort-v3.3.28-ci.dylib` 为 fat32 通用二进制，含 arm64/arm64e 两个 MH_DYLIB slice → 见 E-001
- reverse-skill PRIMARY 模块: `macos-reverse`（R31, confidence high，来自 master-route.ps1）
- 所需工具: 纯 Python 3.13 静态解析器（本机无 otool/class-dump/r2/IDA/Ghidra）
- 取证模式: ☑ deep（用户明确要求逆向 dylib 出源码，等价于授权读取二进制内部）

## 工具就绪表（来自 doctor.py）
| 工具 | 状态 | 影响阶段 |
|---|---|---|
| reverse-skill | READY | S1/S0 |
| REA | PARTIAL（无全局 CLI，mcp.json 已登记但工具未出现在会话） | S2 — 未使用，纯 Python 静态取证兜底 |
| craft-anything | READY（CLI 可用） | S2/S4/S5 — 本次未调用（非网站/游戏类目标） |
| PentAGI | PARTIAL（docker daemon 不可用） | S6 — 跳过，见 security.md |

## 路线决策
1. 静态优先：解析 Mach-O 装载信息、符号表、ObjC metadata、字符串常量。
2. 对照历史源码（v3.2.x / v3.3.1）做符号级 diff，区分「重构改名」与「真实新增」。
3. 源码级结论按证据强度分级：符号/字符串为「确定」，行为逻辑为「推断」，无法从静态证据恢复的为「不确定」。
4. 不做动态运行（iOS 目标无法在当前 Windows 环境运行）。
