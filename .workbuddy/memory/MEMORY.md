# alipayHelp 3.5.0（原 AntForestPort v3.3.28-ci 逆向项目）长期笔记

- **项目身份**：名称 `alipayHelp`，发布版本 `3.5.0`，GitHub 仓库
  `githeer/AlipayHelp-v3.5.0`（用户已在浏览器侧重命名，本地 origin 已同步）；
  产物 `alipayHelp-3.5.0.dylib` / `-iOS14.dylib`，CI artifact `alipayHelp-3.5.0`。
  `v3.3.28-ci` 仅指**被逆向的来源二进制**，证据文档/取证注释保持不变；
  本地顶层目录仍为 `antforestport-reverse/`（13+ 脚本硬编码绝对路径、.gitignore、CI 路径依赖）。
- 骨架：只用 `AntForestTrollFools-main`，禁用 `AntForestTrollFools-main-3.3.1`。
- 目标：以 v3.3.28-ci dylib 为语义源，产出能编译能跑的源码；交付目录 `main/antforestport-reverse/`。
- 用户决策：接受 GR（Sesame-GR）的 GPLv3；XR 按 XQuickEnergy 处理；**取消优先级，全部攻**（18 类 / 689 ObjC 方法 + 1543 C 函数全量还原，不再只优先 AntForestManager）。
- 编译硬约束：iOS dylib 需要 macOS + Xcode + iPhoneOS SDK（`xcrun` / `lipo`）；本机 Windows 无法直接产出 iOS dylib。无 Mac 时优先 GitHub Actions macOS runner，其次云 Mac / macOS CI；Linux + Theos 需合法 SDK，GNUstep 只能做语法验证。
- 工具链位置：`antforestport-reverse/tools/jdk-25.0.5.1+2/`、`tools/ghidra_12.2_PUBLIC/`；反编译产物在 `capture/decompiled-arm64/`。
- 许可证：骨架 MIT；因融合 GR，ManagerRestored 及后续还原产物按 GPLv3。
- 云端 CI 排错：macOS 构建失败且无登录态时，在 workflow 失败步写 `$GITHUB_STEP_SUMMARY` 并发
  `::error::` 注解，再读 `check-runs/<job_id>/annotations`；API 走备用代理
  `127.0.0.1:64812`（7897 出口常触发 GitHub API 403 限流，git push 仍走 7897）。
- 生成器约定：`$k<N>` 常量占位渲染后已是完整 `@"..."` 字面量，禁止再包引号；
  `tools/apply_remaining.py` 的 `--force` 用于模板改动后重放，写出后有字面量回归门禁。
  生成 getter 返回 `id`，Auto Layout anchor/点语法必须先赋给强类型局部变量。
- 产品身份也是可重放的：`rebuild/Makefile` 的 `PRODUCT` / `VERSION` 是单一事实来源，
  `tools/apply_remaining.py` 末尾 `apply_product_brand()` 幂等改写两个 merged 源的日志标签，
  `tools/remaining_bodies.py` 管面板标题/版本。证据路径与数据目录刻意不改。
