// ExportObjCDecomp.java — Ghidra headless 脚本
// 遍历程序中所有函数，导出 C 伪代码到独立文件并生成索引 JSON。
// ObjC 方法（符号形如 -[Class sel] / +[Class sel]）按类分目录存放。
// 用法: analyzeHeadless ... -postScript ExportObjCDecomp.java <输出目录>
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.Program;
import ghidra.util.task.ConsoleTaskMonitor;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

public class ExportObjCDecomp extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 1) {
            println("用法: -postScript ExportObjCDecomp.java <输出目录>");
            return;
        }
        Path outDir = Paths.get(args[0]);
        Path objcDir = outDir.resolve("objc-methods");
        Path cDir = outDir.resolve("c-functions");
        Files.createDirectories(objcDir);
        Files.createDirectories(cDir);

        Program prog = currentProgram;
        println("程序: " + prog.getName());
        println("架构: " + prog.getLanguage().getProcessor().toString());

        DecompInterface decomp = new DecompInterface();
        decomp.openProgram(prog);
        decomp.setSimplificationStyle("decompile");

        ConsoleTaskMonitor monitor = new ConsoleTaskMonitor();
        FunctionIterator fns = prog.getFunctionManager().getFunctions(true);

        int total = 0, ok = 0, fail = 0, objcCount = 0;
        List<String> entries = new ArrayList<>();
        Set<String> classes = new TreeSet<>();

        while (fns.hasNext()) {
            Function fn = fns.next();
            total++;
            String name = fn.getName(true);
            String addr = fn.getEntryPoint().toString();
            try {
                DecompileResults res = decomp.decompileFunction(fn, 90, monitor);
                if (res == null || !res.decompileCompleted()) { fail++; continue; }
                String code = res.getDecompiledFunction().getC();

                boolean isObjC = false;
                String clsDirName = null;
                // 识别 -[Class sel] 或 +[Class sel]
                if (name.matches("^[-+]\\[.*\\]$")) {
                    isObjC = true;
                    objcCount++;
                    int sp = name.indexOf(' ');
                    String cls = name.substring(2, sp > 2 ? sp : name.length() - 1);
                    clsDirName = cls.replaceAll("[^A-Za-z0-9_]", "_");
                    classes.add(cls);
                }

                String safe = name.replaceAll("[^A-Za-z0-9_+\\[\\]:.]", "_");
                if (safe.length() > 100) safe = safe.substring(0, 100);
                String filename = addr.replaceAll("[^0-9a-fA-F]", "") + "__" + safe + ".c";
                Path target = (isObjC ? objcDir.resolve(clsDirName) : cDir).resolve(filename);
                Files.createDirectories(target.getParent());
                Files.write(target, code.getBytes(StandardCharsets.UTF_8));
                ok++;

                String escaped = name.replace("\\", "\\\\").replace("\"", "\\\"");
                String rel = outDir.relativize(target).toString().replace('\\', '/');
                entries.add(String.format(
                    "    {\"name\":\"%s\",\"address\":\"%s\",\"objc\":%s,\"file\":\"%s\"}",
                    escaped, addr, isObjC, rel));
            } catch (Exception e) {
                fail++;
            }
            if (total % 300 == 0) println("  进度: " + total + " 函数, " + ok + " 成功...");
        }

        StringBuilder idx = new StringBuilder();
        idx.append("{\n  \"program\": \"").append(prog.getName()).append("\",\n");
        idx.append("  \"processor\": \"").append(prog.getLanguage().getProcessor().toString()).append("\",\n");
        idx.append("  \"objc_classes\": [");
        int ci = 0;
        for (String c : classes) {
            if (ci++ > 0) idx.append(", ");
            idx.append("\"").append(c.replace("\"", "\\\"")).append("\"");
        }
        idx.append("],\n  \"functions\": [\n");
        idx.append(String.join(",\n", entries)).append("\n  ],\n");
        idx.append("  \"stats\": {\"total\":").append(total)
           .append(",\"decompiled\":").append(ok)
           .append(",\"objc_methods\":").append(objcCount)
           .append(",\"failed\":").append(fail).append("}\n}\n");
        Files.write(outDir.resolve("index.json"), idx.toString().getBytes(StandardCharsets.UTF_8));

        println("完成: total=" + total + " ok=" + ok + " objc=" + objcCount + " fail=" + fail);
        println("输出: " + outDir.toAbsolutePath());
    }
}
