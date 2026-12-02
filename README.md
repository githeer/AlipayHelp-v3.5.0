# AntForestPort v3.3.28-ci 逆向还原

以 `AntForestTrollFools-main` 为唯一骨架，对 `AntForestPort-v3.3.28-ci.dylib` 做地址级反编译与源码还原。目标是最终产出能编译、能跑的 iOS dylib 工程。

## 目录

- `AntForestPort-v3.3.28-ci.dylib`：逆向目标二进制
- `antforestport-reverse/capture/`：Mach-O 取证、符号表、Ghidra 反编译产物
- `antforestport-reverse/rebuild/`：Xcode / Makefile 工程（骨架 + 恢复源码）
- `antforestport-reverse/rebuild/RecoveredV3328/`：**全量还原产物** — 5 个新类、1669 个 C 符号桩、证据台账
- `antforestport-reverse/tools/`：Python 取证、翻译、校验脚本（Ghidra / JDK 因体积不入库）
- `antforestport-reverse/references/`：GR / XR 上游评估与源码

## 全量覆盖（「全部攻」）

`capture/decompile-targets.json` 中的 **2368** 个符号目标已全部落地为可编译源码：

| 类别 | 目标数 | 落地方式 |
|---|---:|---|
| ObjC 方法 | 699 | Manager 332 + 5 个新类 105 + 骨架已有类 258（原实现 / `@property`）+ 新增注入 2 |
| C 函数 / 桩 | 1669 | `RecoveredV3328/c-functions/rec_XX.m`，唯一前缀 `afp33_c_<addr>` |

详见 `antforestport-reverse/rebuild/RecoveredV3328/README.md`。注意：**符号全覆盖 ≠ 行为还原**，
结构占位方法保留逐行 Ghidra 伪代码与 evidence 路径，仍需人工逐句翻译才能「能跑」。

已完成第 1–3 批逐句翻译：**23 个方法转为真实行为**（15 个 property setter、ExtModules 单例/初始化/模块清单、
两个 Panel 的关闭动作），并清除 61 个不在符号表里的假占位。剩余 **82 个真实待翻译方法**，
按规模排在 `antforestport-reverse/rebuild/RecoveredV3328/TRANSLATION-QUEUE.md`；
人工翻译集中保存在 `tools/translate_short_methods.py`，可重放。

## 编译

推送到 `main` 分支后，GitHub Actions 会在 macOS runner 上执行 `make`，产出 `arm64 + arm64e` 通用 dylib 并上传 Artifact。

本地 macOS 环境也可直接执行：

```sh
cd antforestport-reverse/rebuild
make
```

## 证据与边界

反编译产物位于 `capture/decompiled-arm64/`，每个方法/函数均带地址与证据路径。恢复源码按证据强度分为 M（逐句）、L1（精确）、L2（结构）、L3（引用）四层，并在 `rebuild/RECOVERY.md` 与 `recovery-report.json` 中记录。

## 许可证

骨架沿用 MIT；因融合 Sesame-GR (GPLv3)，还原产物按 GPLv3 提供。
