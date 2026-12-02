# AntForestPort v3.3.28-ci 逆向项目长期笔记

- 骨架：只用 `AntForestTrollFools-main`，禁用 `AntForestTrollFools-main-3.3.1`。
- 目标：以 v3.3.28-ci dylib 为语义源，产出能编译能跑的源码；交付目录 `main/antforestport-reverse/`。
- 用户决策：接受 GR（Sesame-GR）的 GPLv3；XR 按 XQuickEnergy 处理；**取消优先级，全部攻**（18 类 / 689 ObjC 方法 + 1543 C 函数全量还原，不再只优先 AntForestManager）。
- 编译硬约束：iOS dylib 需要 macOS + Xcode + iPhoneOS SDK（`xcrun` / `lipo`）；本机 Windows 无法直接产出 iOS dylib。无 Mac 时优先 GitHub Actions macOS runner，其次云 Mac / macOS CI；Linux + Theos 需合法 SDK，GNUstep 只能做语法验证。
- 工具链位置：`antforestport-reverse/tools/jdk-25.0.5.1+2/`、`tools/ghidra_12.2_PUBLIC/`；反编译产物在 `capture/decompiled-arm64/`。
- 许可证：骨架 MIT；因融合 GR，ManagerRestored 及后续还原产物按 GPLv3。
