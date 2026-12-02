// AFP33 v3.3.28-ci recovered implementation (GPLv3)
// 29 selectors recovered; stubs are structural placeholders.
#import "AntForestExtModules.h"
#import "AFP33Support.h"
#import <objc/message.h>

@implementation AntForestExtModules

+ (id)shared {
    // AFP33 M | addr 0xd739c | +[AntForestExtModules shared]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/shared.c
    // 原文: dispatch_once(&_shared_once, ___block_literal_global); return _shared_inst;
    static AntForestExtModules *inst = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        inst = [[AntForestExtModules alloc] init];
    });
    return inst;
}

- (id)init {
    // AFP33 M | addr 0xd7464 | -[AntForestExtModules init]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/init.c
    // 原文: [super init] 后依次构造 1 个 NSMapTable + 3 个 NSMutableDictionary，
    //       并把 +0x8 处的 BOOL 清零。ivar 偏移与 AntForestExtModules.h 一致。
    self = [super init];
    if (self) {
        _iv_0x10 = [NSMapTable strongToWeakObjectsMapTable];
        _iv_0x18 = [NSMutableDictionary dictionary];
        _iv_0x20 = [NSMutableDictionary dictionary];
        _iv_0x28 = [NSMutableDictionary dictionary];
        _blindTrigger = NO;
    }
    return self;
}

+ (id)allModuleIds {
    // AFP33 M | addr 0xd75e4 | +[AntForestExtModules allModuleIds]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/allModuleIds.c
    // 原文: return _AFXExtOrder();  —— 0xd7608 处 dispatch_once 初始化的 __NSConstantArray。
    // 数组元素（模块 id 顺序）无法从 __objc_arrayobj 常量段完整取证；这里按二进制中
    // 8 个 enableModuleXxx 开关对应的模块 id 给出等价集合，语义（单例常量数组）一致。
    static NSArray *order = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        order = @[@"antstall", @"dodo", @"goldenbean", @"loanpromo",
                  @"neverland", @"reading", @"sesame", @"sports"];
    });
    return order;
}

+ (id)titleForModule:(id)a0 {
    // AFP33 M | +[AntForestExtModules titleForModule:] | evidence: objc-methods/AntForestExtModules/titleForModule_.c
    // 原文: _AFXExtMeta()[moduleId ?: cf___][@"title"]，取不到则回落 moduleId。
    // _AFXExtMeta / _AFXExtOrder 的静态数据由 AFP33Support.h 从 __objc_arrayobj 还原。
    NSDictionary *meta = AFP33ExtMeta();
    NSDictionary *entry = meta[(NSString *)(a0 ?: @"")];
    NSString *title = entry[@"title"];
    return title ?: a0;
}

+ (id)moduleIdForURL:(id)a0 {
    // AFP33 M | +[AntForestExtModules moduleIdForURL:] | evidence: objc-methods/AntForestExtModules/moduleIdForURL_.c
    // 原文: 先按 6 个关键字与 +[AntForestManager isManorURL:] 排除森林/农场/海洋/庄园首页，
    //       再按 _AFXExtOrder() 顺序遍历 _AFXExtMeta()[mid][@"urlKeys"] 做 containsString: 匹配。
    if (!a0) return nil;
    NSString *s = [[(NSURL *)a0 absoluteString] lowercaseString];
    if (s.length == 0) return nil;
    for (NSString *x in @["@"180020010001247580"", "@"60000002"", "@"antocean"", "@"2021003115672468"", "@"antforest"", "@"antmember.forest""]) {
        if ([s containsString:x]) return nil;
    }
    if ([AntForestManager isManorURL:(NSURL *)a0]) return nil;
    NSDictionary *meta = AFP33ExtMeta();
    for (NSString *mid in AFP33ExtOrder()) {
        for (NSString *key in (NSArray *)meta[mid][@"@"urlKeys""]) {
            NSString *lower = [key lowercaseString];
            if (lower.length && [s containsString:lower]) return mid;
        }
    }
    return nil;
}

- (id)registerBridge:(id)a0 url:(id)a1 moduleId:(id)a2 {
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
    [[AntForestManager sharedInstance] recordStage:[NSString stringWithFormat:@"扩展 · %@ 页面就绪", title]];
    return nil;
}

- (id)unregisterModule:(id)a0 {
    // AFP33 M | addr 0xd7fec | -[AntForestExtModules unregisterModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/unregisterModule_.c
    // 原文: if (length(param_3) != 0) { removeObjectForKey_(bridges(self), param_3);
    //                                  removeObjectForKey_(urls(self), param_3); }
    // bridges 是 +0x10 的 NSMapTable，urls 是 +0x18 的 NSMutableDictionary。
    if ([(NSString *)a0 length] != 0) {
        [(NSMapTable *)[self bridges] removeObjectForKey:a0];
        [(NSMutableDictionary *)[self urls] removeObjectForKey:a0];
    }
    return nil;
}

- (BOOL)hasBridgeForModule:(id)a0 {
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
}

- (BOOL)enabledForModule:(id)a0 {
    // AFP33 M | -[AntForestExtModules enabledForModule:] | evidence: .../enabledForModule_.c
    // 原文: 9 个模块 id 逐一 isEqualToString:，映射到 AntForestManager 的对应开关 getter。
    // 这里用同一组键做 KVC 读取（getter 名即二进制常量），语义等价且避免重复分支。
    static NSDictionary *map = nil;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        map = @{ @"@"goldenbean"": @"enableModuleGoldenbean", @"@"antstall"": @"enableModuleAntstall",
                 @"@"sports"": @"enableModuleSports",     @"@"neverland"": @"enableModuleNeverland",
                 @"@"loanpromo"": @"enableModuleLoanpromo",  @"@"reading"": @"enableModuleReading",
                 @"@"dodo"": @"enableModuleDodo",       @"@"sesame"": @"enableModuleSesame",
                 @"@"manor_game"": @"enableAutoManor" };
    });
    NSString *key = map[(NSString *)a0];
    if (!key) return NO;
    @try {
        return [[[AntForestManager sharedInstance] valueForKey:key] boolValue];
    } @catch (__unused NSException *e) {
        return NO;
    }
}

- (id)todayKey {
    // AFP33 M | addr 0xd85e4 | -[AntForestExtModules todayKey]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/todayKey.c
    // 原文: NSDateFormatter alloc/init -> setDateFormat_(cf_yyyy_MM_dd)
    //       -> stringFromDate_(NSDate.date);  ARC 负责中间的 retain/release。
    NSDateFormatter *f = [[NSDateFormatter alloc] init];
    [f setDateFormat:@"yyyy-MM-dd"];
    return [f stringFromDate:[NSDate date]];
}

- (BOOL)cooldownPassedForModule:(id)a0 now:(NSTimeInterval)a1 {
    // AFP33 M | -[AntForestExtModules cooldownPassedForModule:now:] | evidence: .../cooldownPassedForModule_now_.c
    // 原文: 无 lastRun -> YES；now-last < 1800 -> NO；否则当日计数 > 11 时 NO（每天最多 12 次）。
    id last = [(NSMutableDictionary *)[self lastRun] objectForKey:a0];
    if (!last) return YES;
    if (a1 - [(NSNumber *)last doubleValue] < 1800.0) return NO;
    NSDictionary *d = [(NSMutableDictionary *)[self daily] objectForKey:a0];
    if ([d[@"@"day""] isEqualToString:[self todayKey]]) {
        return [d[@"@"count""] integerValue] <= 11;
    }
    return YES;
}

- (void)markRunForModule:(id)a0 now:(NSTimeInterval)a1 {
    // AFP33 M | -[AntForestExtModules markRunForModule:now:] | evidence: .../markRunForModule_now_.c
    // 原文: lastRun[mid]=@(now)；daily[mid] = @{day: todayKey, count: 同日?+1:1}。
    [(NSMutableDictionary *)[self lastRun] setObject:@(a1) forKey:a0];
    NSString *today = [self todayKey];
    NSDictionary *old = [(NSMutableDictionary *)[self daily] objectForKey:a0];
    NSInteger n = 1;
    if ([old[@"@"day""] isEqualToString:today]) n = [old[@"@"count""] integerValue] + 1;
    [(NSMutableDictionary *)[self daily]
        setObject:@{ @"@"day"": today, @"@"count"": @(n) } forKey:a0];
}

- (id)resetCooldownForModule:(id)a0 {
    // AFP33 M | addr 0xd8c64 | -[AntForestExtModules resetCooldownForModule:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/resetCooldownForModule_.c
    // 原文: if (length(param_3) != 0) { removeObjectForKey_(lastRun(self), param_3);
    //                                  removeObjectForKey_(daily(self), param_3); }
    if ([(NSString *)a0 length] != 0) {
        [(NSMutableDictionary *)[self lastRun] removeObjectForKey:a0];
        [(NSMutableDictionary *)[self daily] removeObjectForKey:a0];
    }
    return nil;
}

- (id)resetAllCooldowns {
    // AFP33 M | addr 0xd8d34 | -[AntForestExtModules resetAllCooldowns]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/resetAllCooldowns.c
    // 原文: removeAllObjects(lastRun(param_1)); removeAllObjects(daily(param_1));
    // lastRun/daily getter 是 L1 精确还原（分别指向 +0x20 / +0x28 的 NSMutableDictionary）。
    [(NSMutableDictionary *)[self lastRun] removeAllObjects];
    [(NSMutableDictionary *)[self daily] removeAllObjects];
    return nil;
}

- (id)runModule:(id)a0 {
    // AFP33 M | -[AntForestExtModules runModule:] | evidence: objc-methods/AntForestExtModules/runModule_.c
    // 原文: 开关/存活页面/冷却(1800s, 12次每日) 三重门槛 -> 组装 Prelude+Body+Epilogue
    //       -> markRunForModule:now: -> recordStage -> dispatch_async 主线程注入 WebView。
    // Prelude 按 AFXExtPrelude.c 的 appendString 序列重建（运行时插入 M/uid/allowTrigger）；
    // Body 为 _AFXExtJS* 的 __cfstring 片段，见 AFP33Support.h / capture/ext-js-bodies.json。
    if ([(NSString *)a0 length] == 0) return nil;
    NSString *title = [AntForestExtModules titleForModule:a0] ?: a0;
    AntForestManager *mgr = [AntForestManager sharedInstance];
    if (![self enabledForModule:a0]) {
        [mgr recordStage:[NSString stringWithFormat:@"扩展 · %@ 开关未开，跳过", title]];
        return nil;
    }
    if (![self hasBridgeForModule:a0]) {
        [mgr recordStage:[NSString stringWithFormat:@"扩展 · %@ 无存活页面，跳过", title]];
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
    [mgr recordStage:[NSString stringWithFormat:@"扩展 · %@ 开始执行", title]];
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
}

- (id)drainLogForModule:(id)a0 bridge:(id)a1 {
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
}

- (id)runAllRegisteredModules {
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
        [NSString stringWithFormat:@"扩展 · 本轮调度 %ld 个模块", (long)n]];
    return nil;
}

- (id)statusSummary {
    // AFP33 M | -[AntForestExtModules statusSummary] | evidence: .../statusSummary.c
    // 原文: 遍历 _AFXExtOrder()，title/enabled/hasBridge 三段拼成 @"%@%@%@"，用 @" | " 连接。
    NSMutableArray *rows = [NSMutableArray array];
    for (NSString *mid in AFP33ExtOrder()) {
        NSString *title = [AntForestExtModules titleForModule:mid] ?: mid;
        NSString *onFlag = [self enabledForModule:mid] ? @"" : @"·关";
        NSString *pageFlag = [self hasBridgeForModule:mid] ? @"" : @"·无页";
        [rows addObject:[NSString stringWithFormat:@"%@%@%@", title, onFlag, pageFlag]];
    }
    return [rows componentsJoinedByString:@" | "];
}

- (id)bridges {
    // AFP33 L1 | addr 0xdafe0 | AntForestExtModules -[bridges]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/bridges.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::bridges(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x10);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x10;
}

- (void)setBridges:(id)a0 {
    // AFP33 L1 | addr 0xdaffc | AntForestExtModules -[setBridges:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setBridges_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setBridges_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x10) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x10 = a0;
}

- (id)urls {
    // AFP33 L1 | addr 0xdb030 | AntForestExtModules -[urls]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/urls.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::urls(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x18);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x18;
}

- (void)setUrls:(id)a0 {
    // AFP33 L1 | addr 0xdb04c | AntForestExtModules -[setUrls:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setUrls_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setUrls_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x18) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x18 = a0;
}

- (id)lastRun {
    // AFP33 L1 | addr 0xdb080 | AntForestExtModules -[lastRun]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/lastRun.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::lastRun(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x20);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x20;
}

- (void)setLastRun:(id)a0 {
    // AFP33 L1 | addr 0xdb09c | AntForestExtModules -[setLastRun:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setLastRun_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setLastRun_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x20) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x20 = a0;
}

- (id)daily {
    // AFP33 L1 | addr 0xdb0d0 | AntForestExtModules -[daily]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/daily.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID AntForestExtModules::daily(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x28);
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    return _iv_0x28;
}

- (void)setDaily:(id)a0 {
    // AFP33 L1 | addr 0xdb0ec | AntForestExtModules -[setDaily:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setDaily_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void AntForestExtModules::setDaily_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x28) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    // L1-exact: promoted to a real ivar access from pseudocode
    _iv_0x28 = a0;
}

- (BOOL)blindTrigger {
    // AFP33 M | addr 0xdb120 | -[AntForestExtModules blindTrigger]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/blindTrigger.c
    // 原文: return *(byte *)(self + 8) & 1;   (OBJC_IVAR_$_..._blindTrigger @ 0x141c00)
    return _blindTrigger;
}

- (void)setBlindTrigger:(BOOL)a0 {
    // AFP33 M | addr 0xdb140 | -[AntForestExtModules setBlindTrigger:]
    // evidence: capture/decompiled-arm64/objc-methods/AntForestExtModules/setBlindTrigger_.c
    // 原文: *(byte *)(self + 8) = (byte)param_3 & 1;
    _blindTrigger = a0 ? YES : NO;
}

@end
