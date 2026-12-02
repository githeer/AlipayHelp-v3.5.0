// ExportCfSymbols.java — 导出 Ghidra 自动生成的 cf_* / PTR_s_* / _AFX* 数据符号地址
// 用法: -postScript ExportCfSymbols.java <输出.tsv>
// 输出每行: <符号名>\t<地址>，供 Python 用 capture/constants-arm64.json 反查内容。
import ghidra.app.script.GhidraScript;
import ghidra.program.model.symbol.Symbol;
import ghidra.program.model.symbol.SymbolTable;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

public class ExportCfSymbols extends GhidraScript {
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 1) {
            println("用法: -postScript ExportCfSymbols.java <输出.tsv>");
            return;
        }
        Path out = Paths.get(args[0]);
        Files.createDirectories(out.getParent());
        StringBuilder sb = new StringBuilder();
        SymbolTable st = currentProgram.getSymbolTable();
        long n = 0;
        for (Symbol s : st.getAllSymbols(true)) {
            String name = s.getName();
            if (name.startsWith("cf_") || name.startsWith("PTR_s_") ||
                name.startsWith("_AFX") || name.startsWith("cfstringStruct")) {
                sb.append(name).append('\t')
                  .append(s.getAddress().toString()).append('\n');
                n++;
            }
        }
        Files.write(out, sb.toString().getBytes(StandardCharsets.UTF_8));
        println("ExportCfSymbols: " + n + " symbols -> " + out);
    }
}
