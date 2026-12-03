//
//  BackgroundKeepAlive.m
//  alipayHelp
//

#import "BackgroundKeepAlive.h"
#import "AntForestManager.h"
#import "DebugTool/blankcaf.h"

#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>
#import <AudioToolbox/AudioToolbox.h>
#import <CoreLocation/CoreLocation.h>
#import <math.h>

static const NSInteger AFKeepAliveMaxTaskRenewals = 80;
static const NSTimeInterval AFKeepAliveTaskRenewInterval = 15.0;
static const NSInteger AFKeepAliveHeartbeatLimit = 12;
static const NSTimeInterval AFKeepAliveHeartbeatInterval = 30.0;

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

@interface AFBackgroundKeepAlive () <AVAudioPlayerDelegate, CLLocationManagerDelegate>

@property (nonatomic, strong, nullable) AVAudioPlayer *player;
@property (nonatomic, strong, nullable) NSTimer *taskTimer;
@property (nonatomic, strong, nullable) NSTimer *heartbeatTimer;
@property (nonatomic, strong, nullable) CLLocationManager *locationManager;
@property (nonatomic, strong, nullable) id locationSession;

@property (nonatomic, assign) UIBackgroundTaskIdentifier taskID;
@property (nonatomic, assign) BOOL audioModeAvailable;
@property (nonatomic, assign) BOOL locationModeAvailable;
@property (nonatomic, assign) BOOL audioActive;
@property (nonatomic, assign) BOOL locationActive;
@property (nonatomic, assign) BOOL sessionActive;
@property (nonatomic, assign) BOOL desiredActive;
@property (nonatomic, assign) BOOL observing;
@property (nonatomic, assign) NSInteger taskRenewals;
@property (nonatomic, assign) NSInteger heartbeatCount;
@property (nonatomic, strong, nullable) NSDate *lastHeartbeat;
@property (nonatomic, strong, nullable) NSDate *backgroundedAt;

- (void)log:(NSString *)format, ... NS_FORMAT_FUNCTION(1, 2);
- (void)activateIfNeeded;
- (BOOL)startAudio;
- (void)stopAudio;
- (void)deactivateAudioSession;
- (void)startBackgroundTask;
- (void)stopBackgroundTask;
- (void)beginBackgroundTask;
- (void)endBackgroundTask;
- (void)renewBackgroundTask;
- (void)backgroundTaskExpired;
- (BOOL)detectAudioBackgroundMode;
- (NSString *)backgroundModesDescription;
- (NSURL *)cafFileURL;
- (void)appendLineToLogFile:(NSString *)line;
- (NSString *)timestamp;
- (BOOL)declaresBackgroundMode:(NSString *)mode;
- (void)requestLocationAuthorizationIfPossible;
- (BOOL)startLocation;
- (void)stopLocation;
- (CLLocationManager *)ensureLocationManager;
- (NSString *)locationStatusText:(CLAuthorizationStatus)status;
- (void)startHeartbeat;
- (void)stopHeartbeat;
- (void)heartbeatFired;
- (BOOL)writeNoiseCAFToURL:(NSURL *)url;
- (NSString *)timestampForDate:(NSDate *)date;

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
        _locationModeAvailable = NO;
        _audioActive = NO;
        _locationActive = NO;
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
    self.locationModeAvailable = [self declaresBackgroundMode:@"location"];

    NSNotificationCenter *center = NSNotificationCenter.defaultCenter;
    [center addObserver:self selector:@selector(handleWillResignActive:) name:UIApplicationWillResignActiveNotification object:nil];
    [center addObserver:self selector:@selector(handleDidEnterBackground:) name:UIApplicationDidEnterBackgroundNotification object:nil];
    [center addObserver:self selector:@selector(handleDidBecomeActive:) name:UIApplicationDidBecomeActiveNotification object:nil];
    [center addObserver:self selector:@selector(handleAudioInterruption:) name:AVAudioSessionInterruptionNotification object:nil];
    [center addObserver:self selector:@selector(handleAudioRouteChange:) name:AVAudioSessionRouteChangeNotification object:nil];

    [self log:@"初始化：bundle=%@，UIBackgroundModes=%@，audio 可用=%@，location 可用=%@",
          bundleID,
          [self backgroundModesDescription],
          self.audioModeAvailable ? @"是" : @"否",
          self.locationModeAvailable ? @"是" : @"否"];
    if (self.locationModeAvailable && self.audioModeAvailable) {
        [self log:@"保活策略：定位 + 低幅噪声双保险（定位被拒/不可用时回退低幅噪声）"];
    } else if (self.locationModeAvailable) {
        [self log:@"保活策略：仅定位（未声明 audio 后台模式）"];
    } else if (self.audioModeAvailable) {
        [self log:@"保活策略：仅低幅噪声（未声明 location 后台模式）"];
    } else {
        [self log:@"警告：支付宝 Info.plist 既未声明 audio 也未声明 location 后台模式；只能退化为有限次后台任务续期（约 %.0f 分钟）",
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
        // 停掉旧的定位管理器后再申请，避免刚创建的 CLLocationManager 立刻被 stopLocation 释放。
        [self requestLocationAuthorizationIfPossible];
        return;
    }
    [self activateIfNeeded];
}

- (void)stop {
    self.desiredActive = NO;
    [self stopHeartbeat];
    [self stopAudio];
    [self stopLocation];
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
        NSString *state = @"未保活";
        if (self.locationActive && self.audioActive) state = @"定位+音频保活";
        else if (self.locationActive) state = @"定位保活";
        else if (self.audioActive) state = @"音频保活";
        else if (self.taskID != UIBackgroundTaskInvalid) state = @"后台任务续期";
        [self log:@"进入后台 1 秒：状态=%@，已后台 %@，系统剩余=%@",
              state,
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
    if (self.desiredActive && (self.locationActive || self.audioActive || self.taskID != UIBackgroundTaskInvalid)) return;

    self.desiredActive = YES;

    // iOS 17 上无声音频经常被系统判定为「无效媒体会话」而挂起，定位后台模式更可靠。
    // 定位授权被拒或不可用时，再回退到无声音频，最后才是后台任务续期。
    if (self.locationModeAvailable && [self startLocation]) {
        // 定位已经能保活，但 iOS 17 的会话行为仍可能被系统收紧；
        // 同时保留低幅噪声作为第二条保险，二者互不依赖。
        if (self.audioModeAvailable) {
            [self startAudio];
        }
        [self startHeartbeat];
        return;
    }
    if (self.audioModeAvailable) {
        if ([self startAudio]) {
            [self startHeartbeat];
            return;
        }
        [self log:@"低幅噪声启动失败，退化为后台任务续期"];
    }
    [self startBackgroundTask];
    [self startHeartbeat];
}

- (BOOL)startAudio {
    if (self.audioActive) {
        if (!self.player.isPlaying) {
            [self.player play];
            [self log:@"低幅噪声已暂停，重新播放"];
        }
        return YES;
    }

    NSURL *cafURL = [self cafFileURL];
    if (!cafURL) {
        [self log:@"无法准备低幅白噪声文件，音频保活不可用"];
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
        [self log:@"创建低幅噪声播放器失败：%@", error.localizedDescription ?: @"未知错误"];
        [self deactivateAudioSession];
        return NO;
    }
    player.numberOfLoops = -1;
    player.volume = 0.02; // 极低幅噪声，不是数字静音；音量为 0 容易被系统当成无效媒体会话。
    player.delegate = self;
    if (![player prepareToPlay] || ![player play]) {
        [self log:@"低幅噪声播放失败"];
        [self deactivateAudioSession];
        return NO;
    }

    self.player = player;
    self.audioActive = YES;
    [self log:@"低幅噪声已启动（循环、音量 0.02、MixWithOthers）"];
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

#pragma mark - 定位保活（iOS 17 的 CLBackgroundActivitySession）

- (CLLocationManager *)ensureLocationManager {
    if (!_locationManager) {
        _locationManager = [[CLLocationManager alloc] init];
        _locationManager.delegate = self;
        _locationManager.desiredAccuracy = kCLLocationAccuracyThreeKilometers;
        _locationManager.distanceFilter = 20.0;
        _locationManager.pausesLocationUpdatesAutomatically = NO;
    }
    return _locationManager;
}

- (NSString *)locationStatusText:(CLAuthorizationStatus)status {
    switch (status) {
        case kCLAuthorizationStatusNotDetermined: return @"未决定";
        case kCLAuthorizationStatusRestricted: return @"受限";
        case kCLAuthorizationStatusDenied: return @"已拒绝";
        case kCLAuthorizationStatusAuthorizedAlways: return @"始终允许";
        case kCLAuthorizationStatusAuthorizedWhenInUse: return @"使用期间";
        default: return [NSString stringWithFormat:@"未知(%d)", (int)status];
    }
}

- (void)requestLocationAuthorizationIfPossible {
    if (!self.locationModeAvailable) return;
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{ [self requestLocationAuthorizationIfPossible]; });
        return;
    }
    CLLocationManager *manager = [self ensureLocationManager];
    CLAuthorizationStatus status = manager.authorizationStatus;
    if (status != kCLAuthorizationStatusNotDetermined) {
        [self log:@"定位权限当前为：%@", [self locationStatusText:status]];
        return;
    }
    NSBundle *bundle = NSBundle.mainBundle;
    if ([bundle objectForInfoDictionaryKey:@"NSLocationWhenInUseUsageDescription"]) {
        [self log:@"请求定位权限：使用期间"];
        [manager requestWhenInUseAuthorization];
    } else if ([bundle objectForInfoDictionaryKey:@"NSLocationAlwaysAndWhenInUseUsageDescription"] ||
               [bundle objectForInfoDictionaryKey:@"NSLocationAlwaysUsageDescription"]) {
        [self log:@"请求定位权限：始终"];
        [manager requestAlwaysAuthorization];
    } else {
        [self log:@"Info.plist 未提供定位用途说明，无法申请定位权限，改用音频/后台任务"];
    }
}

- (BOOL)startLocation {
    if (self.locationActive) return YES;
    if (!self.locationModeAvailable) return NO;
    if (!NSThread.isMainThread) {
        dispatch_async(dispatch_get_main_queue(), ^{ [self startLocation]; });
        return NO;
    }

    CLLocationManager *manager = [self ensureLocationManager];
    CLAuthorizationStatus status = manager.authorizationStatus;
    if (status == kCLAuthorizationStatusNotDetermined) {
        [self log:@"定位权限未决定，先申请；本次先用音频/后台任务"];
        [self requestLocationAuthorizationIfPossible];
        return NO;
    }
    if (status == kCLAuthorizationStatusDenied || status == kCLAuthorizationStatusRestricted) {
        [self log:@"定位权限不可用（%@），改用音频/后台任务", [self locationStatusText:status]];
        return NO;
    }

    BOOL hasActivitySession = NO;
    if (@available(iOS 17.0, *)) {
        // 必须强引用；一旦释放，系统会立刻结束“保持使用中”状态。
        if (!self.locationSession) {
            Class sessionClass = NSClassFromString(@"CLBackgroundActivitySession");
            if (sessionClass) {
                // 公开 API 是 [[CLBackgroundActivitySession alloc] init]，没有类方法工厂。
                // 用动态 Class 调用可以避免在旧 SDK 上链接失败。
                @try {
                    self.locationSession = [[(id)sessionClass alloc] init];
                } @catch (NSException *exception) {
                    [self log:@"创建后台活动会话异常：%@", exception.reason ?: exception.name];
                    self.locationSession = nil;
                }
            }
        }
        hasActivitySession = (self.locationSession != nil);
    }

    // iOS 17 以前，只有“始终允许”才能在后台持续定位；iOS 17 的
    // CLBackgroundActivitySession 可以让“使用期间”授权也继续存活。
    if (status != kCLAuthorizationStatusAuthorizedAlways && !hasActivitySession) {
        [self log:@"定位权限为“%@”，且系统不支持后台活动会话，无法后台定位", [self locationStatusText:status]];
        return NO;
    }

    // allowsBackgroundLocationUpdates 在“仅使用期间”授权下可能触发 CoreLocation 断言，
    // 因此只在“始终允许”时打开；iOS 17 的 when-in-use + CLBackgroundActivitySession
    // 由会话本身维持后台活动，不需要（也不应该）打开这个开关。
    BOOL alwaysAuthorized = (status == kCLAuthorizationStatusAuthorizedAlways);
    manager.allowsBackgroundLocationUpdates = alwaysAuthorized;
    manager.pausesLocationUpdatesAutomatically = NO;
    [manager startUpdatingLocation];

    self.locationActive = YES;
    [self stopBackgroundTask];
    [self log:@"定位保活已启动（%@，3km 精度 / 20m 过滤，状态栏会出现定位指示）",
          hasActivitySession ? @"后台活动会话" : @"始终允许"];
    return YES;
}

- (void)stopLocation {
    if (self.locationManager) {
        [self.locationManager stopUpdatingLocation];
        self.locationManager.delegate = nil;
        self.locationManager = nil;
    }
    if (@available(iOS 17.0, *)) {
        if (self.locationSession) {
            @try {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"
                [(id)self.locationSession performSelector:@selector(invalidate)];
#pragma clang diagnostic pop
            } @catch (NSException *exception) {
                [self log:@"结束后台活动会话异常：%@", exception.reason ?: exception.name];
            }
        }
    }
    self.locationSession = nil;
    if (self.locationActive) {
        [self log:@"定位保活已停止"];
    }
    self.locationActive = NO;
}

- (void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager {
    CLAuthorizationStatus status = manager.authorizationStatus;
    [self log:@"定位授权变化：%@", [self locationStatusText:status]];

    if ((status == kCLAuthorizationStatusDenied || status == kCLAuthorizationStatusRestricted) &&
        self.desiredActive && UIApplication.sharedApplication.applicationState != UIApplicationStateActive) {
        // 用户在设置里关掉了定位：立刻改用音频/后台任务，别等 didFailWithError。
        [self stopLocation];
        if (self.audioModeAvailable && [self startAudio]) {
            [self startHeartbeat];
            return;
        }
        [self startBackgroundTask];
        [self startHeartbeat];
        return;
    }

    if ((status == kCLAuthorizationStatusAuthorizedWhenInUse || status == kCLAuthorizationStatusAuthorizedAlways) &&
        self.desiredActive && UIApplication.sharedApplication.applicationState != UIApplicationStateActive) {
        [self startLocation];
        if (self.locationActive && self.audioModeAvailable && !self.audioActive) {
            [self startAudio];
        }
    }
}

- (void)locationManager:(CLLocationManager *)manager didFailWithError:(NSError *)error {
    [self log:@"定位失败：%@", error.localizedDescription ?: @"未知错误"];
    [self stopLocation];
    if (!self.desiredActive || UIApplication.sharedApplication.applicationState == UIApplicationStateActive) return;

    // 定位失败后不要再走 activateIfNeeded，否则会立刻重试定位形成循环。
    if (self.audioModeAvailable && [self startAudio]) {
        [self startHeartbeat];
        return;
    }
    [self startBackgroundTask];
    [self startHeartbeat];
}

- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray<CLLocation *> *)locations {
    // 保活不需要坐标；不打印，避免日志刷屏。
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

#pragma mark - 心跳诊断

- (void)startHeartbeat {
    if (self.heartbeatTimer) return;
    self.heartbeatCount = 0;
    self.lastHeartbeat = [NSDate date];
    self.heartbeatTimer = [NSTimer timerWithTimeInterval:AFKeepAliveHeartbeatInterval
                                                  target:self
                                                selector:@selector(heartbeatFired)
                                                userInfo:nil
                                                 repeats:YES];
    self.heartbeatTimer.tolerance = 5.0;
    [[NSRunLoop mainRunLoop] addTimer:self.heartbeatTimer forMode:NSRunLoopCommonModes];
    [self log:@"心跳诊断已启动（每 30 秒一次，共 %ld 次；中途停止说明进程被系统挂起）",
          (long)AFKeepAliveHeartbeatLimit];
}

- (void)heartbeatFired {
    self.heartbeatCount += 1;
    self.lastHeartbeat = [NSDate date];
    NSTimeInterval remaining = UIApplication.sharedApplication.backgroundTimeRemaining;
    NSString *strategy = @"无";
    if (self.locationActive && self.audioActive) strategy = @"定位+音频";
    else if (self.locationActive) strategy = @"定位";
    else if (self.audioActive) strategy = @"音频";
    else if (self.taskID != UIBackgroundTaskInvalid) strategy = @"后台任务";

    [self log:@"心跳 #%ld：策略=%@，音频=%@，定位=%@，系统剩余=%@",
          (long)self.heartbeatCount,
          strategy,
          self.player.isPlaying ? @"播放中" : @"停",
          self.locationActive ? @"开" : @"关",
          AFKeepAliveDurationText(remaining)];

    if (self.heartbeatCount >= AFKeepAliveHeartbeatLimit) {
        [self.heartbeatTimer invalidate];
        self.heartbeatTimer = nil;
        [self log:@"心跳诊断完成（已观察 %.0f 秒）", AFKeepAliveHeartbeatInterval * AFKeepAliveHeartbeatLimit];
    }
}

- (void)stopHeartbeat {
    if (!self.heartbeatTimer && self.heartbeatCount == 0) return;
    [self.heartbeatTimer invalidate];
    self.heartbeatTimer = nil;
    if (self.heartbeatCount > 0) {
        NSString *last = self.lastHeartbeat ? [self timestampForDate:self.lastHeartbeat] : @"未知";
        [self log:@"心跳结束：共 %ld 次，最后 %@；若之后进程被挂起，下一次心跳会在回前台后重新开始",
              (long)self.heartbeatCount, last];
    }
    self.heartbeatCount = 0;
    self.lastHeartbeat = nil;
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
        // 定位可能已经单独保活，此时 activateIfNeeded 会提前返回；单独把噪声补回来。
        if (self.audioModeAvailable && !self.audioActive) {
            [self startAudio];
        }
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

- (BOOL)declaresBackgroundMode:(NSString *)mode {
    id modes = [NSBundle.mainBundle objectForInfoDictionaryKey:@"UIBackgroundModes"];
    if (![modes isKindOfClass:[NSArray class]]) return NO;
    return [(NSArray *)modes containsObject:mode];
}

- (BOOL)detectAudioBackgroundMode {
    return [self declaresBackgroundMode:@"audio"];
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
    // 用「极低幅白噪声」而不是全 0 的静音：iOS 14+ 会把持续数字静音当成无效媒体会话。
    NSString *path = [directory stringByAppendingPathComponent:@"keepalive-noise.caf"];
    if (![fileManager fileExistsAtPath:path]) {
        NSURL *url = [NSURL fileURLWithPath:path];
        if ([self writeNoiseCAFToURL:url]) {
            [self log:@"已生成低幅白噪声 keepalive-noise.caf"];
        } else {
            [fileManager removeItemAtURL:url error:nil];
            [self log:@"白噪声生成失败，回退到全静音 blank.caf"];
            NSData *data = [NSData dataWithBytes:blank_caf length:blank_caf_len];
            if (![data writeToFile:path atomically:YES]) {
                [self log:@"写入 keepalive.caf 失败"];
                return nil;
            }
        }
    }
    return [NSURL fileURLWithPath:path];
}

- (BOOL)writeNoiseCAFToURL:(NSURL *)url {
    AVAudioFormat *format = [[AVAudioFormat alloc] initWithCommonFormat:AVAudioPCMFormatInt16
                                                             sampleRate:8000
                                                               channels:1
                                                            interleaved:YES];
    if (!format) {
        [self log:@"创建白噪声音频格式失败"];
        return NO;
    }
    NSDictionary *settings = @{
        AVFormatIDKey: @(kAudioFormatLinearPCM),
        AVSampleRateKey: @8000.0,
        AVNumberOfChannelsKey: @1,
        AVLinearPCMBitDepthKey: @16,
        AVLinearPCMIsFloatKey: @NO,
        AVLinearPCMIsBigEndianKey: @NO,
    };
    NSError *error = nil;
    AVAudioFile *file = nil;
    @try {
        file = [[AVAudioFile alloc] initForWriting:url
                                       settings:settings
                                   commonFormat:AVAudioPCMFormatInt16
                                    interleaved:YES
                                          error:&error];
    } @catch (NSException *exception) {
        [self log:@"创建白噪声文件异常：%@", exception.reason ?: exception.name];
        return NO;
    }
    if (!file) {
        [self log:@"创建白噪声文件失败：%@", error.localizedDescription ?: @"未知错误"];
        return NO;
    }
    AVAudioPCMBuffer *buffer = [[AVAudioPCMBuffer alloc] initWithPCMFormat:format frameCapacity:16000];
    if (!buffer || !buffer.int16ChannelData) {
        [self log:@"创建白噪声缓冲区失败"];
        return NO;
    }
    int16_t *samples = buffer.int16ChannelData[0];
    for (NSUInteger i = 0; i < 16000; i++) {
        // ±40/32768 ≈ -58 dB，手机扬声器基本听不到，但不是数字静音。
        samples[i] = (int16_t)((int)arc4random_uniform(81) - 40);
    }
    buffer.frameLength = 16000;
    @try {
        if (![file writeFromBuffer:buffer error:&error]) {
            [self log:@"写入白噪声失败：%@", error.localizedDescription ?: @"未知错误"];
            return NO;
        }
    } @catch (NSException *exception) {
        [self log:@"写入白噪声异常：%@", exception.reason ?: exception.name];
        return NO;
    }
    return YES;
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
    return [self timestampForDate:NSDate.date];
}

- (NSString *)timestampForDate:(NSDate *)date {
    static NSDateFormatter *formatter = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        formatter = [[NSDateFormatter alloc] init];
        formatter.locale = [NSLocale localeWithLocaleIdentifier:@"en_US_POSIX"];
        formatter.dateFormat = @"yyyy-MM-dd HH:mm:ss";
    });
    return [formatter stringFromDate:date ?: NSDate.date];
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
