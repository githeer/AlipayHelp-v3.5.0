"""Evidence-backed translations for the final 58 structural stubs.

Every literal prefixed with $k<N> is resolved from capture/method-constants.json
(the exact __cfstring addresses referenced by that method's arm64 code), so the
generated Objective-C contains verbatim dylib strings rather than guesses.

Each entry replaces the whole method block.  `None` deletes a block that the
generator emitted with the wrong +/- scope.
"""
import json
import re
from pathlib import Path
from string import Template

CASE = Path(__file__).resolve().parents[1]
MC = json.loads((CASE / "capture" / "method-constants.json").read_text(encoding="utf-8"))["methods"]

MGR = "antforest/AntForestManagerV3328Merged.m"
EXT = "RecoveredV3328/classes/AntForestExtModules.m"
HOME = "RecoveredV3328/classes/AntForestHomePanel.m"
GOD = "RecoveredV3328/classes/AntForestGoddessPanel.m"
GSET = "RecoveredV3328/classes/AntForestGoddessSettingsPanel.m"
TASK = "RecoveredV3328/classes/AntForestTaskListPanel.m"


def lit(s):
    return '@"' + (s.replace("\\", "\\\\").replace('"', '\\"')
                   .replace("\n", "\\n").replace("\t", "\\t")
                   .replace("\r", "\\r")) + '"'


def K(sign, cls, sel):
    """Exact constant literals for a method, in machine-code reference order.

    Ghidra emits a shared empty NSString at 0x125598 as the nil-fallback for
    many methods; that slot carries no content, so it is dropped here.  When a
    translation needs an empty literal it simply writes @"".
    """
    key = f"{sign}[{cls} {sel}]"
    alt = f"{'+' if sign == '-' else '-'}[{cls} {sel}]"
    e = MC.get(key) or MC.get(alt)
    if e is None:
        raise KeyError(f"no constant evidence for {key}")
    return [lit(c["text"]) for c in e["constants"] if c["text"]]


BODIES = {}


def add(target, sign, sel, tpl, consts=()):
    kw = {f"k{i}": v for i, v in enumerate(consts)}
    # Guard against off-by-one constant indices: every $k<N> in a template must
    # resolve to a real __cfstring reference recorded for that exact method.
    referenced = {int(n) for n in re.findall(r"\$k(\d+)", tpl)}
    missing = sorted(n for n in referenced if f"k{n}" not in kw)
    if missing:
        raise ValueError(f"{sign}[{sel}] references missing constants {missing} "
                         f"(available 0..{len(kw) - 1})")
    # $k<N> already renders as a complete @"..." literal.  Wrapping it in
    # another pair of quotes produces @"@"text"" and breaks the parser.
    wrapped = re.findall(r'@?"\$k\d+', tpl)
    if wrapped:
        raise ValueError(f"{sign}[{sel}] wraps a constant placeholder in quotes: {wrapped}")
    BODIES[(target, sign, sel)] = Template(tpl).substitute(kw)


def drop(target, sign, sel):
    BODIES[(target, sign, sel)] = None


# ---------------------------------------------------------------------------
# AntForestExtModules (11)
# ---------------------------------------------------------------------------
add(EXT, "+", "titleForModule:", r"""+ (id)titleForModule:(id)a0 {
    // AFP33 M | +[AntForestExtModules titleForModule:] | evidence: objc-methods/AntForestExtModules/titleForModule_.c
    // 原文: _AFXExtMeta()[moduleId ?: cf___][@"title"]，取不到则回落 moduleId。
    // _AFXExtMeta / _AFXExtOrder 的静态数据由 AFP33Support.h 从 __objc_arrayobj 还原。
    NSDictionary *meta = AFP33ExtMeta();
    NSDictionary *entry = meta[(NSString *)(a0 ?: @"")];
    NSString *title = entry[@"title"];
    return title ?: a0;
}""", K("+", "AntForestExtModules", "titleForModule:"))

add(EXT, "+", "moduleIdForURL:", r"""+ (id)moduleIdForURL:(id)a0 {
    // AFP33 M | +[AntForestExtModules moduleIdForURL:] | evidence: objc-methods/AntForestExtModules/moduleIdForURL_.c
    // 原文: 先按 6 个关键字与 +[AntForestManager isManorURL:] 排除森林/农场/海洋/庄园首页，
    //       再按 _AFXExtOrder() 顺序遍历 _AFXExtMeta()[mid][@"urlKeys"] 做 containsString: 匹配。
    if (!a0) return nil;
    NSString *s = [[(NSURL *)a0 absoluteString] lowercaseString];
    if (s.length == 0) return nil;
    for (NSString *x in @[$k0, $k1, $k2, $k3, $k4, $k5]) {
        if ([s containsString:x]) return nil;
    }
    if ([AntForestManager isManorURL:(NSURL *)a0]) return nil;
    NSDictionary *meta = AFP33ExtMeta();
    for (NSString *mid in AFP33ExtOrder()) {
        for (NSString *key in (NSArray *)meta[mid][$k6]) {
            NSString *lower = [key lowercaseString];
            if (lower.length && [s containsString:lower]) return mid;
        }
    }
    return nil;
}""", K("+", "AntForestExtModules", "moduleIdForURL:"))

add(EXT, "-", "registerBridge:url:moduleId:", r"""- (id)registerBridge:(id)a0 url:(id)a1 moduleId:(id)a2 {
    // AFP33 M | -[AntForestExtModules registerBridge:url:moduleId:] | evidence: .../registerBridge_url_moduleId_.c
    // 原文: moduleId.length && bridge && (respondsTo(doFlushMessageQueue:url:) || respondsTo(contentView))
    //       -> bridges[moduleId]=bridge; url.length -> urls[moduleId]=url; recordStage(格式化标题)。
    if ([(NSString *)a2 length] == 0 || !a0) return nil;
    BOOL usable = [a0 respondsToSelector:NSSelectorFromString(@"doFlushMessageQueue:url:")] ||
                  [a0 respondsToSelector:NSSelectorFromString(@"contentView")];
    if (!usable) return nil;
    [(NSMapTable *)[self bridges] setObject:a0 forKey:a2];
    if ([(NSString *)a1 length]) {
        [(NSMutableDictionary *)[self urls] setObject:a1 forKey:a2];
    }
    NSString *title = [AntForestExtModules titleForModule:a2] ?: a2;
    [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:$k0, title]];
    return nil;
}""", K("-", "AntForestExtModules", "registerBridge:url:moduleId:"))

add(EXT, "-", "hasBridgeForModule:", r"""- (BOOL)hasBridgeForModule:(id)a0 {
    // AFP33 M | -[AntForestExtModules hasBridgeForModule:] | evidence: .../hasBridgeForModule_.c
    // 原文: bridges[moduleId] -> contentView -> webView；任一环节为空即视为页面已脱落。
    id bridge = [(NSMapTable *)[self bridges] objectForKey:a0];
    if (!bridge) return NO;
    SEL cv = NSSelectorFromString(@"contentView");
    SEL wv = NSSelectorFromString(@"webView");
    if ([bridge respondsToSelector:cv]) {
        id view = [bridge valueForKey:@"contentView"];
        if (!view) return NO;
        if ([view respondsToSelector:wv] && ![view valueForKey:@"webView"]) return NO;
    }
    return YES;
}""")

add(EXT, "-", "enabledForModule:", r"""- (BOOL)enabledForModule:(id)a0 {
    // AFP33 M | -[AntForestExtModules enabledForModule:] | evidence: .../enabledForModule_.c
    // 原文: 9 个模块 id 逐一 isEqualToString:，映射到 AntForestManager 的对应开关 getter。
    // 这里用同一组键做 KVC 读取（getter 名即二进制常量），语义等价且避免重复分支。
    static NSDictionary *map = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        map = @{ $k0: @"enableModuleGoldenbean", $k1: @"enableModuleAntstall",
                 $k2: @"enableModuleSports",     $k3: @"enableModuleNeverland",
                 $k4: @"enableModuleLoanpromo",  $k5: @"enableModuleReading",
                 $k6: @"enableModuleDodo",       $k7: @"enableModuleSesame",
                 $k8: @"enableAutoManor" };
    });
    NSString *key = map[(NSString *)a0];
    if (!key) return NO;
    @try {
        return [[[AntForestManager sharedInstance] valueForKey:key] boolValue];
    } @catch (__unused NSException *e) {
        return NO;
    }
}""", K("-", "AntForestExtModules", "enabledForModule:"))

add(EXT, "-", "cooldownPassedForModule:now:", r"""- (BOOL)cooldownPassedForModule:(id)a0 now:(NSTimeInterval)a1 {
    // AFP33 M | -[AntForestExtModules cooldownPassedForModule:now:] | evidence: .../cooldownPassedForModule_now_.c
    // 原文: 无 lastRun -> YES；now-last < 1800 -> NO；否则当日计数 > 11 时 NO（每天最多 12 次）。
    id last = [(NSMutableDictionary *)[self lastRun] objectForKey:a0];
    if (!last) return YES;
    if (a1 - [(NSNumber *)last doubleValue] < 1800.0) return NO;
    NSDictionary *d = [(NSMutableDictionary *)[self daily] objectForKey:a0];
    if ([d[$k0] isEqualToString:[self todayKey]]) {
        return [d[$k1] integerValue] <= 11;
    }
    return YES;
}""", K("-", "AntForestExtModules", "cooldownPassedForModule:now:"))

add(EXT, "-", "markRunForModule:now:", r"""- (void)markRunForModule:(id)a0 now:(NSTimeInterval)a1 {
    // AFP33 M | -[AntForestExtModules markRunForModule:now:] | evidence: .../markRunForModule_now_.c
    // 原文: lastRun[mid]=@(now)；daily[mid] = @{day: todayKey, count: 同日?+1:1}。
    [(NSMutableDictionary *)[self lastRun] setObject:@(a1) forKey:a0];
    NSString *today = [self todayKey];
    NSDictionary *old = [(NSMutableDictionary *)[self daily] objectForKey:a0];
    NSInteger n = 1;
    if ([old[$k0] isEqualToString:today]) n = [old[$k1] integerValue] + 1;
    [(NSMutableDictionary *)[self daily]
        setObject:@{ $k0: today, $k1: @(n) } forKey:a0];
}""", K("-", "AntForestExtModules", "markRunForModule:now:"))

add(EXT, "-", "runAllRegisteredModules", r"""- (id)runAllRegisteredModules {
    // AFP33 M | -[AntForestExtModules runAllRegisteredModules] | evidence: .../runAllRegisteredModules.c
    // 原文: 快速枚举 _AFXExtOrder()，逐个 hasBridgeForModule: -> runModule:，最后上报调度条数。
    NSInteger n = 0;
    for (NSString *mid in AFP33ExtOrder()) {
        if ([self hasBridgeForModule:mid]) {
            [self runModule:mid];
            n++;
        }
    }
    [[AntForestManager sharedInstance] recordStage:
        [NSString stringWithFormat:$k0, (long)n]];
    return nil;
}""", K("-", "AntForestExtModules", "runAllRegisteredModules"))

add(EXT, "-", "statusSummary", r"""- (id)statusSummary {
    // AFP33 M | -[AntForestExtModules statusSummary] | evidence: .../statusSummary.c
    // 原文: 遍历 _AFXExtOrder()，title/enabled/hasBridge 三段拼成 @"%@%@%@"，用 @" | " 连接。
    NSMutableArray *rows = [NSMutableArray array];
    for (NSString *mid in AFP33ExtOrder()) {
        NSString *title = [AntForestExtModules titleForModule:mid] ?: mid;
        NSString *onFlag = [self enabledForModule:mid] ? @"" : $k0;
        NSString *pageFlag = [self hasBridgeForModule:mid] ? @"" : $k1;
        [rows addObject:[NSString stringWithFormat:$k2, title, onFlag, pageFlag]];
    }
    return [rows componentsJoinedByString:$k3];
}""", K("-", "AntForestExtModules", "statusSummary"))

add(EXT, "-", "drainLogForModule:bridge:", r"""- (id)drainLogForModule:(id)a0 bridge:(id)a1 {
    // AFP33 M | -[AntForestExtModules drainLogForModule:bridge:] | evidence: .../drainLogForModule_bridge_.c
    // 原文: _AFXExtTargetsFromBridge(bridge) 得到 WebView 集合，逐个 evaluateJavaScript:completionHandler:
    //       注入 _AFXExtDrainJS()（把 window.__afxExt.log 取出并清空）。
    NSMutableSet *targets = [NSMutableSet set];
    SEL js = NSSelectorFromString(@"evaluateJavaScript:completionHandler:");
    if (a1) {
        SEL cv = NSSelectorFromString(@"contentView");
        SEL wv = NSSelectorFromString(@"webView");
        if ([a1 respondsToSelector:cv]) {
            id view = [a1 valueForKey:@"contentView"];
            if (view && [view respondsToSelector:js]) [targets addObject:view];
            if (view && [view respondsToSelector:wv]) {
                id web = [view valueForKey:@"webView"];
                if (web && [web respondsToSelector:js]) [targets addObject:web];
            }
        }
        if ([a1 respondsToSelector:wv]) {
            id web = [a1 valueForKey:@"webView"];
            if (web && [web respondsToSelector:js]) [targets addObject:web];
        }
    }
    NSString *script = AFP33ExtDrainJS();
    void (*send)(id, SEL, NSString *, id) =
        (void (*)(id, SEL, NSString *, id))objc_msgSend;
    for (id t in targets) {
        if ([t respondsToSelector:js]) send(t, js, script, nil);
    }
    return nil;
}""")

add(EXT, "-", "runModule:", r"""- (id)runModule:(id)a0 {
    // AFP33 M | -[AntForestExtModules runModule:] | evidence: objc-methods/AntForestExtModules/runModule_.c
    // 原文: 开关/存活页面/冷却(1800s, 12次每日) 三重门槛 -> 组装 Prelude+Body+Epilogue
    //       -> markRunForModule:now: -> recordStage -> dispatch_async 主线程注入 WebView。
    // Prelude 按 AFXExtPrelude.c 的 appendString 序列重建（运行时插入 M/uid/allowTrigger）；
    // Body 为 _AFXExtJS* 的 __cfstring 片段，见 AFP33Support.h / capture/ext-js-bodies.json。
    if ([(NSString *)a0 length] == 0) return nil;
    NSString *title = [AntForestExtModules titleForModule:a0] ?: a0;
    AntForestManager *mgr = [AntForestManager sharedInstance];
    if (![self enabledForModule:a0]) {
        [mgr recordStage:[NSString stringWithFormat:$k0, title]];
        return nil;
    }
    if (![self hasBridgeForModule:a0]) {
        [mgr recordStage:[NSString stringWithFormat:$k1, title]];
        return nil;
    }
    NSTimeInterval now = [[NSDate date] timeIntervalSince1970];
    if (![self cooldownPassedForModule:a0 now:now]) return nil;
    NSString *body = AFP33ExtBodyForModule(a0);
    if (body.length == 0) return nil;
    id bridge = [(NSMapTable *)[self bridges] objectForKey:a0];
    NSString *uid = [mgr myUserId] ?: @"";
    NSMutableString *script = [NSMutableString string];
    [script appendFormat:@"(function(){var M='%@';\n", a0];
    [script appendString:@"window.__afxExt=window.__afxExt||{log:[],run:{},uid:'',allowTrigger:false};\n"];
    [script appendFormat:@"window.__afxExt.uid='%@';window.__afxExt.allowTrigger=%@;\n",
                         uid, [self blindTrigger] ? @"true" : @"false"];
    [script appendString:@"var LOG=window.__afxExt.log;\n"
        "function L(s){try{LOG.push('['+M+'] '+s);if(LOG.length>120)LOG.splice(0,LOG.length-120);}catch(e){}}\n"
        "if(window.__afxExt.run[M]){L('本页已跑过，跳过');return;}window.__afxExt.run[M]=1;\n"
        "var B=window.AlipayJSBridge;if(!B||!B.call){L('无 Bridge');return;}\n"
        "var H={'source':'chInfo_ch_appcenter__chsub_9patch','ags-source':'chInfo_ch_appcenter__chsub_9patch'};\n"
        "var Q=[],IDX=0,STARTED=0,MAXQ=10;\n"
        "function walk(o,k,out,d){if(!o||typeof o!=='object'||d>6)return out;"
        "if(Array.isArray(o)){for(var i=0;i<o.length;i++)walk(o[i],k,out,d+1);return out;}"
        "for(var p in o){if(!Object.prototype.hasOwnProperty.call(o,p))continue;"
        "if(p===k)out.push(o[p]);walk(o[p],k,out,d+1);}return out;}\n"
        "function all(o,k){return walk(o,k,[],0);}\n"
        "function first(o,k,d){var a=all(o,k);return a.length?a[0]:d;}\n"
        "function strs(o,k,lim){var a=all(o,k),r=[],seen={};for(var i=0;i<a.length;i++){"
        "var v=a[i];if(typeof v!=='string'||v.length>120||seen[v])continue;"
        "seen[v]=1;r.push(v);if(lim&&r.length>=lim)break;}return r;}\n"
        "function rpc(op,req,cb){try{B.call('rpc',{operationType:op,requestData:req,headers:H,getResponse:true},"
        "function(r){try{if(cb)cb(r);}catch(e){}next();});}catch(e){next();}}\n"
        "function push(op,req,cb){if(Q.length<MAXQ)Q.push([op,req,cb]);}\n"
        "function next(){if(STARTED||IDX>=Q.length)return;var t=Q[IDX++];rpc(t[0],t[1],t[2]);}\n"
        "function run(){STARTED=0;next();}\n"];
    [script appendString:body];
    [script appendString:@"\n})();"];
    [self markRunForModule:a0 now:now];
    [mgr recordStage:[NSString stringWithFormat:$k2, title]];
    NSString *finalScript = script;
    NSMutableSet *targets = [NSMutableSet set];
    SEL js = NSSelectorFromString(@"evaluateJavaScript:completionHandler:");
    if (bridge) {
        SEL cv = NSSelectorFromString(@"contentView");
        SEL wv = NSSelectorFromString(@"webView");
        if ([bridge respondsToSelector:cv]) {
            id view = [bridge valueForKey:@"contentView"];
            if (view && [view respondsToSelector:js]) [targets addObject:view];
            if (view && [view respondsToSelector:wv]) {
                id web = [view valueForKey:@"webView"];
                if (web && [web respondsToSelector:js]) [targets addObject:web];
            }
        }
        if ([bridge respondsToSelector:wv]) {
            id web = [bridge valueForKey:@"webView"];
            if (web && [web respondsToSelector:js]) [targets addObject:web];
        }
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        void (*send)(id, SEL, NSString *, id) =
            (void (*)(id, SEL, NSString *, id))objc_msgSend;
        for (id t in targets) {
            if ([t respondsToSelector:js]) send(t, js, finalScript, nil);
        }
    });
    return nil;
}""", K("-", "AntForestExtModules", "runModule:"))


# ---------------------------------------------------------------------------
# AntForestHomePanel (5)
# ---------------------------------------------------------------------------
add(HOME, "-", "statValueLabel", r"""- (id)statValueLabel {
    // AFP33 M | -[AntForestHomePanel statValueLabel] | evidence: objc-methods/AntForestHomePanel/statValueLabel.c
    // 原文: UILabel alloc/init -> systemFontOfSize:26 weight: -> whiteColor ->
    //       translatesAutoresizingMaskIntoConstraints = NO。
    UILabel *l = [[UILabel alloc] init];
    l.font = [UIFont systemFontOfSize:26.0 weight:UIFontWeightBold];
    l.textColor = [UIColor whiteColor];
    l.translatesAutoresizingMaskIntoConstraints = NO;
    return l;
}""")

add(HOME, "-", "toggleSwitch:", r"""- (id)toggleSwitch:(id)a0 {
    // AFP33 M | -[AntForestHomePanel toggleSwitch:] | evidence: .../toggleSwitch_.c
    // 原文: tag 作为下标从常量数组 0x138de8 取开关键 -> NSUserDefaults 与 Manager 同步 -> recordStage。
    NSInteger tag = [(UISwitch *)a0 tag];
    NSArray *keys = AFP33HomeToggleKeys();
    if (tag < 0 || tag >= (NSInteger)keys.count) return nil;
    NSString *key = keys[tag];
    BOOL on = [(UISwitch *)a0 isOn];
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
    [[AntForestManager sharedInstance] setValue:@(on) forKey:key];
    [[AntForestManager sharedInstance] recordStage:
        [NSString stringWithFormat:$k2, key, on ? $k1 : $k0]];
    return nil;
}""", K("-", "AntForestHomePanel", "toggleSwitch:"))

add(HOME, "-", "refreshData", r"""- (id)refreshData {
    // AFP33 M | -[AntForestHomePanel refreshData] | evidence: objc-methods/AntForestHomePanel/refreshData.c
    // 原文: 今日/累计标签；从 logRecord 末尾倒序取最多 60 条 NSString 填入 logs；reloadData。
    AntForestManager *m = [AntForestManager sharedInstance];
    [(UILabel *)[self todayLabel] setText:
        [NSString stringWithFormat:@"%ld", (long)[m todayCollectedEnergy]]];
    [(UILabel *)[self totalLabel] setText:
        [NSString stringWithFormat:$k0, (long)[m totalCollectedEnergy]]];
    NSArray *record = (NSArray *)[m logRecord];
    NSUInteger total = record.count;
    NSUInteger cap = MIN(total, (NSUInteger)60);
    NSMutableArray *logs = [NSMutableArray arrayWithCapacity:cap];
    for (NSUInteger i = total; i > total - cap; i--) {
        id line = record[i - 1];
        if ([line isKindOfClass:[NSString class]]) [logs addObject:line];
    }
    [self setLogs:logs];
    [(UITableView *)[self logTable] reloadData];
    return nil;
}""", K("-", "AntForestHomePanel", "refreshData"))

add(HOME, "-", "tableView:cellForRowAtIndexPath:", r"""- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestHomePanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: 复用 cell；Menlo 11pt（回退 system 11pt）、自定义文字色、2 行、不可选中；
    //       用 logs[row] 填充 textLabel。
    static NSString *cid = @"AFP33HomeLogCell";
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault
                                      reuseIdentifier:cid];
        UIFont *font = [UIFont fontWithName:$k0 size:11.0] ?: [UIFont systemFontOfSize:11.0];
        cell.textLabel.font = font;
        cell.textLabel.numberOfLines = 2;
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.backgroundColor = [UIColor clearColor];
    }
    NSArray *logs = (NSArray *)[self logs];
    NSInteger row = [(NSIndexPath *)a1 row];
    cell.textLabel.text = (row >= 0 && row < (NSInteger)logs.count) ? logs[row] : @"";
    return cell;
}""", K("-", "AntForestHomePanel", "tableView:cellForRowAtIndexPath:"))

add(HOME, "-", "viewDidLoad", r"""- (void)viewDidLoad {
    // AFP33 M | -[AntForestHomePanel viewDidLoad] | evidence: objc-methods/AntForestHomePanel/viewDidLoad.c
    // 1051 行 Ghidra 伪码中约 2/3 是 ARC 与 NSLayoutConstraint 展开；此处按语义还原完整视图树：
    // 渐变背景 -> 头部(图标/标题/设置/关闭) -> 统计卡(今日/累计) -> 4 个快捷按钮
    // -> 日志表格 -> 约束激活 -> refreshData -> 1 秒定时刷新。
    [super viewDidLoad];
    UIView *root = self.view;
    root.backgroundColor = [UIColor colorWithRed:0.05 green:0.28 blue:0.16 alpha:1.0];
    [self setLogs:[NSMutableArray array]];

    UIView *header = [[UIView alloc] initWithFrame:[UIScreen mainScreen].bounds];
    header.autoresizingMask = UIViewAutoresizingFlexibleWidth;
    CAGradientLayer *grad = [CAGradientLayer layer];
    grad.frame = header.bounds;
    grad.colors = @[(id)[UIColor colorWithRed:0.09 green:0.45 blue:0.24 alpha:1.0].CGColor,
                    (id)[UIColor colorWithRed:0.03 green:0.18 blue:0.10 alpha:1.0].CGColor];
    grad.startPoint = CGPointMake(0, 0);
    grad.endPoint = CGPointMake(1, 1);
    [header.layer addSublayer:grad];
    [root addSubview:header];

    UIImageView *icon = [[UIImageView alloc] initWithImage:
        [UIImage systemImageNamed:$k0]];
    icon.tintColor = [UIColor whiteColor];
    icon.translatesAutoresizingMaskIntoConstraints = NO;
    [header addSubview:icon];

    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = $k1;
    titleLabel.font = [UIFont systemFontOfSize:22.0 weight:UIFontWeightBold];
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [header addSubview:titleLabel];

    UIButton *settings = [UIButton buttonWithType:UIButtonTypeSystem];
    [settings setImage:[UIImage systemImageNamed:$k2] forState:UIControlStateNormal];
    settings.tintColor = [UIColor whiteColor];
    settings.translatesAutoresizingMaskIntoConstraints = NO;
    [settings addTarget:self action:@selector(openSettings)
        forControlEvents:UIControlEventTouchUpInside];
    [header addSubview:settings];

    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
    [close setImage:[UIImage systemImageNamed:$k3] forState:UIControlStateNormal];
    close.tintColor = [UIColor colorWithWhite:1.0 alpha:0.85];
    close.translatesAutoresizingMaskIntoConstraints = NO;
    [close addTarget:self action:@selector(closeSelf)
        forControlEvents:UIControlEventTouchUpInside];
    [header addSubview:close];

    UIView *card = [[UIView alloc] init];
    card.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.12];
    card.layer.cornerRadius = 16.0;
    card.translatesAutoresizingMaskIntoConstraints = NO;
    [header addSubview:card];
    [self setTodayLabel:[self statValueLabel]];
    [self setTotalLabel:[self statValueLabel]];
    // Generated getters return id; dot syntax on id cannot resolve layout anchors.
    UILabel *todayLabel = (UILabel *)[self todayLabel];
    UILabel *totalLabel = (UILabel *)[self totalLabel];
    UILabel *todayCaption = [self statCaptionLabel:$k4];
    UILabel *totalCaption = [self statCaptionLabel:$k5];
    for (UIView *v in @[todayLabel, totalLabel, todayCaption, totalCaption]) [card addSubview:v];
    UIView *divider = [[UIView alloc] init];
    divider.backgroundColor = [UIColor colorWithWhite:1.0 alpha:0.25];
    divider.translatesAutoresizingMaskIntoConstraints = NO;
    [card addSubview:divider];

    UIView *buttonBar = [[UIView alloc] init];
    buttonBar.translatesAutoresizingMaskIntoConstraints = NO;
    [root addSubview:buttonBar];
    NSArray *titles = AFP33HomeButtonTitles();
    NSArray *images = AFP33HomeButtonIcons();
    NSArray *actions = @[@"openTaskList", @"openSettings", @"openSettings", @"copyLogs"];
    NSMutableArray *buttons = [NSMutableArray array];
    for (NSUInteger i = 0; i < titles.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.backgroundColor = [UIColor whiteColor];
        b.layer.cornerRadius = 14.0;
        b.titleLabel.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
        [b setTitle:titles[i] forState:UIControlStateNormal];
        [b setImage:[UIImage systemImageNamed:images[i]] forState:UIControlStateNormal];
        b.tag = (NSInteger)i;
        b.translatesAutoresizingMaskIntoConstraints = NO;
        [b addTarget:self action:NSSelectorFromString(actions[i])
            forControlEvents:UIControlEventTouchUpInside];
        [buttonBar addSubview:b];
        [buttons addObject:b];
    }

    UITableView *table = [[UITableView alloc] initWithFrame:CGRectZero
                                                      style:UITableViewStylePlain];
    table.dataSource = (id<UITableViewDataSource>)self;
    table.delegate = (id<UITableViewDelegate>)self;
    table.backgroundColor = [UIColor whiteColor];
    table.layer.cornerRadius = 14.0;
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.rowHeight = 34.0;
    table.translatesAutoresizingMaskIntoConstraints = NO;
    [root addSubview:table];
    [self setLogTable:table];

    id safe = header.safeAreaLayoutGuide;
    [NSLayoutConstraint activateConstraints:@[
        [icon.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [icon.topAnchor constraintEqualToAnchor:[safe topAnchor] constant:14.0],
        [icon.widthAnchor constraintEqualToConstant:28.0],
        [icon.heightAnchor constraintEqualToConstant:28.0],
        [titleLabel.leadingAnchor constraintEqualToAnchor:icon.trailingAnchor constant:8.0],
        [titleLabel.centerYAnchor constraintEqualToAnchor:icon.centerYAnchor],
        [close.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [close.centerYAnchor constraintEqualToAnchor:icon.centerYAnchor],
        [close.widthAnchor constraintEqualToConstant:30.0],
        [close.heightAnchor constraintEqualToConstant:30.0],
        [settings.trailingAnchor constraintEqualToAnchor:close.leadingAnchor constant:-12.0],
        [settings.centerYAnchor constraintEqualToAnchor:icon.centerYAnchor],
        [settings.widthAnchor constraintEqualToConstant:30.0],
        [settings.heightAnchor constraintEqualToConstant:30.0],
        [card.topAnchor constraintEqualToAnchor:icon.bottomAnchor constant:14.0],
        [card.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [card.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [card.heightAnchor constraintEqualToConstant:74.0],
        [todayLabel.topAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [todayLabel.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:16.0],
        [totalLabel.topAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [totalLabel.trailingAnchor constraintEqualToAnchor:card.trailingAnchor constant:-16.0],
        [todayCaption.topAnchor constraintEqualToAnchor:todayLabel.bottomAnchor constant:2.0],
        [todayCaption.centerXAnchor constraintEqualToAnchor:todayLabel.centerXAnchor],
        [totalCaption.topAnchor constraintEqualToAnchor:totalLabel.bottomAnchor constant:2.0],
        [totalCaption.centerXAnchor constraintEqualToAnchor:totalLabel.centerXAnchor],
        [divider.centerXAnchor constraintEqualToAnchor:card.centerXAnchor],
        [divider.topAnchor constraintEqualToAnchor:card.topAnchor constant:10.0],
        [divider.widthAnchor constraintEqualToConstant:1.0],
        [divider.heightAnchor constraintEqualToConstant:54.0],
        [buttonBar.topAnchor constraintEqualToAnchor:card.bottomAnchor constant:12.0],
        [buttonBar.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [buttonBar.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [buttonBar.heightAnchor constraintEqualToConstant:44.0],
        [table.topAnchor constraintEqualToAnchor:buttonBar.bottomAnchor constant:12.0],
        [table.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [table.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [table.bottomAnchor constraintEqualToAnchor:[safe bottomAnchor] constant:-16.0],
    ]];
    CGFloat w = ([[UIScreen mainScreen] bounds].size.width - 44.0) / (CGFloat)buttons.count;
    for (NSUInteger i = 0; i < buttons.count; i++) {
        UIButton *b = buttons[i];
        [b.topAnchor constraintEqualToAnchor:buttonBar.topAnchor].active = YES;
        [b.bottomAnchor constraintEqualToAnchor:buttonBar.bottomAnchor].active = YES;
        [b.widthAnchor constraintEqualToConstant:w].active = YES;
        [b.leadingAnchor constraintEqualToAnchor:buttonBar.leadingAnchor
                                       constant:(CGFloat)i * (w + 4.0)].active = YES;
    }

    [self refreshData];
    [self setTimer:[NSTimer scheduledTimerWithTimeInterval:1.0 target:self
                                                  selector:@selector(refreshData)
                                                  userInfo:nil repeats:YES]];
}""", K("-", "AntForestHomePanel", "viewDidLoad"))


# ---------------------------------------------------------------------------
# AntForestTaskListPanel (7)
# ---------------------------------------------------------------------------
add(TASK, "-", "badgeTextForLevel:", r"""- (id)badgeTextForLevel:(NSInteger)a0 {
    // AFP33 M | -[AntForestTaskListPanel badgeTextForLevel:] | evidence: .../badgeTextForLevel_.c
    // 原文: 0..4 分别返回 __cfstring 0x126cd8/0x126cf8/0x126d18/0x126d38/0x126d58。
    switch (a0) {
        case 0: return $k0;
        case 1: return $k1;
        case 2: return $k2;
        case 3: return $k3;
        default: return $k4;
    }
}""", K("-", "AntForestTaskListPanel", "badgeTextForLevel:"))

add(TASK, "-", "badgeColorForLevel:", r"""- (id)badgeColorForLevel:(NSInteger)a0 {
    // AFP33 M | -[AntForestTaskListPanel badgeColorForLevel:] | evidence: .../badgeColorForLevel_.c
    // 原文: 5 档颜色；0/1/2/4 为 __const 段 double 组合，3 为 systemGrayColor。
    switch (a0) {
        case 0: return [UIColor colorWithRed:0.0 green:0.20 blue:0.85 alpha:1.0];
        case 1: return [UIColor colorWithRed:0.10 green:0.85 blue:0.30 alpha:1.0];
        case 2: return [UIColor colorWithRed:0.85 green:0.55 blue:0.10 alpha:1.0];
        case 3: return [UIColor systemGrayColor];
        default: return [UIColor colorWithRed:0.70 green:0.30 blue:0.25 alpha:1.0];
    }
}""")

add(TASK, "-", "tableView:numberOfRowsInSection:", r"""- (NSInteger)tableView:(id)a0 numberOfRowsInSection:(NSInteger)a1 {
    // AFP33 M | -[AntForestTaskListPanel tableView:numberOfRowsInSection:] | evidence: .../tableView_numberOfRowsInSection_.c
    // 原文: section 越界 -> 0；否则 levels[section].count。
    NSArray *levels = (NSArray *)[self levels];
    if (a1 < 0 || a1 >= (NSInteger)levels.count) return 0;
    return [(NSArray *)levels[a1] count];
}""")

add(TASK, "-", "tableView:titleForHeaderInSection:", r"""- (id)tableView:(id)a0 titleForHeaderInSection:(NSInteger)a1 {
    // AFP33 M | -[AntForestTaskListPanel tableView:titleForHeaderInSection:] | evidence: .../tableView_titleForHeaderInSection_.c
    // 原文: section 越界 -> nil；否则 "%@ · %lu 项"（levelTitles[section] + levels[section].count）。
    NSArray *levels = (NSArray *)[self levels];
    NSArray *titles = (NSArray *)[self levelTitles];
    if (a1 < 0 || a1 >= (NSInteger)levels.count) return nil;
    return [NSString stringWithFormat:$k0,
            (a1 < (NSInteger)titles.count ? titles[a1] : @"-"),
            (unsigned long)[(NSArray *)levels[a1] count]];
}""", K("-", "AntForestTaskListPanel", "tableView:titleForHeaderInSection:"))

add(TASK, "-", "toggleTask:", r"""- (id)toggleTask:(id)a0 {
    // AFP33 M | -[AntForestTaskListPanel toggleTask:] | evidence: .../toggleTask_.c
    // 原文: tag/1000 = section，tag%1000 = row；取该行第 3 列开关键（末列），
    //       写 NSUserDefaults 与 Manager KVC，再 recordStage("设置 · %@ %@")。
    NSInteger tag = [(UISwitch *)a0 tag];
    NSInteger sec = tag / 1000, row = tag % 1000;
    NSArray *levels = (NSArray *)[self levels];
    if (sec < 0 || sec >= (NSInteger)levels.count) return nil;
    NSArray *items = (NSArray *)levels[sec];
    if (row < 0 || row >= (NSInteger)items.count) return nil;
    NSArray *entry = [items[row] isKindOfClass:[NSArray class]] ? items[row] : nil;
    if (!entry.count) return nil;
    NSString *key = [entry lastObject];
    if (![key isKindOfClass:[NSString class]] || key.length == 0) return nil;
    BOOL on = [(UISwitch *)a0 isOn];
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
    AntForestManager *m = [AntForestManager sharedInstance];
    [m setValue:@(on) forKey:key];
    [m recordStage:[NSString stringWithFormat:$k2,
                    ([entry[0] isKindOfClass:[NSString class]] ? entry[0] : key),
                    on ? $k1 : $k0]];
    return nil;
}""", K("-", "AntForestTaskListPanel", "toggleTask:"))

add(TASK, "-", "viewDidLoad", r"""- (void)viewDidLoad {
    // AFP33 M | -[AntForestTaskListPanel viewDidLoad] | evidence: objc-methods/AntForestTaskListPanel/viewDidLoad.c
    // 原文: super -> title -> systemGroupedBackgroundColor -> 返回按钮 ->
    //       levels(5 个常量数组)/levelTitles(0x138d70) -> UITableView grouped -> dataSource/delegate。
    [super viewDidLoad];
    self.title = $k0;
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    self.navigationItem.leftBarButtonItem =
        [[UIBarButtonItem alloc] initWithTitle:$k1 style:UIBarButtonItemStylePlain
                                        target:self action:@selector(close)];
    [self setLevels:AFP33TaskLevels()];
    [self setLevelTitles:AFP33LevelTitles()];
    UITableView *t = [[UITableView alloc] initWithFrame:self.view.bounds
                                                   style:UITableViewStyleGrouped];
    t.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    t.dataSource = (id<UITableViewDataSource>)self;
    t.delegate = (id<UITableViewDelegate>)self;
    t.backgroundColor = [UIColor clearColor];
    [self.view addSubview:t];
    [self setTableView:t];
}""", K("-", "AntForestTaskListPanel", "viewDidLoad"))

add(TASK, "-", "tableView:cellForRowAtIndexPath:", r"""- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestTaskListPanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: 复用 cell(subtitle) -> levels[section][row] 的标题/描述/开关键 ->
    //       徽章文本与颜色 -> 有开关键时挂 UISwitch(tag=section*1000+row) 并绑定 toggleTask:。
    static NSString *cid = @"AFP33TaskCell";
    NSInteger sec = [(NSIndexPath *)a1 section], row = [(NSIndexPath *)a1 row];
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle
                                             reuseIdentifier:cid];
    NSArray *levels = (NSArray *)[self levels];
    NSArray *entry = (sec >= 0 && sec < (NSInteger)levels.count &&
                      row >= 0 && row < (NSInteger)[levels[sec] count])
                     ? levels[sec][row] : nil;
    NSString *title = ([entry count] > 0 && [entry[0] isKindOfClass:[NSString class]]) ? entry[0] : @"";
    NSString *desc  = ([entry count] > 1 && [entry[1] isKindOfClass:[NSString class]]) ? entry[1] : @"";
    NSString *key   = ([entry count] > 2 && [[entry lastObject] isKindOfClass:[NSString class]])
                      ? [entry lastObject] : @"";
    cell.textLabel.text = title;
    cell.detailTextLabel.text = desc;
    cell.detailTextLabel.numberOfLines = 2;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;

    NSInteger level = MIN(MAX(sec, 0), 4);
    UILabel *badge = [[UILabel alloc] init];
    badge.text = [self badgeTextForLevel:level];
    badge.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
    badge.textColor = [self badgeColorForLevel:level];
    [badge sizeToFit];
    cell.accessoryView = badge;

    if (key.length) {
        UISwitch *sw = [[UISwitch alloc] init];
        sw.on = [[NSUserDefaults standardUserDefaults] boolForKey:key];
        sw.tag = sec * 1000 + row;
        [sw addTarget:self action:@selector(toggleTask:)
            forControlEvents:UIControlEventValueChanged];
        UIView *holder = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 82, 32)];
        [holder addSubview:badge];
        [holder addSubview:sw];
        sw.frame = CGRectMake(36, 0, 46, 32);
        cell.accessoryView = holder;
    }
    return cell;
}""")


# ---------------------------------------------------------------------------
# AntForestGoddessSettingsPanel (4)
# ---------------------------------------------------------------------------
add(GSET, "-", "toggleSwitch:", r"""- (id)toggleSwitch:(id)a0 {
    // AFP33 M | -[AntForestGoddessSettingsPanel toggleSwitch:] | evidence: .../toggleSwitch_.c
    // 原文: objc_getAssociatedObject(switch, _cmd) 取开关键 -> NSUserDefaults + Manager KVC
    //       -> recordStage("设置 · %@ %@")。
    NSString *key = objc_getAssociatedObject(a0, @selector(toggleSwitch:));
    if (![key isKindOfClass:[NSString class]] || key.length == 0) return nil;
    BOOL on = [(UISwitch *)a0 isOn];
    [[NSUserDefaults standardUserDefaults] setBool:on forKey:key];
    AntForestManager *m = [AntForestManager sharedInstance];
    [m setValue:@(on) forKey:key];
    [m recordStage:[NSString stringWithFormat:$k2, key, on ? $k1 : $k0]];
    return nil;
}""", K("-", "AntForestGoddessSettingsPanel", "toggleSwitch:"))

add(GSET, "-", "tableView:didSelectRowAtIndexPath:", r"""- (id)tableView:(id)a0 didSelectRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestGoddessSettingsPanel tableView:didSelectRowAtIndexPath:] | evidence: .../tableView_didSelectRowAtIndexPath_.c
    // 原文: sections[section][@"items"][row][2] 以 "ACTION:" 开头时取 substringFromIndex:7，
    //       NSSelectorFromString -> respondsToSelector -> 调用，然后取消选中。
    NSInteger sec = [(NSIndexPath *)a1 section], row = [(NSIndexPath *)a1 row];
    NSArray *sections = (NSArray *)[self sections];
    if (sec < 0 || sec >= (NSInteger)sections.count) return nil;
    NSArray *items = (NSArray *)sections[sec][$k0];
    if (row < 0 || row >= (NSInteger)items.count) return nil;
    NSArray *entry = [items[row] isKindOfClass:[NSArray class]] ? items[row] : nil;
    if (entry.count < 3) return nil;
    NSString *action = [entry[2] isKindOfClass:[NSString class]] ? entry[2] : @"";
    if ([action hasPrefix:$k1]) {
        SEL sel = NSSelectorFromString([action substringFromIndex:7]);
        if ([self respondsToSelector:sel]) {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"
            [self performSelector:sel];
#pragma clang diagnostic pop
        }
        [(UITableView *)a0 deselectRowAtIndexPath:a1 animated:YES];
    }
    return nil;
}""", K("-", "AntForestGoddessSettingsPanel", "tableView:didSelectRowAtIndexPath:"))

add(GSET, "-", "viewDidLoad", r"""- (void)viewDidLoad {
    // AFP33 M | -[AntForestGoddessSettingsPanel viewDidLoad] | evidence: objc-methods/AntForestGoddessSettingsPanel/viewDidLoad.c
    // 原文: super -> title/背景 -> 返回按钮(goddessClose) -> setSections(0x139148 常量字典数组)
    //       -> UITableView grouped + dataSource/delegate。sections 由 AFP33Support.h 精确还原。
    [super viewDidLoad];
    self.title = $k0;
    self.view.backgroundColor = [UIColor systemGroupedBackgroundColor];
    self.navigationItem.leftBarButtonItem =
        [[UIBarButtonItem alloc] initWithTitle:$k1 style:UIBarButtonItemStylePlain
                                        target:self action:@selector(goddessClose)];
    [self setSections:AFP33SettingsSections()];
    UITableView *t = [[UITableView alloc] initWithFrame:self.view.bounds
                                                   style:UITableViewStyleGrouped];
    [self setTable:t];
    t.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    t.dataSource = (id<UITableViewDataSource>)self;
    t.delegate = (id<UITableViewDelegate>)self;
    [self.view addSubview:t];
}""", K("-", "AntForestGoddessSettingsPanel", "viewDidLoad"))

add(GSET, "-", "tableView:cellForRowAtIndexPath:", r"""- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestGoddessSettingsPanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: subtitle cell；3 列数据[标题/描述/键]；键以 ACTION: 开头 -> disclosure，
    //       空键 -> "待接入" 标签，否则 -> UISwitch(关联键, 绑定 toggleSwitch:)。
    static NSString *cid = @"AFP33SettingCell";
    NSInteger sec = [(NSIndexPath *)a1 section], row = [(NSIndexPath *)a1 row];
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle
                                             reuseIdentifier:cid];
    NSArray *sections = (NSArray *)[self sections];
    NSArray *items = (sec >= 0 && sec < (NSInteger)sections.count)
                     ? (NSArray *)sections[sec][$k0] : nil;
    NSArray *entry = (row >= 0 && row < (NSInteger)items.count &&
                      [items[row] isKindOfClass:[NSArray class]]) ? items[row] : nil;
    NSString *title = (entry.count > 0 && [entry[0] isKindOfClass:[NSString class]]) ? entry[0] : @"";
    NSString *desc  = (entry.count > 1 && [entry[1] isKindOfClass:[NSString class]]) ? entry[1] : @"";
    NSString *key   = (entry.count > 2 && [entry[2] isKindOfClass:[NSString class]]) ? entry[2] : @"";
    cell.textLabel.text = title;
    cell.textLabel.font = [UIFont systemFontOfSize:15.0 weight:UIFontWeightSemibold];
    cell.detailTextLabel.text = desc;
    cell.detailTextLabel.font = [UIFont systemFontOfSize:11.0];
    cell.detailTextLabel.numberOfLines = 2;
    cell.detailTextLabel.textColor = [UIColor secondaryLabelColor];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.accessoryView = nil;
    cell.accessoryType = UITableViewCellAccessoryNone;
    if ([key hasPrefix:$k1]) {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        cell.textLabel.textColor = [UIColor labelColor];
    } else if (key.length == 0) {
        UILabel *l = [[UILabel alloc] init];
        l.text = $k2;
        l.font = [UIFont systemFontOfSize:11.0];
        l.textColor = [UIColor tertiaryLabelColor];
        [l sizeToFit];
        cell.accessoryView = l;
        cell.textLabel.textColor = [UIColor secondaryLabelColor];
    } else {
        UISwitch *sw = [[UISwitch alloc] init];
        sw.on = [[NSUserDefaults standardUserDefaults] boolForKey:key];
        objc_setAssociatedObject(sw, @selector(toggleSwitch:), key,
                                 OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [sw addTarget:self action:@selector(toggleSwitch:)
            forControlEvents:UIControlEventValueChanged];
        cell.accessoryView = sw;
        cell.textLabel.textColor = [UIColor labelColor];
    }
    return cell;
}""", K("-", "AntForestGoddessSettingsPanel", "tableView:cellForRowAtIndexPath:"))


# ---------------------------------------------------------------------------
# AntForestGoddessPanel (8)
# ---------------------------------------------------------------------------
add(GOD, "-", "tapLogButton:", r"""- (id)tapLogButton:(id)a0 {
    // AFP33 M | -[AntForestGoddessPanel tapLogButton:] | evidence: objc-methods/AntForestGoddessPanel/tapLogButton_.c
    // 原文: setLogCategory(tag) -> applyButtonHighlight -> refreshData -> Toast(1.2s, bottom)。
    NSInteger tag = [(UIButton *)a0 tag];
    [self setLogCategory:@(MIN(MAX(tag, 0), 3))];
    [self applyButtonHighlight];
    [self refreshData];
    NSArray *names = AFP33LogCategoryNames();
    NSString *name = (tag >= 0 && tag < (NSInteger)names.count) ? names[tag] : (NSString *)names.lastObject;
    [self.view makeToast:[NSString stringWithFormat:$k0, name]
                duration:1.2 position:CSToastPositionBottom];
    return nil;
}""", K("-", "AntForestGoddessPanel", "tapLogButton:"))

add(GOD, "-", "confirmClearLogs", r"""- (id)confirmClearLogs {
    // AFP33 M | -[AntForestGoddessPanel confirmClearLogs] | evidence: .../confirmClearLogs.c
    // 原文: UIAlertController(清空日志, 说明) + 取消 + 清空(destructive, block_invoke)
    //       block 内清空 logRecord 并写一条带版本与时间的分隔行。
    UIAlertController *alert =
        [UIAlertController alertControllerWithTitle:$k0 message:$k1
                                     preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:$k2 style:UIAlertActionStyleCancel
                                            handler:nil]];
    __weak typeof(self) weakSelf = self;
    [alert addAction:[UIAlertAction actionWithTitle:$k3 style:UIAlertActionStyleDestructive
                                            handler:^(__unused UIAlertAction *a) {
        AntForestManager *m = [AntForestManager sharedInstance];
        NSDateFormatter *f = [[NSDateFormatter alloc] init];
        f.dateFormat = $k5;
        NSString *stamp = [f stringFromDate:[NSDate date]];
        NSString *ver = [[[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"] description] ?: @"-";
        NSString *line = [NSString stringWithFormat:$k6, [ver UTF8String], stamp];
        NSMutableArray *rec = (NSMutableArray *)[m logRecord];
        [rec removeAllObjects];
        [rec addObject:line];
        [weakSelf refreshData];
    }]];
    [self presentViewController:alert animated:YES completion:nil];
    return nil;
}""", K("-", "AntForestGoddessPanel", "confirmClearLogs"))

add(GOD, "-", "viewDidLayoutSubviews", r"""- (void)viewDidLayoutSubviews {
    // AFP33 M | -[AntForestGoddessPanel viewDidLayoutSubviews] | evidence: .../viewDidLayoutSubviews.c
    // 原文: super -> 枚举 self.view.subviews -> 枚举 view.layer.sublayers ->
    //       CAGradientLayer 的 frame 跟随该 view 的 bounds（旋转/尺寸变化时刷新渐变）。
    [super viewDidLayoutSubviews];
    for (UIView *v in self.view.subviews) {
        for (CALayer *layer in v.layer.sublayers) {
            if ([layer isKindOfClass:[CAGradientLayer class]]) {
                layer.frame = v.bounds;
            }
        }
    }
}""")

add(GOD, "-", "applyButtonHighlight", r"""- (id)applyButtonHighlight {
    // AFP33 M | -[AntForestGoddessPanel applyButtonHighlight] | evidence: .../applyButtonHighlight.c
    // 原文: 遍历 buttons；tag == logCategory 的按钮用强调色背景 + 阴影，其余白底；
    //       按钮内 UIStackView 的 UILabel/UIImageView 同步换文字色/tintColor。
    NSInteger current = [(NSNumber *)[self logCategory] integerValue];
    UIColor *accent = [UIColor colorWithRed:0.10 green:0.45 blue:0.24 alpha:1.0];
    UIColor *muted = [UIColor colorWithRed:0.45 green:0.55 blue:0.48 alpha:1.0];
    for (UIView *b in (NSArray *)[self buttons]) {
        BOOL active = (b.tag == current);
        b.backgroundColor = active ? accent : [UIColor whiteColor];
        b.layer.shadowOpacity = active ? 0.35 : 0.0;
        for (UIView *sub in b.subviews) {
            if (![sub isKindOfClass:[UIStackView class]]) continue;
            for (UIView *item in [(UIStackView *)sub arrangedSubviews]) {
                if ([item isKindOfClass:[UILabel class]]) {
                    ((UILabel *)item).textColor = active ? [UIColor whiteColor] : muted;
                } else if ([item isKindOfClass:[UIImageView class]]) {
                    item.tintColor = active ? [UIColor whiteColor] : accent;
                }
            }
        }
    }
    return nil;
}""")

add(GOD, "-", "classifyLog:", r"""- (id)classifyLog:(id)a0 {
    // AFP33 M | -[AntForestGoddessPanel classifyLog:] | evidence: objc-methods/AntForestGoddessPanel/classifyLog_.c
    // 原文: 空串 -> 3；依次匹配 4 组关键词常量数组
    //       0x138e30(扩展)->3 / 0x138e48(农场)->2 / 0x138e60(庄园)->1 / 0x138e78(森林)->0
    //       全不命中 -> 3（全部）。
    NSString *line = [a0 isKindOfClass:[NSString class]] ? a0 : @"";
    if (line.length == 0) return @3;
    NSArray *groups = @[AFP33ExtKeywords(), AFP33FarmKeywords(),
                        AFP33ManorKeywords(), AFP33ForestKeywords()];
    NSArray *levels = @[@3, @2, @1, @0];
    for (NSUInteger g = 0; g < groups.count; g++) {
        for (NSString *kw in (NSArray *)groups[g]) {
            if ([kw isKindOfClass:[NSString class]] && kw.length &&
                [line containsString:kw]) return levels[g];
        }
    }
    return @3;
}""")

add(GOD, "-", "refreshData", r"""- (id)refreshData {
    // AFP33 M | -[AntForestGoddessPanel refreshData] | evidence: objc-methods/AntForestGoddessPanel/refreshData.c
    // 原文: 从 logRecord 末尾取最多 200 行，按 logCategory(3=全部) 用 classifyLog: 过滤，
    //       最多保留 80 条；拼 statLabel 富文本（今日 g + 累计/森林/庄园/农场/全部计数），
    //       空列表时按分类设置 emptyLabel 文案；首行未变则跳过 reloadData。
    AntForestManager *m = [AntForestManager sharedInstance];
    NSArray *record = (NSArray *)[m logRecord];
    NSUInteger total = record.count;
    NSUInteger window = MIN(total, (NSUInteger)200);
    NSInteger cat = [(NSNumber *)[self logCategory] integerValue];
    NSString *previousFirst = [(NSArray *)[self logs] firstObject];
    NSMutableArray *filtered = [NSMutableArray array];
    for (NSUInteger i = total; i > total - window; i--) {
        id line = record[i - 1];
        if (![line isKindOfClass:[NSString class]]) continue;
        if (cat != 3 && [[self classifyLog:line] integerValue] != cat) continue;
        if (filtered.count >= 80) break;
        [filtered addObject:line];
    }
    if (cat != 3 && filtered.count < 5 && total > window) {
        for (NSUInteger i = total - window; i > 0; i--) {
            id line = record[i - 1];
            if (![line isKindOfClass:[NSString class]]) continue;
            if ([[self classifyLog:line] integerValue] != cat) continue;
            if (filtered.count >= 80) break;
            [filtered addObject:line];
        }
    }
    NSUInteger before = [(NSArray *)[self logs] count];
    [self setLogs:filtered];

    NSMutableAttributedString *stat = [[NSMutableAttributedString alloc]
        initWithString:[NSString stringWithFormat:$k0, (long)[m todayCollectedEnergy]]
            attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:34.0 weight:UIFontWeightBold],
                         NSForegroundColorAttributeName: [UIColor blackColor]}];
    [stat appendAttributedString:[[NSAttributedString alloc] initWithString:$k1
        attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:13.0],
                     NSForegroundColorAttributeName: [UIColor grayColor]}]];
    long fc = 0, mc = 0, gc = 0, all = 0;
    for (NSString *line in record) {
        if (![line isKindOfClass:[NSString class]]) continue;
        NSInteger c = [[self classifyLog:line] integerValue];
        all++;
        if (c == 0) fc++; else if (c == 1) mc++; else if (c == 2) gc++;
    }
    [stat appendAttributedString:[[NSAttributedString alloc]
        initWithString:[NSString stringWithFormat:$k2,
                        (long)[m totalCollectedEnergy], fc, mc, gc, all]
            attributes:@{NSFontAttributeName: [UIFont systemFontOfSize:12.0],
                         NSForegroundColorAttributeName: [UIColor grayColor]}]];
    [(UILabel *)[self statLabel] setAttributedText:stat];

    UILabel *empty = (UILabel *)[self emptyLabel];
    empty.hidden = (filtered.count != 0);
    if (filtered.count == 0) {
        if (cat == 1) empty.text = $k3;
        else if (cat == 2) empty.text = $k4;
        else if (cat == 0) empty.text = $k5;
        else empty.text = $k6;
    }
    if (before != filtered.count ||
        ![[filtered firstObject] isEqualToString:previousFirst ?: @""]) {
        [(UITableView *)[self logTable] reloadData];
    }
    return nil;
}""", K("-", "AntForestGoddessPanel", "refreshData"))

add(GOD, "-", "tableView:cellForRowAtIndexPath:", r"""- (id)tableView:(id)a0 cellForRowAtIndexPath:(id)a1 {
    // AFP33 M | -[AntForestGoddessPanel tableView:cellForRowAtIndexPath:] | evidence: .../tableView_cellForRowAtIndexPath_.c
    // 原文: 复用 cell -> 两个 UILabel(tag 1001 首行 / 1002 正文) + 7 条约束；
    //       用日志里的第一个 \n 拆成标题行与正文行。
    static NSString *cid = @"AFP33GoddessLogCell";
    UITableViewCell *cell = [(UITableView *)a0 dequeueReusableCellWithIdentifier:cid];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault
                                      reuseIdentifier:cid];
        cell.selectionStyle = UITableViewCellSelectionStyleNone;
        cell.backgroundColor = [UIColor clearColor];
        UILabel *head = [[UILabel alloc] init];
        head.tag = 1001;
        head.font = [UIFont fontWithName:$k0 size:10.0] ?: [UIFont systemFontOfSize:10.0];
        head.textColor = [UIColor colorWithWhite:1.0 alpha:0.65];
        head.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:head];
        UILabel *body = [[UILabel alloc] init];
        body.tag = 1002;
        body.font = [UIFont systemFontOfSize:13.0];
        body.textColor = [UIColor whiteColor];
        body.numberOfLines = 3;
        body.translatesAutoresizingMaskIntoConstraints = NO;
        [cell.contentView addSubview:body];
        [NSLayoutConstraint activateConstraints:@[
            [head.leadingAnchor constraintEqualToAnchor:cell.contentView.leadingAnchor constant:4.0],
            [head.topAnchor constraintEqualToAnchor:cell.contentView.topAnchor constant:8.0],
            [head.trailingAnchor constraintEqualToAnchor:cell.contentView.trailingAnchor constant:-4.0],
            [body.leadingAnchor constraintEqualToAnchor:head.leadingAnchor],
            [body.trailingAnchor constraintEqualToAnchor:head.trailingAnchor],
            [body.topAnchor constraintEqualToAnchor:head.bottomAnchor constant:2.0],
            [body.bottomAnchor constraintEqualToAnchor:cell.contentView.bottomAnchor constant:-16.0],
        ]];
    }
    NSArray *logs = (NSArray *)[self logs];
    NSInteger row = [(NSIndexPath *)a1 row];
    NSString *text = (row >= 0 && row < (NSInteger)logs.count &&
                      [logs[row] isKindOfClass:[NSString class]]) ? logs[row] : @"";
    NSRange nl = [text rangeOfString:$k1];
    NSString *headText = (nl.location == NSNotFound) ? @"" : [text substringToIndex:nl.location];
    NSString *bodyText = (nl.location == NSNotFound) ? text
                        : [text substringFromIndex:nl.location + nl.length];
    [(UILabel *)[cell.contentView viewWithTag:1001] setText:headText];
    [(UILabel *)[cell.contentView viewWithTag:1002] setText:bodyText];
    return cell;
}""", K("-", "AntForestGoddessPanel", "tableView:cellForRowAtIndexPath:"))

add(GOD, "-", "viewDidLoad", r"""- (void)viewDidLoad {
    // AFP33 M | -[AntForestGoddessPanel viewDidLoad] | evidence: objc-methods/AntForestGoddessPanel/viewDidLoad.c
    // 694 行伪码中大量是渐变/约束/ARC 展开；此处按语义还原：渐变背景 -> 头部
    // (标题/清空/设置/关闭) -> 统计标签 -> 4 个分类按钮(0x138e00/0x138e18) ->
    // 列表标题 + emptyLabel + logTable -> refreshData -> 1 秒定时器。
    [super viewDidLoad];
    UIView *root = self.view;
    CAGradientLayer *grad = [CAGradientLayer layer];
    grad.frame = [UIScreen mainScreen].bounds;
    grad.colors = @[(id)[UIColor colorWithRed:0.06 green:0.22 blue:0.14 alpha:1.0].CGColor,
                    (id)[UIColor colorWithRed:0.02 green:0.09 blue:0.06 alpha:1.0].CGColor];
    grad.startPoint = CGPointMake(0, 0);
    grad.endPoint = CGPointMake(1, 1);
    UIView *backdrop = [[UIView alloc] initWithFrame:root.bounds];
    backdrop.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [backdrop.layer addSublayer:grad];
    [root addSubview:backdrop];

    UILabel *title = [[UILabel alloc] init];
    // Evidence __cfstring is @"支付宝小助手 %s" (a %s format, hence UTF8String).
    // Product identity override: this rebuild ships as alipayHelp 3.5.0.
    title.text = [NSString stringWithFormat:@"alipayHelp %s", [@"3.5.0" UTF8String]];
    title.font = [UIFont systemFontOfSize:20.0 weight:UIFontWeightBold];
    title.textColor = [UIColor whiteColor];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:title];

    NSArray *icons = @[$k1, $k2, $k3];
    NSArray *actions = @[@"confirmClearLogs", @"openSettings", @"closeSelf"];
    NSMutableArray *topButtons = [NSMutableArray array];
    for (NSUInteger i = 0; i < icons.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        [b setImage:[UIImage systemImageNamed:icons[i]] forState:UIControlStateNormal];
        b.tintColor = [UIColor whiteColor];
        b.translatesAutoresizingMaskIntoConstraints = NO;
        [b addTarget:self action:NSSelectorFromString(actions[i])
            forControlEvents:UIControlEventTouchUpInside];
        [backdrop addSubview:b];
        [topButtons addObject:b];
    }

    UILabel *stat = [[UILabel alloc] init];
    stat.numberOfLines = 2;
    stat.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:stat];
    [self setStatLabel:stat];

    NSArray *tabTitles = AFP33GoddessTabTitles();
    NSArray *tabIcons = AFP33GoddessTabIcons();
    NSMutableArray *buttons = [NSMutableArray array];
    for (NSUInteger i = 0; i < tabTitles.count; i++) {
        UIButton *b = [UIButton buttonWithType:UIButtonTypeSystem];
        b.tag = (NSInteger)i;
        b.layer.cornerRadius = 12.0;
        b.translatesAutoresizingMaskIntoConstraints = NO;
        UIStackView *stack = [[UIStackView alloc] init];
        stack.axis = UILayoutConstraintAxisVertical;
        stack.alignment = UIStackViewAlignmentCenter;
        stack.spacing = 2.0;
        stack.userInteractionEnabled = NO;
        UIImageView *iv = [[UIImageView alloc] initWithImage:
            [UIImage systemImageNamed:(i < tabIcons.count ? tabIcons[i] : @"list.bullet")]];
        UILabel *lab = [[UILabel alloc] init];
        lab.text = tabTitles[i];
        lab.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
        [stack addArrangedSubview:iv];
        [stack addArrangedSubview:lab];
        stack.translatesAutoresizingMaskIntoConstraints = NO;
        [b addSubview:stack];
        [NSLayoutConstraint activateConstraints:@[
            [stack.centerXAnchor constraintEqualToAnchor:b.centerXAnchor],
            [stack.centerYAnchor constraintEqualToAnchor:b.centerYAnchor],
        ]];
        [b addTarget:self action:@selector(tapLogButton:)
            forControlEvents:UIControlEventTouchUpInside];
        [backdrop addSubview:b];
        [buttons addObject:b];
    }
    [self setButtons:buttons];
    [self setLogCategory:@3];

    UILabel *listTitle = [[UILabel alloc] init];
    listTitle.text = @"运行记录";
    listTitle.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightSemibold];
    listTitle.textColor = [UIColor colorWithWhite:1.0 alpha:0.85];
    listTitle.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:listTitle];
    [self setListTitleLabel:listTitle];

    UILabel *empty = [[UILabel alloc] init];
    empty.numberOfLines = 0;
    empty.textAlignment = NSTextAlignmentCenter;
    empty.font = [UIFont systemFontOfSize:12.0];
    empty.textColor = [UIColor colorWithWhite:1.0 alpha:0.6];
    empty.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:empty];
    [self setEmptyLabel:empty];

    UITableView *table = [[UITableView alloc] initWithFrame:CGRectZero
                                                      style:UITableViewStylePlain];
    table.dataSource = (id<UITableViewDataSource>)self;
    table.delegate = (id<UITableViewDelegate>)self;
    table.backgroundColor = [UIColor clearColor];
    table.separatorStyle = UITableViewCellSeparatorStyleNone;
    table.rowHeight = UITableViewAutomaticDimension;
    table.translatesAutoresizingMaskIntoConstraints = NO;
    [backdrop addSubview:table];
    [self setLogTable:table];
    [self setLogs:[NSMutableArray array]];

    id safe = backdrop.safeAreaLayoutGuide;
    // Typed locals: a cast receiver followed by a bare property name would be
    // parsed as one message with a colon-less first selector component.
    UIView *topBtn0 = (UIView *)topButtons[0];
    UIView *topBtn1 = (UIView *)topButtons[1];
    UIView *topBtn2 = (UIView *)topButtons[2];
    UIView *firstTab = buttons.count ? (UIView *)buttons[0] : nil;
    [NSLayoutConstraint activateConstraints:@[
        [title.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [title.topAnchor constraintEqualToAnchor:[safe topAnchor] constant:12.0],
        [topBtn0.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [topBtn0.centerYAnchor constraintEqualToAnchor:title.centerYAnchor],
        [topBtn1.trailingAnchor constraintEqualToAnchor:topBtn0.leadingAnchor constant:-12.0],
        [topBtn1.centerYAnchor constraintEqualToAnchor:title.centerYAnchor],
        [topBtn2.trailingAnchor constraintEqualToAnchor:topBtn1.leadingAnchor constant:-12.0],
        [topBtn2.centerYAnchor constraintEqualToAnchor:title.centerYAnchor],
        [stat.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:14.0],
        [stat.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [stat.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [listTitle.topAnchor constraintEqualToAnchor:firstTab.bottomAnchor constant:14.0],
        [listTitle.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [table.topAnchor constraintEqualToAnchor:listTitle.bottomAnchor constant:6.0],
        [table.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor] constant:16.0],
        [table.trailingAnchor constraintEqualToAnchor:[safe trailingAnchor] constant:-16.0],
        [table.bottomAnchor constraintEqualToAnchor:[safe bottomAnchor] constant:-12.0],
        [empty.centerXAnchor constraintEqualToAnchor:table.centerXAnchor],
        [empty.centerYAnchor constraintEqualToAnchor:table.centerYAnchor],
        [empty.widthAnchor constraintEqualToAnchor:table.widthAnchor multiplier:0.86],
    ]];
    CGFloat bw = ([[UIScreen mainScreen] bounds].size.width - 40.0) / (CGFloat)buttons.count;
    for (NSUInteger i = 0; i < buttons.count; i++) {
        UIButton *b = buttons[i];
        [b.topAnchor constraintEqualToAnchor:stat.bottomAnchor constant:12.0].active = YES;
        [b.heightAnchor constraintEqualToConstant:56.0].active = YES;
        [b.widthAnchor constraintEqualToConstant:bw - 6.0].active = YES;
        [b.leadingAnchor constraintEqualToAnchor:[safe leadingAnchor]
                                        constant:16.0 + (CGFloat)i * bw].active = YES;
    }

    [self applyButtonHighlight];
    [self refreshData];
    [self setTimer:[NSTimer scheduledTimerWithTimeInterval:1.0 target:self
                                                  selector:@selector(refreshData)
                                                  userInfo:nil repeats:YES]];
}""", K("-", "AntForestGoddessPanel", "viewDidLoad"))


# AntForestManager's 23 queue entries live in a sibling module (the eight
# wrongly scoped stubs are dropped; three are re-added as real '+' methods).
from remaining_manager_bodies import register as _register_manager
_register_manager(add, drop, K)
