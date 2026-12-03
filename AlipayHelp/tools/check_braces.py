import sys, re

def strip(src):
    out = []
    i = 0
    n = len(src)
    while i < n:
        c = src[i]
        if c == '/' and i + 1 < n and src[i+1] == '/':
            while i < n and src[i] != '\n':
                i += 1
        elif c == '/' and i + 1 < n and src[i+1] == '*':
            i += 2
            while i + 1 < n and not (src[i] == '*' and src[i+1] == '/'):
                i += 1
            i += 2
        elif c == '"':
            i += 1
            while i < n:
                if src[i] == '\\':
                    i += 2
                    continue
                if src[i] == '"':
                    i += 1
                    break
                i += 1
        elif c == "'":
            i += 1
            while i < n:
                if src[i] == '\\':
                    i += 2
                    continue
                if src[i] == "'":
                    i += 1
                    break
                i += 1
        else:
            out.append(c)
            i += 1
    return ''.join(out)

for path in sys.argv[1:]:
    src = strip(open(path, encoding='utf-8', errors='replace').read())
    print(path)
    print('  braces', src.count('{'), src.count('}'), '| parens', src.count('('), src.count(')'))
    print('  @try', len(re.findall(r'@try', src)), '| @catch', len(re.findall(r'@catch', src)), '| @finally', len(re.findall(r'@finally', src)))
