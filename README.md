# AntForestPort v3.3.28-ci 逆向还原

以 `AntForestTrollFools-main` 为唯一骨架，对 `AntForestPort-v3.3.28-ci.dylib` 做地址级反编译与源码还原。目标是最终产出能编译、能跑的 iOS dylib 工程。

## 目录

- `AntForestPort-v3.3.28-ci.dylib`：逆向目标二进制
- `antforestport-reverse/capture/`：Mach-O 取证、符号表、Ghidra 反编译产物
- `antforestport-reverse/rebuild/`：Xcode / Makefile 工程（骨架 + 恢复源码）
- `antforestport-reverse/tools/`：Python 取证、翻译、校验脚本（Ghidra / JDK 因体积不入库）
- `antforestport-reverse/references/`：GR / XR 上游评估与源码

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
