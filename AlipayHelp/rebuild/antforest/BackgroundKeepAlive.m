//
//  BackgroundKeepAlive.m
//  alipayHelp
//

#import "BackgroundKeepAlive.h"
#import "AntForestManager.h"
#import "DebugTool/blankcaf.h"

#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>

static const NSInteger AFKeepAliveMaxTaskRenewals = 80;
static const NSTimeInterval AFKeepAliveTaskRenewInterval = 15.0;

// 时长显示：正常时间格式（不足 1 小时显示 m:ss，否则 h:mm:ss）。
// backgroundTimeRemaining 在「系统不限时」时返回 DBL_MAX，统一显示成「不限时」，
// 不再把 1.797e308 展开成 300 多位数字。
static NSString *AFKeepAliveDurationText(NSTimeInterval seconds) {
    if (!isfinite(seconds) || seconds >= 1.0e9) return @"不限时";
    if (seconds < 0) seconds = 0;
    long total = (long)seconds;
    long hours = total / 3600;
    long minutes = (total % 3600) / 60;
    long secs = total % 60;
    if (hours > 0) return [NSString stringWithFormat:@"%ld:%02ld:%02ld", hours, minutes, secs];
    return [NSString stringWithFormat:@"%ld:%02ld", minutes, secs];
}

@interface AFBackgroundKeepAlive () <AVAudioPlayerDelegate>

@property (nonatomic, strong, nullable) AVAudioPlayer *player;
@property (nonatomic, strong, nullable) NSTimer *taskTimer;

@property (nonatomic, assign) UIBackgroundTaskIdentifier taskID;
@property (nonatomic, assign) BOOL audioModeAvailable;
@property (nonatomic, assign) BOOL audioActive;
@property (nonatomic, assign) BOOL sessionActive;
@property (nonatomic, assign) BOOL desiredActive;
@property (nonatomic, assign) BOOL observing;
@property (nonatomic, assign) NSInteger taskRenewals;
@property (nonatomic, strong, nullable) NSDate *backgroundedAt;

- (void)log:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);

@end

@implementation AFBackgroundKeepAlive

+ (instancetype)sharedInstance {
    static AFBackgroundKeepAlive *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[AFBackgroundKeepAlive alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _taskID = UIBackgroundTaskInvalid;
        _audioModeAvailable = NO;
        _audioActive = NO;
        _sessionActive = NO;
        _desiredActive = NO;
    }
    return self;
}

#pragma mark - 生命周期

- (void)start {
    @synchronized (self) {
        if (self.observing) return;
        self.observing = YES;
    }

    NSString *bundleID = NSBundle.mainBundle.bundleIdentifier ?: @"";
    NSString *processName = NSProcessInfo.processInfo.processName ?: @"";
    BOOL isAlipay = [bundleID hasPrefix:@"com.alipay."] ||
                    [processName.lowercaseString containsString:@"alipay"];
    if (!isAlipay) {
        [self log:@"跳过：当前进程 bundle=%@，process=%@，不是支付宝", bundleID, processName];
        return;
    }

    self.audioModeAvailable = [self detectAudioBackgroundMode];

    NSNotificationCenter *center = NSNotificationCenter.defaultCenter;
    [center addObserver:self selector:@selector(handleWillResignActive:) name:UIApplicationWillResignActiveNotification object:nil];
    [center addObserver:self selector:@selector(handleDidEnterBackground:) name:UIApplicationDidEnterBackgroundNotification object:nil];
    [center addObserver:self selector:@selector(handleDidBecomeActive:) name:UIApplicationDidBecomeActiveNotification object:nil];
    [center addObserver:self selector:@selector(handleAudioInterruption:) name:AVAudioSessionInterruptionNotification object:nil];
    [center addObserver:self selector:@selector(handleAudioRouteChange:) name:AVAudioSessionRouteChangeNotification object:nil];

    [self log:@"初始化：bundle=%@，UIBackgroundModes=%@，audio 可用=%@",
          bundleID,
          [self backgroundModesDescription],
          self.audioModeAvailable ? @"是" : @"否"];
    if (!self.audioModeAvailable) {
        [self log:@"警告：支付宝 Info.plist 未声明 audio 后台模式，无声音频无法让进程常驻；将退化为有限次后台任务续期（约 %.0f 分钟）",
              (double)((AFKeepAliveMaxTaskRenewals * AFKeepAliveTaskRenewInterval) / 60.0)];
    }
}

- (void)refresh {
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.enableBackgroundLoop || !manager.enableAutoCollect) {
        [self log:@"自动收取或后台循环未开启，停止保活"];
        [self stop];
        return;
    }
    if (UIApplication.sharedApplication.applicationState == UIApplicationStateActive) {
        [self stop];
        [self log:@"当前前台，等待下一次切后台再启动"];
        return;
    }
    [self activateIfNeeded];
}

- (void)stop {
    self.desiredActive = NO;
    [self stopAudio];
    [self stopBackgroundTask];
}

#pragma mark - 前后台通知

- (void)handleWillResignActive:(NSNotification *)note {
    // 在真正进入后台之前就启动音频会话，避免 didEnterBackground 的宽限期不够。
    [self activateIfNeeded];
}

- (void)handleDidEnterBackground:(NSNotification *)note {
    [self activateIfNeeded];
    self.backgroundedAt = [NSDate date];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        // backgroundTimeRemaining 在「还没真正进后台 / 系统不给倒计时」时是 DBL_MAX，
        // 直接 %.0f 会打印出 300 多位的数字（真机日志里那条巨型数字就是它），
        // 统一交给 AFKeepAliveDurationText 格式化成 m:ss / h:mm:ss，无限时显示「不限时」。
        NSTimeInterval remaining = UIApplication.sharedApplication.backgroundTimeRemaining;
        NSTimeInterval inBackground = self.backgroundedAt ? -[self.backgroundedAt timeIntervalSinceNow] : 0;
        [self log:@"进入后台 1 秒：状态=%@，已后台 %@，系统剩余=%@",
              self.audioActive ? @"音频保活" : (self.taskID != UIBackgroundTaskInvalid ? @"后台任务续期" : @"未保活"),
              AFKeepAliveDurationText(inBackground),
              AFKeepAliveDurationText(remaining)];
    });
}

- (void)handleDidBecomeActive:(NSNotification *)note {
    self.backgroundedAt = nil;
    [self stop];
}

#pragma mark - 保活策略

- (void)activateIfNeeded {
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (!manager.enableBackgroundLoop || !manager.enableAutoCollect) return;
    if (self.desiredActive && (self.audioActive || self.taskID != UIBackgroundTaskInvalid)) return;

    self.desiredActive = YES;
    if (self.audioModeAvailable) {
        if ([self startAudio]) return;
        [self log:@"无声音频启动失败，退化为后台任务续期"];
    }
    [self startBackgroundTask];
}

- (BOOL)startAudio {
    if (self.audioActive) {
        if (!self.player.isPlaying) {
            [self.player play];
            [self log:@"无声音频已暂停，重新播放"];
        }
        return YES;
    }

    NSURL *cafURL = [self cafFileURL];
    if (!cafURL) {
        [self log:@"无法准备 blank.caf，音频保活不可用"];
        return NO;
    }

    NSError *error = nil;
    AVAudioSession *session = AVAudioSession.sharedInstance;
    if (![session setCategory:AVAudioSessionCategoryPlayback
                  withOptions:AVAudioSessionCategoryOptionMixWithOthers
                        error:&error]) {
        [self log:@"设置音频类别失败：%@", error.localizedDescription ?: @"未知错误"];
        return NO;
    }
    error = nil;
    if (![session setActive:YES error:&error]) {
        [self log:@"激活音频会话失败：%@", error.localizedDescription ?: @"未知错误"];
        return NO;
    }
    self.sessionActive = YES;

    error = nil;
    AVAudioPlayer *player = [[AVAudioPlayer alloc] initWithContentsOfURL:cafURL error:&error];
    if (!player) {
        [self log:@"创建无声音频播放器失败：%@", error.localizedDescription ?: @"未知错误"];
        [self deactivateAudioSession];
        return NO;
    }
    player.numberOfLoops = -1;
    player.volume = 0.0;
    player.delegate = self;
    if (![player prepareToPlay] || ![player play]) {
        [self log:@"无声音频播放失败"];
        [self deactivateAudioSession];
        return NO;
    }

    self.player = player;
    self.audioActive = YES;
    [self log:@"无声音频已启动（循环、音量 0、MixWithOthers）"];
    return YES;
}

- (void)stopAudio {
    if (self.player) {
        [self.player stop];
        self.player.delegate = nil;
        self.player = nil;
    }
    self.audioActive = NO;
    [self deactivateAudioSession];
}

- (void)deactivateAudioSession {
    if (!self.sessionActive) return;
    NSError *error = nil;
    [[AVAudioSession sharedInstance] setActive:NO
                                  withOptions:AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation
                                        error:&error];
    if (error) {
        [self log:@"停用音频会话返回：%@", error.localizedDescription];
    }
    self.sessionActive = NO;
}

#pragma mark - 后台任务兜底

- (void)startBackgroundTask {
    if (self.taskID != UIBackgroundTaskInvalid) return;
    self.taskRenewals = 0;
    [self beginBackgroundTask];
    [self.taskTimer invalidate];
    self.taskTimer = [NSTimer timerWithTimeInterval:AFKeepAliveTaskRenewInterval
                                             target:self
                                           selector:@selector(renewBackgroundTask)
                                           userInfo:nil
                                            repeats:YES];
    self.taskTimer.tolerance = 3.0;
    [[NSRunLoop mainRunLoop] addTimer:self.taskTimer forMode:NSRunLoopCommonModes];
}

- (void)beginBackgroundTask {
    UIApplication *app = UIApplication.sharedApplication;
    __weak typeof(self) weakSelf = self;
    UIBackgroundTaskIdentifier taskID = [app beginBackgroundTaskWithName:@"alipayhelp.keepalive"
                                                      expirationHandler:^{
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf backgroundTaskExpired];
        });
    }];
    if (taskID == UIBackgroundTaskInvalid) {
        [self log:@"申请后台任务失败"];
        return;
    }
    self.taskID = taskID;
}

- (void)renewBackgroundTask {
    if (!self.desiredActive) return;
    if (UIApplication.sharedApplication.applicationState == UIApplicationStateActive) {
        [self stop];
        return;
    }
    if (self.audioActive) {
        if (!self.player.isPlaying) [self.player play];
        return;
    }
    if (self.taskRenewals >= AFKeepAliveMaxTaskRenewals) {
        [self log:@"后台任务续期达到上限（%ld 次），停止续期", (long)AFKeepAliveMaxTaskRenewals];
        [self stopBackgroundTask];
        return;
    }
    [self endBackgroundTask];
    self.taskRenewals += 1;
    [self beginBackgroundTask];
}

- (void)backgroundTaskExpired {
    [self log:@"后台任务到期，系统即将挂起进程"];
    [self endBackgroundTask];
    if (!self.desiredActive || UIApplication.sharedApplication.applicationState == UIApplicationStateActive) return;
    if (self.taskRenewals >= AFKeepAliveMaxTaskRenewals) return;
    self.taskRenewals += 1;
    [self beginBackgroundTask];
}

- (void)stopBackgroundTask {
    [self.taskTimer invalidate];
    self.taskTimer = nil;
    [self endBackgroundTask];
}

- (void)endBackgroundTask {
    if (self.taskID == UIBackgroundTaskInvalid) return;
    [UIApplication.sharedApplication endBackgroundTask:self.taskID];
    self.taskID = UIBackgroundTaskInvalid;
}

#pragma mark - 音频中断/路由变化

- (void)handleAudioInterruption:(NSNotification *)note {
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{ [self handleAudioInterruption:note]; });
        return;
    }
    NSNumber *type = note.userInfo[AVAudioSessionInterruptionTypeKey];
    if (type.integerValue == AVAudioSessionInterruptionTypeBegan) {
        [self.player stop];
        self.player = nil;
        self.audioActive = NO;
        [self log:@"音频被系统打断，等待恢复"];
        // 打断期间用后台任务兜底，避免进程在打断结束前被挂起。
        if (self.desiredActive && UIApplication.sharedApplication.applicationState != UIApplicationStateActive) {
            [self startBackgroundTask];
        }
        return;
    }
    NSNumber *options = note.userInfo[AVAudioSessionInterruptionOptionKey];
    if ((options.integerValue & AVAudioSessionInterruptionOptionShouldResume) && self.desiredActive &&
        UIApplication.sharedApplication.applicationState != UIApplicationStateActive) {
        [self log:@"音频打断结束，尝试恢复"];
        [self stopBackgroundTask];
        [self activateIfNeeded];
    }
}

- (void)handleAudioRouteChange:(NSNotification *)note {
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{ [self handleAudioRouteChange:note]; });
        return;
    }
    if (!self.desiredActive || !self.audioActive) return;
    NSNumber *reason = note.userInfo[AVAudioSessionRouteChangeReasonKey];
    if (reason.integerValue == AVAudioSessionRouteChangeReasonOldDeviceUnavailable) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (self.desiredActive && self.audioActive && !self.player.isPlaying) {
                [self.player play];
            }
        });
    }
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{ [self audioPlayerDidFinishPlaying:player successfully:flag]; });
        return;
    }
    if (self.desiredActive && self.audioActive) {
        [player play];
    }
}

#pragma mark - 环境与文件

- (BOOL)detectAudioBackgroundMode {
    id modes = [NSBundle.mainBundle objectForInfoDictionaryKey:@"UIBackgroundModes"];
    if (![modes isKindOfClass:[NSArray class]]) return NO;
    return [(NSArray *)modes containsObject:@"audio"];
}

- (NSString *)backgroundModesDescription {
    id modes = [NSBundle.mainBundle objectForInfoDictionaryKey:@"UIBackgroundModes"];
    if (![modes isKindOfClass:[NSArray class]]) return @"(无)";
    NSArray *array = modes;
    return array.count ? [array componentsJoinedByString:@","] : @"(空)";
}

- (NSURL *)cafFileURL {
    NSFileManager *fileManager = NSFileManager.defaultManager;
    NSString *caches = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES).firstObject;
    if (!caches) return nil;
    NSString *directory = [caches stringByAppendingPathComponent:@"alipayhelp"];
    NSError *error = nil;
    if (![fileManager createDirectoryAtPath:directory withIntermediateDirectories:YES attributes:nil error:&error]) {
        [self log:@"创建缓存目录失败：%@", error.localizedDescription ?: @"未知错误"];
        return nil;
    }
    NSString *path = [directory stringByAppendingPathComponent:@"keepalive.caf"];
    if (![fileManager fileExistsAtPath:path]) {
        NSData *data = [NSData dataWithBytes:blank_caf length:blank_caf_len];
        if (![data writeToFile:path atomically:YES]) {
            [self log:@"写入 keepalive.caf 失败"];
            return nil;
        }
    }
    return [NSURL fileURLWithPath:path];
}

#pragma mark - 日志

- (void)log:(NSString *)format, ... {
    va_list args;
    va_start(args, format);
    NSString *message = [[NSString alloc] initWithFormat:format arguments:args];
    va_end(args);
    if (!message.length) return;

    NSString *line = [NSString stringWithFormat:@"[%@] %@", [self timestamp], message];
    NSLog(@"[alipayHelp][KeepAlive] %@", message);

    // 进入“拾取日志”面板，便于用户直接在 App 内看到保活状态。
    AntForestManager *manager = [AntForestManager sharedInstance];
    if (manager.logRecord) {
        [manager recordStage:[NSString stringWithFormat:@"保活 · %@", message]];
    }

    [self appendLineToLogFile:line];
}

- (NSString *)timestamp {
    static NSDateFormatter *formatter = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        formatter = [[NSDateFormatter alloc] init];
        formatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
        formatter.dateFormat = @"yyyy-MM-dd HH:mm:ss";
    });
    return [formatter stringFromDate:NSDate.date];
}

- (void)appendLineToLogFile:(NSString *)line {
    NSString *caches = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES).firstObject;
    if (!caches) return;
    NSString *directory = [caches stringByAppendingPathComponent:@"alipayhelp"];
    NSString *path = [directory stringByAppendingPathComponent:@"keepalive.log"];
    NSFileManager *fileManager = NSFileManager.defaultManager;

    @try {
        if (![fileManager fileExistsAtPath:path]) {
            [fileManager createDirectoryAtPath:directory withIntermediateDirectories:YES attributes:nil error:nil];
        }
        NSDictionary *attributes = [fileManager attributesOfItemAtPath:path error:nil];
        if ([attributes[NSFileSize] unsignedLongLongValue] > 512 * 1024) {
            [fileManager removeItemAtPath:path error:nil];
        }
        if (![fileManager fileExistsAtPath:path]) {
            [fileManager createFileAtPath:path contents:nil attributes:nil];
        }
        NSFileHandle *handle = [NSFileHandle fileHandleForWritingAtPath:path];
        [handle seekToEndOfFile];
        [handle writeData:[[line stringByAppendingString:@"\n"] dataUsingEncoding:NSUTF8StringEncoding]];
        [handle closeFile];
    } @catch (NSException *exception) {
        NSLog(@"[alipayHelp][KeepAlive] 写日志失败：%@", exception);
    }
}

@end
