// ExportByAddress.java — 按符号表精确地址反编译 ObjC 方法
// 从 decompile-targets.json 读取地址+原始符号名，在 Ghidra 中创建函数并反编译，
// 输出以真实 ObjC 类名/方法名组织的 C 伪代码。
// 用法: -postScript ExportByAddress.java <targets.json> <输出目录>
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Program;
import ghidra.util.task.ConsoleTaskMonitor;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

public class ExportByAddress extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 2) {
            println("用法: -postScript ExportByAddress.java <targets.json> <输出目录>");
            return;
        }
        Path targetsJson = Paths.get(args[0]);
        Path outDir = Paths.get(args[1]);
        Path objcDir = outDir.resolve("objc-methods");
        Path cDir = outDir.resolve("c-functions");
        Files.createDirectories(objcDir);
        Files.createDirectories(cDir);

        Program prog = currentProgram;
        println("程序: " + prog.getName());
        FunctionManager fm = prog.getFunctionManager();
        DecompInterface decomp = new DecompInterface();
        decomp.openProgram(prog);
        decomp.setSimplificationStyle("decompile");
        ConsoleTaskMonitor monitor = new ConsoleTaskMonitor();

        // 极简 JSON 解析：只提取 address / name / kind 三个字段
        String json = new String(Files.readAllBytes(targetsJson), StandardCharsets.UTF_8);
        List<String[]> targets = parseTargets(json);
        println("目标数: " + targets.size());

        int ok = 0, fail = 0, objcOk = 0;
        Set<String> classes = new TreeSet<>();
        StringBuilder idx = new StringBuilder();
        List<String> entries = new ArrayList<>();

        int i = 0;
        for (String[] t : targets) {
            i++;
            String addrStr = t[0], name = t[1], kind = t[2];
            try {
                Address addr = prog.getAddressFactory().getAddress(addrStr);
                if (addr == null) { fail++; continue; }
                Function fn = fm.getFunctionAt(addr);
                if (fn == null) {
                    // 强制创建函数
                    fn = createFunction(addr, name);
                }
                if (fn == null) { fail++; continue; }

                DecompileResults res = decomp.decompileFunction(fn, 45, monitor);
                if (res == null || !res.decompileCompleted()) { fail++; continue; }
                String code = res.getDecompiledFunction().getC();

                // 用真实符号名构造路径
                Path target;
                if ("objc".equals(kind)) {
                    // -[Class sel] -> Class/sel.c
                    String inner = name.substring(2, name.length() - 1); // 去 -[ ]
                    int sp = inner.indexOf(' ');
                    String cls = sp > 0 ? inner.substring(0, sp) : inner;
                    String sel = sp > 0 ? inner.substring(sp + 1) : "unknown";
                    String clsDir = cls.replaceAll("[^A-Za-z0-9_]", "_");
                    String selFile = sel.replaceAll("[^A-Za-z0-9_]", "_");
                    if (selFile.length() > 100) selFile = selFile.substring(0, 100);
                    target = objcDir.resolve(clsDir).resolve(selFile + ".c");
                    classes.add(cls);
                    objcOk++;
                } else {
                    String fnFile = name.replaceAll("[^A-Za-z0-9_]", "_");
                    if (fnFile.length() > 100) fnFile = fnFile.substring(0, 100);
                    target = cDir.resolve(fnFile + ".c");
                }
                Files.createDirectories(target.getParent());
                Files.write(target, code.getBytes(StandardCharsets.UTF_8));
                ok++;

                String escaped = name.replace("\\", "\\\\").replace("\"", "\\\"");
                entries.add(String.format("    {\"name\":\"%s\",\"address\":\"%s\",\"kind\":\"%s\",\"ok\":true}",
                    escaped, addrStr, kind));
            } catch (Exception e) {
                fail++;
            }
            if (i % 200 == 0) println("  进度: " + i + "/" + targets.size() + " ok=" + ok + " fail=" + fail);
        }

        idx.append("{\n  \"program\": \"").append(prog.getName()).append("\",\n");
        idx.append("  \"objc_classes\": [");
        int ci = 0;
        for (String c : classes) {
            if (ci++ > 0) idx.append(", ");
            idx.append("\"").append(c.replace("\"", "\\\"")).append("\"");
        }
        idx.append("],\n  \"functions\": [\n");
        idx.append(String.join(",\n", entries)).append("\n  ],\n");
        idx.append("  \"stats\": {\"targets\":").append(targets.size())
           .append(",\"decompiled\":").append(ok)
           .append(",\"objc_ok\":").append(objcOk)
           .append(",\"failed\":").append(fail).append("}\n}\n");
        Files.write(outDir.resolve("index-by-address.json"), idx.toString().getBytes(StandardCharsets.UTF_8));
        println("完成: targets=" + targets.size() + " ok=" + ok + " objc=" + objcOk + " fail=" + fail);
        println("输出: " + outDir.toAbsolutePath());
    }

    // 从 JSON 字符串中提取 address/name/kind 三元组（目标文件由 Python 生成，格式固定）
    private List<String[]> parseTargets(String json) {
        List<String[]> out = new ArrayList<>();
        // 按 "address": "..." 切块
        String[] blocks = json.split("\"address\"\\s*:\\s*\"0x");
        for (int b = 1; b < blocks.length; b++) {
            String blk = blocks[b];
            int end = blk.indexOf('"');
            if (end < 0) continue;
            String addr = "0x" + blk.substring(0, end);
            String name = extractStr(blk, "\"name\"");
            String kind = extractStr(blk, "\"kind\"");
            if (name != null && kind != null) out.add(new String[]{addr, name, kind});
        }
        return out;
    }

    private String extractStr(String s, String key) {
        int p = s.indexOf(key);
        if (p < 0) return null;
        p = s.indexOf('"', p + key.length());
        if (p < 0) return null;
        p++;
        int e = s.indexOf('"', p);
        if (e < 0) return null;
        return s.substring(p, e).replace("\\\"", "\"");
    }
}
