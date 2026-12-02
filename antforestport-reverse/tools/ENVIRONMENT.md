# 本机工具环境（为 v3.3.28-ci 反编译安装）

安装日期：2026-12-02。全部工具**解压在 case 的 `tools/` 下**，未写入系统 PATH、未改注册表、未动全局 JAVA_HOME。可整目录删除卸载。

## 已安装

| 工具 | 版本 | 路径 | 用途 |
|---|---|---|---|
| JDK | Temurin 25.0.5.1 LTS | `tools/jdk-25.0.5.1+2/` | Ghidra 12.2 的硬性依赖（需 JDK 25，原 JDK 21 不够）|
| Ghidra | 12.2 (PUBLIC) | `tools/ghidra_12.2_PUBLIC/` | ARM64 Mach-O 反编译，导出 ObjC 方法体 C 伪代码 |
| Python | 3.13.14（系统自带） | — | 静态取证脚本 |

## 系统已有（未改动）
- JDK 21.0.13 (`C:\Program Files\Eclipse Adoptium\jdk-21.0.13.9-hotspot`) — 保持原样，Ghidra 通过 `support/launch.properties` 的 `JAVA_HOME_OVERRIDE` 单独指向 JDK 25。
- Git 2.55、GNU tar 1.35、curl、PowerShell 5.1。

## 下载源记录（重要：GitHub 直连/7897 代理对大文件极慢）
- **JDK 25**：清华镜像 `mirrors.tuna.tsinghua.edu.cn/Adoptium/25/jdk/x64/windows/OpenJDK25U-jdk_x64_windows_hotspot_25.0.5.1_2.zip` — 14 秒 / 134.7 MB。SHA256 校验通过 `849d380a...`。
- **Ghidra 12.2**：`gh-proxy.com/https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip` — 151 秒 / 569.7 MB。SHA256 校验通过 `2c2cd776...`。
- 代理状态：7897 与 58815 均监听可用；GitHub 直连超时，故大文件走镜像。

## 复现命令

### 1. 提取单架构 slice
```bash
python tools/extract_slice.py
# 产出 capture/slice-arm64.dylib 与 capture/slice-arm64e.dylib
```

### 2. headless 批量反编译
```bash
GH="E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse/tools/ghidra_12.2_PUBLIC"
JAVA_HOME="E:/Downloads/AntForestTrollFools-main/main/antforestport-reverse/tools/jdk-25.0.5.1+2"
"$GH/support/analyzeHeadless.bat" \
  "<case>/capture/ghidra-project" afp33 \
  -import "<case>/capture/slice-arm64.dylib" \
  -postScript "<case>/tools/ghidra_scripts/ExportObjCDecomp.java" \
  "<case>/capture/decompiled-arm64" \
  -deleteProject
```
注意：project 父目录 `capture/ghidra-project` 必须预先存在，否则 Ghidra 报 "Directory not found"。

### 3. 自定义脚本
`tools/ghidra_scripts/ExportObjCDecomp.java` 遍历所有函数，用 Ghidra DecompInterface 导出 C 伪代码：
- ObjC 方法（`- [Class sel]` / `+ [Class sel]`）按类分目录存 `objc-methods/<Class>/`。
- C 函数存 `c-functions/`。
- 索引写入 `index.json`（含 program/processor/objc_classes/functions/stats）。

## 仍未解决（用户已知悉）
- iOS dylib 编译必须在 macOS + Xcode，本机 Windows 无法完成；本次目标是反编译产物，不编译。
- 反编译产出的是 C 伪代码 + 函数边界，不是能直接编译的 ObjC 源码；仍需人工翻译方法体、补类型/ivar。
