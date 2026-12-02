# Diff / 行为差异表

本次交付是「分析报告 + 源码骨架还原」，不是可运行的完整复刻，因此行为级用例（相同输入输出对比）不适用；改为「证据—产物一致性」校验。

| 校验项 | 期望（来源 Finding） | 实际产物 | 证据 | 结论 |
|---|---|---|---|---|
| 二进制结构 | fat arm64+arm64e, MH_DYLIB, 未加密 (F-001) | 解析结果一致 | capture/macho-v3.3.28-ci.json | ✅ 一致 |
| 类清单 | 18 个业务类 (F-003) | 生成 18 个恢复头文件 | capture/evidence-report.md | ✅ 一致 |
| 方法签名 | 689 个 `-[Class selector]` (F-004) | 674 个非 `.cxx_destruct` 方法逐项匹配 | capture/source-diff.json | ✅ 一致 |
| 设置键 | enableAuto* / enableModule* 共 24 键 (F-006) | 常量头文件齐全 | capture/evidence-report.md | ✅ 一致 |
| RPC 端点 | 12 个端点字符串 (F-008) | 常量头文件收录 12 个 | capture/evidence-report.md | ✅ 一致 |
| 骨架来源 | 仅 main 骨架，不用 3.3.1 (用户指令) | rebuild/*.m 无 3.3.1 引用 | tools/verify.py | ✅ 一致 |
| 方法体实现 | ObjC 方法 699 个（F-004） | Ghidra 反编译 696 个成功，落盘 692 个 C 伪代码 | capture/decompiled-arm64/ | ✅ 已反编译（C 伪代码，需人工翻译） |
| ObjC 方法归类 | 18 个业务类（F-003） | 按地址反编译后 24 个类目录（含 Toast 分类子目录） | capture/decompiled-arm64/README.md | ✅ 一致 |
| 未产出方法 | 699 ObjC 中 3 个失败 | 480 个失败总数含 C 桩/跳板 | index-by-address.json | ⚠️ 3 个 ObjC 方法未产出（证据边界） |
| UI 精确样式 | 无静态证据 | 未还原 | — | ⚠️ 未还原（证据边界） |
| 动态 Hook 点 | 未做动态分析 | 未枚举 | — | ⚠️ 未还原（证据边界） |
| AntForestManager 方法覆盖 | dylib 中 332 个方法 (F-004) | 329 个方法声明与实现，规范化后覆盖 328/332 = 98% | rebuild/ManagerRestored/recovery-report.json | ✅ 签名级一致（缺 .cxx_destruct + 3 个签名变体） |
| Manager 方法体真实性 | 需逐句翻译才算"能跑" | M 人工 4 + L1 精确 144 = 148 个有真实实现；L2 结构 107 + L3 引用 74 = 181 个 TODO 占位 | 同上 | ⚠️ 能编译但不全都能跑（181 个待翻译） |
| GR 融合证据 | 作者称融合 GR | 68/78 RPC 端点重合（87%），8 个 enableModule 键一一对应 | references/GR-XR-ASSESSMENT.md | ✅ 证实 |
| XR 来源 | 作者称融合 XR，未指明项目 | 实取 XQuickEnergy 双版本，三源并集覆盖仍 68（GR 已含） | references/GR-XR-ASSESSMENT.md §2.1 | ⚠️ XR 无独立贡献，按 GR 处理 |
| 许可证 | 骨架 MIT + GR 上游 GPLv3 | 用户确认接受 GPLv3；ManagerRestored 已标注 GPLv3 | AntForestManager.m 头部 | ✅ 一致 |

## 校验记录
- 第 1 轮（2026-12-02）：`tools/verify.py` 12/12 通过（静态证据与骨架）。
- 第 2 轮（2026-12-02）：安装 JDK 25 + Ghidra 12.2（均 SHA256 校验通过）；首轮 `ExportObjCDecomp.java` 全遍历仅 363/2433 成功且 ObjC 归类失效 → 改为从符号表导出 2368 精确地址 + `ExportByAddress.java` 按地址反编译 → 1888/2368 成功（ObjC 696/699）。修复记录见 `tools/ENVIRONMENT.md`。
- 修复记录：初版 `macho_forensics.py` 存在 section 起点偏移 +8 与 fat slice base 未加的 bug，导致类名/符号乱码；已修复并重跑，类名与方法签名恢复正确。
- 修复记录：`gen_headers.py` 初版方法声明语法错误（`(void)(id)foo:`），已修正为 `(id)foo:(id)arg0` 并重跑。
- 第 3 轮（2026-12-02）：克隆 GR + XQuickEnergy 双版本取证（GR 68/78 端点重合，XQE 零新增）；建 `ManagerRestored/`。`translate_manager.py` 修复 6 处 bug（有效行数 3→4、正则跨行、隐式参数 param_1/2 过滤、真实 selector 反查、类型规范化、ivar 静态变量误判）。最终 329 方法、318 精确地址、62 个 block_invoke 关联、括号平衡、GPLv3 标注齐全。

规则: 一次只修一个差异，修完重跑；「基本一致」不是结论；没测写「未测」。
