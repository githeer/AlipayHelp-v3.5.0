// AFP33 v3.3.28-ci recovered class (GPLv3)
// ivar names come from _OBJC_IVAR_$_ symbols in _cxx_destruct (high confidence).
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <dispatch/dispatch.h>

@interface AntForestExtModules : NSObject {
    // +0x8: BOOL ivar recovered from -[blindTrigger] / -[setBlindTrigger:]
    // (OBJC_IVAR_$_AntForestExtModules._blindTrigger @ 0x141c00).
    // Declared first so the following object ivars stay at +0x10/+0x18/+0x20/+0x28.
    BOOL _blindTrigger;  // 0x8
    id _iv_0x10;  // 0x10
    id _iv_0x18;  // 0x18
    id _iv_0x20;  // 0x20
    id _iv_0x28;  // 0x28
}
+ (id)shared;
- (id)init;
+ (id)allModuleIds;
+ (id)titleForModule:(id)a0;
+ (id)moduleIdForURL:(id)a0;
- (id)registerBridge:(id)a0 url:(id)a1 moduleId:(id)a2;
- (id)unregisterModule:(id)a0;
- (BOOL)hasBridgeForModule:(id)a0;
- (BOOL)enabledForModule:(id)a0;
- (id)todayKey;
- (BOOL)cooldownPassedForModule:(id)a0 now:(NSTimeInterval)a1;
- (void)markRunForModule:(id)a0 now:(NSTimeInterval)a1;
- (id)resetCooldownForModule:(id)a0;
- (id)resetAllCooldowns;
- (id)runModule:(id)a0;
- (id)drainLogForModule:(id)a0 bridge:(id)a1;
- (id)runAllRegisteredModules;
- (id)statusSummary;
- (id)bridges;
- (void)setBridges:(id)a0;
- (id)urls;
- (void)setUrls:(id)a0;
- (id)lastRun;
- (void)setLastRun:(id)a0;
- (id)daily;
- (void)setDaily:(id)a0;
- (BOOL)blindTrigger;
- (void)setBlindTrigger:(BOOL)a0;
@end
