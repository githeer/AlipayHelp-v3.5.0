//
//  UIView+Toast.m
//  Toast
//
//  Copyright (c) 2011-2017 Charles Scalesse.
//
//  Permission is hereby granted, free of charge, to any person obtaining a
//  copy of this software and associated documentation files (the
//  "Software"), to deal in the Software without restriction, including
//  without limitation the rights to use, copy, modify, merge, publish,
//  distribute, sublicense, and/or sell copies of the Software, and to
//  permit persons to whom the Software is furnished to do so, subject to
//  the following conditions:
//
//  The above copyright notice and this permission notice shall be included
//  in all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS
//  OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
//  MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
//  IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
//  CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
//  TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
//  SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

#import "UIView+Toast.h"
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

// Positions
NSString * CSToastPositionTop                       = @"CSToastPositionTop";
NSString * CSToastPositionCenter                    = @"CSToastPositionCenter";
NSString * CSToastPositionBottom                    = @"CSToastPositionBottom";

// Keys for values associated with toast views
static const NSString * CSToastTimerKey             = @"CSToastTimerKey";
static const NSString * CSToastDurationKey          = @"CSToastDurationKey";
static const NSString * CSToastPositionKey          = @"CSToastPositionKey";
static const NSString * CSToastCompletionKey        = @"CSToastCompletionKey";

// Keys for values associated with self
static const NSString * CSToastActiveKey            = @"CSToastActiveKey";
static const NSString * CSToastActivityViewKey      = @"CSToastActivityViewKey";
static const NSString * CSToastQueueKey             = @"CSToastQueueKey";

@interface UIView (ToastPrivate)

/**
 These private methods are being prefixed with "cs_" to reduce the likelihood of non-obvious 
 naming conflicts with other UIView methods.
 
 @discussion Should the public API also use the cs_ prefix? Technically it should, but it
 results in code that is less legible. The current public method names seem unlikely to cause
 conflicts so I think we should favor the cleaner API for now.
 */
- (void)cs_showToast:(UIView *)toast duration:(NSTimeInterval)duration position:(id)position;
- (void)cs_hideToast:(UIView *)toast;
- (void)cs_hideToast:(UIView *)toast fromTap:(BOOL)fromTap;
- (void)cs_toastTimerDidFinish:(NSTimer *)timer;
- (void)cs_handleToastTapped:(UITapGestureRecognizer *)recognizer;
- (CGPoint)cs_centerPointForPosition:(id)position withToast:(UIView *)toast;
- (NSMutableArray *)cs_toastQueue;

@end

@implementation UIView (Toast)

#pragma mark - Make Toast Methods

- (void)makeToast:(NSString *)message {
    [self makeToast:message duration:[CSToastManager defaultDuration] position:[CSToastManager defaultPosition] style:nil];
}

- (void)makeToast:(NSString *)message duration:(NSTimeInterval)duration position:(id)position {
    [self makeToast:message duration:duration position:position style:nil];
}

- (void)makeToast:(NSString *)message duration:(NSTimeInterval)duration position:(id)position style:(CSToastStyle *)style {
    UIView *toast = [self toastViewForMessage:message title:nil image:nil style:style];
    [self showToast:toast duration:duration position:position completion:nil];
}

- (void)makeToast:(NSString *)message duration:(NSTimeInterval)duration position:(id)position title:(NSString *)title image:(UIImage *)image style:(CSToastStyle *)style completion:(void(^)(BOOL didTap))completion {
    UIView *toast = [self toastViewForMessage:message title:title image:image style:style];
    [self showToast:toast duration:duration position:position completion:completion];
}

#pragma mark - Show Toast Methods

- (void)showToast:(UIView *)toast {
    [self showToast:toast duration:[CSToastManager defaultDuration] position:[CSToastManager defaultPosition] completion:nil];
}

- (void)showToast:(UIView *)toast duration:(NSTimeInterval)duration position:(id)position completion:(void(^)(BOOL didTap))completion {
    // sanity
    if (toast == nil) return;
    
    // store the completion block on the toast view
    objc_setAssociatedObject(toast, &CSToastCompletionKey, completion, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    if ([CSToastManager isQueueEnabled] && [self.cs_activeToasts count] > 0) {
        // we're about to queue this toast view so we need to store the duration and position as well
        objc_setAssociatedObject(toast, &CSToastDurationKey, @(duration), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(toast, &CSToastPositionKey, position, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        
        // enqueue
        [self.cs_toastQueue addObject:toast];
    } else {
        // present
        [self cs_showToast:toast duration:duration position:position];
    }
}

#pragma mark - Hide Toast Methods

- (void)hideToast {
    [self hideToast:[[self cs_activeToasts] firstObject]];
}

- (void)hideToast:(UIView *)toast {
    // sanity
    if (!toast || ![[self cs_activeToasts] containsObject:toast]) return;
    
    [self cs_hideToast:toast];
}

- (void)hideAllToasts {
    [self hideAllToasts:NO clearQueue:YES];
}

- (void)hideAllToasts:(BOOL)includeActivity clearQueue:(BOOL)clearQueue {
    if (clearQueue) {
        [self clearToastQueue];
    }
    
    for (UIView *toast in [self cs_activeToasts]) {
        [self hideToast:toast];
    }
    
    if (includeActivity) {
        [self hideToastActivity];
    }
}

- (void)clearToastQueue {
    [[self cs_toastQueue] removeAllObjects];
}

#pragma mark - Private Show/Hide Methods

- (void)cs_showToast:(UIView *)toast duration:(NSTimeInterval)duration position:(id)position {
    toast.center = [self cs_centerPointForPosition:position withToast:toast];
    toast.alpha = 0.0;
    
    if ([CSToastManager isTapToDismissEnabled]) {
        UITapGestureRecognizer *recognizer = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(cs_handleToastTapped:)];
        [toast addGestureRecognizer:recognizer];
        toast.userInteractionEnabled = YES;
        toast.exclusiveTouch = YES;
    }
    
    [[self cs_activeToasts] addObject:toast];
    
    [self addSubview:toast];
    
    [UIView animateWithDuration:[[CSToastManager sharedStyle] fadeDuration]
                          delay:0.0
                        options:(UIViewAnimationOptionCurveEaseOut | UIViewAnimationOptionAllowUserInteraction)
                     animations:^{
                         toast.alpha = 1.0;
                     } completion:^(BOOL finished) {
                         NSTimer *timer = [NSTimer timerWithTimeInterval:duration target:self selector:@selector(cs_toastTimerDidFinish:) userInfo:toast repeats:NO];
                         [[NSRunLoop mainRunLoop] addTimer:timer forMode:NSRunLoopCommonModes];
                         objc_setAssociatedObject(toast, &CSToastTimerKey, timer, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                     }];
}

- (void)cs_hideToast:(UIView *)toast {
    [self cs_hideToast:toast fromTap:NO];
}
    
- (void)cs_hideToast:(UIView *)toast fromTap:(BOOL)fromTap {
    NSTimer *timer = (NSTimer *)objc_getAssociatedObject(toast, &CSToastTimerKey);
    [timer invalidate];
    
    [UIView animateWithDuration:[[CSToastManager sharedStyle] fadeDuration]
                          delay:0.0
                        options:(UIViewAnimationOptionCurveEaseIn | UIViewAnimationOptionBeginFromCurrentState)
                     animations:^{
                         toast.alpha = 0.0;
                     } completion:^(BOOL finished) {
                         [toast removeFromSuperview];
                         
                         // remove
                         [[self cs_activeToasts] removeObject:toast];
                         
                         // execute the completion block, if necessary
                         void (^completion)(BOOL didTap) = objc_getAssociatedObject(toast, &CSToastCompletionKey);
                         if (completion) {
                             completion(fromTap);
                         }
                         
                         if ([self.cs_toastQueue count] > 0) {
                             // dequeue
                             UIView *nextToast = [[self cs_toastQueue] firstObject];
                             [[self cs_toastQueue] removeObjectAtIndex:0];
                             
                             // present the next toast
                             NSTimeInterval duration = [objc_getAssociatedObject(nextToast, &CSToastDurationKey) doubleValue];
                             id position = objc_getAssociatedObject(nextToast, &CSToastPositionKey);
                             [self cs_showToast:nextToast duration:duration position:position];
                         }
                     }];
}

#pragma mark - View Construction

- (UIView *)toastViewForMessage:(NSString *)message title:(NSString *)title image:(UIImage *)image style:(CSToastStyle *)style {
    // sanity
    if (message == nil && title == nil && image == nil) return nil;
    
    // default to the shared style
    if (style == nil) {
        style = [CSToastManager sharedStyle];
    }
    
    // dynamically build a toast view with any combination of message, title, & image
    UILabel *messageLabel = nil;
    UILabel *titleLabel = nil;
    UIImageView *imageView = nil;
    
    UIView *wrapperView = [[UIView alloc] init];
    wrapperView.autoresizingMask = (UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin);
    wrapperView.layer.cornerRadius = style.cornerRadius;
    
    if (style.displayShadow) {
        wrapperView.layer.shadowColor = style.shadowColor.CGColor;
        wrapperView.layer.shadowOpacity = style.shadowOpacity;
        wrapperView.layer.shadowRadius = style.shadowRadius;
        wrapperView.layer.shadowOffset = style.shadowOffset;
    }
    
    wrapperView.backgroundColor = style.backgroundColor;
    
    if(image != nil) {
        imageView = [[UIImageView alloc] initWithImage:image];
        imageView.contentMode = UIViewContentModeScaleAspectFit;
        imageView.frame = CGRectMake(style.horizontalPadding, style.verticalPadding, style.imageSize.width, style.imageSize.height);
    }
    
    CGRect imageRect = CGRectZero;
    
    if(imageView != nil) {
        imageRect.origin.x = style.horizontalPadding;
        imageRect.origin.y = style.verticalPadding;
        imageRect.size.width = imageView.bounds.size.width;
        imageRect.size.height = imageView.bounds.size.height;
    }
    
    if (title != nil) {
        titleLabel = [[UILabel alloc] init];
        titleLabel.numberOfLines = style.titleNumberOfLines;
        titleLabel.font = style.titleFont;
        titleLabel.textAlignment = style.titleAlignment;
        titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        titleLabel.textColor = style.titleColor;
        titleLabel.backgroundColor = [UIColor clearColor];
        titleLabel.alpha = 1.0;
        titleLabel.text = title;
        
        // size the title label according to the length of the text
        CGSize maxSizeTitle = CGSizeMake((self.bounds.size.width * style.maxWidthPercentage) - imageRect.size.width, self.bounds.size.height * style.maxHeightPercentage);
        CGSize expectedSizeTitle = [titleLabel sizeThatFits:maxSizeTitle];
        // UILabel can return a size larger than the max size when the number of lines is 1
        expectedSizeTitle = CGSizeMake(MIN(maxSizeTitle.width, expectedSizeTitle.width), MIN(maxSizeTitle.height, expectedSizeTitle.height));
        titleLabel.frame = CGRectMake(0.0, 0.0, expectedSizeTitle.width, expectedSizeTitle.height);
    }
    
    if (message != nil) {
        messageLabel = [[UILabel alloc] init];
        messageLabel.numberOfLines = style.messageNumberOfLines;
        messageLabel.font = style.messageFont;
        messageLabel.textAlignment = style.messageAlignment;
        messageLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        messageLabel.textColor = style.messageColor;
        messageLabel.backgroundColor = [UIColor clearColor];
        messageLabel.alpha = 1.0;
        messageLabel.text = message;
        
        CGSize maxSizeMessage = CGSizeMake((self.bounds.size.width * style.maxWidthPercentage) - imageRect.size.width, self.bounds.size.height * style.maxHeightPercentage);
        CGSize expectedSizeMessage = [messageLabel sizeThatFits:maxSizeMessage];
        // UILabel can return a size larger than the max size when the number of lines is 1
        expectedSizeMessage = CGSizeMake(MIN(maxSizeMessage.width, expectedSizeMessage.width), MIN(maxSizeMessage.height, expectedSizeMessage.height));
        messageLabel.frame = CGRectMake(0.0, 0.0, expectedSizeMessage.width, expectedSizeMessage.height);
    }
    
    CGRect titleRect = CGRectZero;
    
    if(titleLabel != nil) {
        titleRect.origin.x = imageRect.origin.x + imageRect.size.width + style.horizontalPadding;
        titleRect.origin.y = style.verticalPadding;
        titleRect.size.width = titleLabel.bounds.size.width;
        titleRect.size.height = titleLabel.bounds.size.height;
    }
    
    CGRect messageRect = CGRectZero;
    
    if(messageLabel != nil) {
        messageRect.origin.x = imageRect.origin.x + imageRect.size.width + style.horizontalPadding;
        messageRect.origin.y = titleRect.origin.y + titleRect.size.height + style.verticalPadding;
        messageRect.size.width = messageLabel.bounds.size.width;
        messageRect.size.height = messageLabel.bounds.size.height;
    }
    
    CGFloat longerWidth = MAX(titleRect.size.width, messageRect.size.width);
    CGFloat longerX = MAX(titleRect.origin.x, messageRect.origin.x);
    
    // Wrapper width uses the longerWidth or the image width, whatever is larger. Same logic applies to the wrapper height.
    CGFloat wrapperWidth = MAX((imageRect.size.width + (style.horizontalPadding * 2.0)), (longerX + longerWidth + style.horizontalPadding));
    CGFloat wrapperHeight = MAX((messageRect.origin.y + messageRect.size.height + style.verticalPadding), (imageRect.size.height + (style.verticalPadding * 2.0)));
    
    wrapperView.frame = CGRectMake(0.0, 0.0, wrapperWidth, wrapperHeight);
    
    if(titleLabel != nil) {
        titleLabel.frame = titleRect;
        [wrapperView addSubview:titleLabel];
    }
    
    if(messageLabel != nil) {
        messageLabel.frame = messageRect;
        [wrapperView addSubview:messageLabel];
    }
    
    if(imageView != nil) {
        [wrapperView addSubview:imageView];
    }
    
    return wrapperView;
}

#pragma mark - Storage

- (NSMutableArray *)cs_activeToasts {
    NSMutableArray *cs_activeToasts = objc_getAssociatedObject(self, &CSToastActiveKey);
    if (cs_activeToasts == nil) {
        cs_activeToasts = [[NSMutableArray alloc] init];
        objc_setAssociatedObject(self, &CSToastActiveKey, cs_activeToasts, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return cs_activeToasts;
}

- (NSMutableArray *)cs_toastQueue {
    NSMutableArray *cs_toastQueue = objc_getAssociatedObject(self, &CSToastQueueKey);
    if (cs_toastQueue == nil) {
        cs_toastQueue = [[NSMutableArray alloc] init];
        objc_setAssociatedObject(self, &CSToastQueueKey, cs_toastQueue, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return cs_toastQueue;
}

#pragma mark - Events

- (void)cs_toastTimerDidFinish:(NSTimer *)timer {
    [self cs_hideToast:(UIView *)timer.userInfo];
}

- (void)cs_handleToastTapped:(UITapGestureRecognizer *)recognizer {
    UIView *toast = recognizer.view;
    NSTimer *timer = (NSTimer *)objc_getAssociatedObject(toast, &CSToastTimerKey);
    [timer invalidate];
    
    [self cs_hideToast:toast fromTap:YES];
}

#pragma mark - Activity Methods

- (void)makeToastActivity:(id)position {
    // sanity
    UIView *existingActivityView = (UIView *)objc_getAssociatedObject(self, &CSToastActivityViewKey);
    if (existingActivityView != nil) return;
    
    CSToastStyle *style = [CSToastManager sharedStyle];
    
    UIView *activityView = [[UIView alloc] initWithFrame:CGRectMake(0.0, 0.0, style.activitySize.width, style.activitySize.height)];
    activityView.center = [self cs_centerPointForPosition:position withToast:activityView];
    activityView.backgroundColor = style.backgroundColor;
    activityView.alpha = 0.0;
    activityView.autoresizingMask = (UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin);
    activityView.layer.cornerRadius = style.cornerRadius;
    
    if (style.displayShadow) {
        activityView.layer.shadowColor = style.shadowColor.CGColor;
        activityView.layer.shadowOpacity = style.shadowOpacity;
        activityView.layer.shadowRadius = style.shadowRadius;
        activityView.layer.shadowOffset = style.shadowOffset;
    }
    
    UIActivityIndicatorView *activityIndicatorView = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhiteLarge];
    activityIndicatorView.center = CGPointMake(activityView.bounds.size.width / 2, activityView.bounds.size.height / 2);
    [activityView addSubview:activityIndicatorView];
    [activityIndicatorView startAnimating];
    
    // associate the activity view with self
    objc_setAssociatedObject (self, &CSToastActivityViewKey, activityView, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    [self addSubview:activityView];
    
    [UIView animateWithDuration:style.fadeDuration
                          delay:0.0
                        options:UIViewAnimationOptionCurveEaseOut
                     animations:^{
                         activityView.alpha = 1.0;
                     } completion:nil];
}

- (void)hideToastActivity {
    UIView *existingActivityView = (UIView *)objc_getAssociatedObject(self, &CSToastActivityViewKey);
    if (existingActivityView != nil) {
        [UIView animateWithDuration:[[CSToastManager sharedStyle] fadeDuration]
                              delay:0.0
                            options:(UIViewAnimationOptionCurveEaseIn | UIViewAnimationOptionBeginFromCurrentState)
                         animations:^{
                             existingActivityView.alpha = 0.0;
                         } completion:^(BOOL finished) {
                             [existingActivityView removeFromSuperview];
                             objc_setAssociatedObject (self, &CSToastActivityViewKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                         }];
    }
}

#pragma mark - Helpers

- (CGPoint)cs_centerPointForPosition:(id)point withToast:(UIView *)toast {
    CSToastStyle *style = [CSToastManager sharedStyle];
    
    UIEdgeInsets safeInsets = UIEdgeInsetsZero;
    if (@available(iOS 11.0, *)) {
        safeInsets = self.safeAreaInsets;
    }
    
    CGFloat topPadding = style.verticalPadding + safeInsets.top;
    CGFloat bottomPadding = style.verticalPadding + safeInsets.bottom;
    
    if([point isKindOfClass:[NSString class]]) {
        if([point caseInsensitiveCompare:CSToastPositionTop] == NSOrderedSame) {
            return CGPointMake(self.bounds.size.width / 2.0, (toast.frame.size.height / 2.0) + topPadding);
        } else if([point caseInsensitiveCompare:CSToastPositionCenter] == NSOrderedSame) {
            return CGPointMake(self.bounds.size.width / 2.0, self.bounds.size.height / 2.0);
        }
    } else if ([point isKindOfClass:[NSValue class]]) {
        return [point CGPointValue];
    }
    
    // default to bottom
    return CGPointMake(self.bounds.size.width / 2.0, (self.bounds.size.height - (toast.frame.size.height / 2.0)) - bottomPadding);
}

@end

@implementation CSToastStyle

#pragma mark - Constructors

- (instancetype)initWithDefaultStyle {
    self = [super init];
    if (self) {
        self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.8];
        self.titleColor = [UIColor whiteColor];
        self.messageColor = [UIColor whiteColor];
        self.maxWidthPercentage = 0.8;
        self.maxHeightPercentage = 0.8;
        self.horizontalPadding = 10.0;
        self.verticalPadding = 10.0;
        self.cornerRadius = 10.0;
        self.titleFont = [UIFont boldSystemFontOfSize:16.0];
        self.messageFont = [UIFont systemFontOfSize:16.0];
        self.titleAlignment = NSTextAlignmentLeft;
        self.messageAlignment = NSTextAlignmentLeft;
        self.titleNumberOfLines = 0;
        self.messageNumberOfLines = 0;
        self.displayShadow = NO;
        self.shadowOpacity = 0.8;
        self.shadowRadius = 6.0;
        self.shadowOffset = CGSizeMake(4.0, 4.0);
        self.imageSize = CGSizeMake(80.0, 80.0);
        self.activitySize = CGSizeMake(100.0, 100.0);
        self.fadeDuration = 0.2;
    }
    return self;
}

- (void)setMaxWidthPercentage:(CGFloat)maxWidthPercentage {
    _maxWidthPercentage = MAX(MIN(maxWidthPercentage, 1.0), 0.0);
}

- (void)setMaxHeightPercentage:(CGFloat)maxHeightPercentage {
    _maxHeightPercentage = MAX(MIN(maxHeightPercentage, 1.0), 0.0);
}

- (instancetype)init NS_UNAVAILABLE {
    return nil;
}


// ===== AFP33 v3.3.28-ci restored selectors =====
- (id)backgroundColor {
    // AFP33 L1 | addr 0xe1624 | CSToastStyle -[backgroundColor]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/backgroundColor.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID CSToastStyle::backgroundColor(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x10);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setBackgroundColor:(id)a0 {
    // AFP33 L1 | addr 0xe1640 | CSToastStyle -[setBackgroundColor:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setBackgroundColor_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setBackgroundColor_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x10) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)titleColor {
    // AFP33 L1 | addr 0xe1674 | CSToastStyle -[titleColor]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/titleColor.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID CSToastStyle::titleColor(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x18);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setTitleColor:(id)a0 {
    // AFP33 L1 | addr 0xe1690 | CSToastStyle -[setTitleColor:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setTitleColor_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setTitleColor_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x18) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)messageColor {
    // AFP33 L1 | addr 0xe16c4 | CSToastStyle -[messageColor]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/messageColor.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID CSToastStyle::messageColor(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x20);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMessageColor:(id)a0 {
    // AFP33 L1 | addr 0xe16e0 | CSToastStyle -[setMessageColor:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setMessageColor_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setMessageColor_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x20) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)maxWidthPercentage {
    // AFP33 L1 | addr 0xe1714 | CSToastStyle -[maxWidthPercentage]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/maxWidthPercentage.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::maxWidthPercentage(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x28);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)maxHeightPercentage {
    // AFP33 L1 | addr 0xe1730 | CSToastStyle -[maxHeightPercentage]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/maxHeightPercentage.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::maxHeightPercentage(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x30);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (id)horizontalPadding {
    // AFP33 L1 | addr 0xe174c | CSToastStyle -[horizontalPadding]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/horizontalPadding.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::horizontalPadding(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x38);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setHorizontalPadding:(id)a0 {
    // AFP33 L1 | addr 0xe1768 | CSToastStyle -[setHorizontalPadding:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setHorizontalPadding_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setHorizontalPadding_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x38) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)verticalPadding {
    // AFP33 L1 | addr 0xe178c | CSToastStyle -[verticalPadding]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/verticalPadding.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::verticalPadding(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x40);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setVerticalPadding:(id)a0 {
    // AFP33 L1 | addr 0xe17a8 | CSToastStyle -[setVerticalPadding:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setVerticalPadding_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setVerticalPadding_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x40) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)cornerRadius {
    // AFP33 L1 | addr 0xe17cc | CSToastStyle -[cornerRadius]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/cornerRadius.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::cornerRadius(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x48);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setCornerRadius:(id)a0 {
    // AFP33 L1 | addr 0xe17e8 | CSToastStyle -[setCornerRadius:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setCornerRadius_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setCornerRadius_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x48) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)titleFont {
    // AFP33 L1 | addr 0xe180c | CSToastStyle -[titleFont]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/titleFont.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID CSToastStyle::titleFont(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x50);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setTitleFont:(id)a0 {
    // AFP33 L1 | addr 0xe1828 | CSToastStyle -[setTitleFont:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setTitleFont_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setTitleFont_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x50) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)messageFont {
    // AFP33 L1 | addr 0xe185c | CSToastStyle -[messageFont]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/messageFont.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID CSToastStyle::messageFont(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x58);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMessageFont:(id)a0 {
    // AFP33 L1 | addr 0xe1878 | CSToastStyle -[setMessageFont:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setMessageFont_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setMessageFont_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x58) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)titleAlignment {
    // AFP33 L1 | addr 0xe18ac | CSToastStyle -[titleAlignment]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/titleAlignment.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long CSToastStyle::titleAlignment(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x60);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setTitleAlignment:(id)a0 {
    // AFP33 L1 | addr 0xe18c8 | CSToastStyle -[setTitleAlignment:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setTitleAlignment_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setTitleAlignment_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x60) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)messageAlignment {
    // AFP33 L1 | addr 0xe18ec | CSToastStyle -[messageAlignment]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/messageAlignment.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long CSToastStyle::messageAlignment(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x68);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMessageAlignment:(id)a0 {
    // AFP33 L1 | addr 0xe1908 | CSToastStyle -[setMessageAlignment:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setMessageAlignment_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setMessageAlignment_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x68) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)titleNumberOfLines {
    // AFP33 L1 | addr 0xe192c | CSToastStyle -[titleNumberOfLines]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/titleNumberOfLines.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long CSToastStyle::titleNumberOfLines(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x70);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setTitleNumberOfLines:(id)a0 {
    // AFP33 L1 | addr 0xe1948 | CSToastStyle -[setTitleNumberOfLines:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setTitleNumberOfLines_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setTitleNumberOfLines_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x70) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)messageNumberOfLines {
    // AFP33 L1 | addr 0xe196c | CSToastStyle -[messageNumberOfLines]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/messageNumberOfLines.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // long_long CSToastStyle::messageNumberOfLines(ID param_1,SEL param_2)
    //
    // {
    //   return *(long_long *)(param_1 + 0x78);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setMessageNumberOfLines:(id)a0 {
    // AFP33 L1 | addr 0xe1988 | CSToastStyle -[setMessageNumberOfLines:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setMessageNumberOfLines_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setMessageNumberOfLines_(ID param_1,SEL param_2,long_long param_3)
    //
    // {
    //   *(long_long *)(param_1 + 0x78) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)displayShadow {
    // AFP33 L1 | addr 0xe19ac | CSToastStyle -[displayShadow]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/displayShadow.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // bool CSToastStyle::displayShadow(ID param_1,SEL param_2)
    //
    // {
    //   return *(byte *)(param_1 + 8) & 1;
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setDisplayShadow:(id)a0 {
    // AFP33 L1 | addr 0xe19cc | CSToastStyle -[setDisplayShadow:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setDisplayShadow_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x14 bytes */
    //
    // void CSToastStyle::setDisplayShadow_(ID param_1,SEL param_2,bool param_3)
    //
    // {
    //   *(byte *)(param_1 + 8) = (byte)param_3 & 1;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)shadowColor {
    // AFP33 L1 | addr 0xe19f4 | CSToastStyle -[shadowColor]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/shadowColor.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // ID CSToastStyle::shadowColor(ID param_1,SEL param_2)
    //
    // {
    //   return *(ID *)(param_1 + 0x80);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setShadowColor:(id)a0 {
    // AFP33 L1 | addr 0xe1a10 | CSToastStyle -[setShadowColor:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setShadowColor_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setShadowColor_(ID param_1,SEL param_2,ID param_3)
    //
    // {
    //   *(ID *)(param_1 + 0x80) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)shadowOpacity {
    // AFP33 L1 | addr 0xe1a44 | CSToastStyle -[shadowOpacity]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/shadowOpacity.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::shadowOpacity(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x88);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setShadowOpacity:(id)a0 {
    // AFP33 L1 | addr 0xe1a60 | CSToastStyle -[setShadowOpacity:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setShadowOpacity_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setShadowOpacity_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x88) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)shadowRadius {
    // AFP33 L1 | addr 0xe1a84 | CSToastStyle -[shadowRadius]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/shadowRadius.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::shadowRadius(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x90);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setShadowRadius:(id)a0 {
    // AFP33 L1 | addr 0xe1aa0 | CSToastStyle -[setShadowRadius:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setShadowRadius_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setShadowRadius_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x90) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)shadowOffset {
    // AFP33 L1 | addr 0xe1ac4 | CSToastStyle -[shadowOffset]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/shadowOffset.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // CGSize CSToastStyle::shadowOffset(ID param_1,SEL param_2)
    //
    // {
    //   return *(CGSize *)(param_1 + 0xa0);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setShadowOffset:(id)a0 {
    // AFP33 L1 | addr 0xe1aec | CSToastStyle -[setShadowOffset:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setShadowOffset_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x20 bytes */
    //
    // void CSToastStyle::setShadowOffset_(ID param_1,SEL param_2,CGSize param_3)
    //
    // {
    //   *(double *)(param_1 + 0xa8) = param_3.field1_0x8;
    //   *(double *)(param_1 + 0xa0) = param_3.field0_0x0;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)imageSize {
    // AFP33 L1 | addr 0xe1b14 | CSToastStyle -[imageSize]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/imageSize.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // CGSize CSToastStyle::imageSize(ID param_1,SEL param_2)
    //
    // {
    //   return *(CGSize *)(param_1 + 0xb0);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setImageSize:(id)a0 {
    // AFP33 L1 | addr 0xe1b3c | CSToastStyle -[setImageSize:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setImageSize_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x20 bytes */
    //
    // void CSToastStyle::setImageSize_(ID param_1,SEL param_2,CGSize param_3)
    //
    // {
    //   *(double *)(param_1 + 0xb8) = param_3.field1_0x8;
    //   *(double *)(param_1 + 0xb0) = param_3.field0_0x0;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)activitySize {
    // AFP33 L1 | addr 0xe1b64 | CSToastStyle -[activitySize]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/activitySize.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // CGSize CSToastStyle::activitySize(ID param_1,SEL param_2)
    //
    // {
    //   return *(CGSize *)(param_1 + 0xc0);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setActivitySize:(id)a0 {
    // AFP33 L1 | addr 0xe1b8c | CSToastStyle -[setActivitySize:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setActivitySize_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x20 bytes */
    //
    // void CSToastStyle::setActivitySize_(ID param_1,SEL param_2,CGSize param_3)
    //
    // {
    //   *(double *)(param_1 + 200) = param_3.field1_0x8;
    //   *(double *)(param_1 + 0xc0) = param_3.field0_0x0;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

- (id)fadeDuration {
    // AFP33 L1 | addr 0xe1bb4 | CSToastStyle -[fadeDuration]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/fadeDuration.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x10 bytes */
    //
    // double CSToastStyle::fadeDuration(ID param_1,SEL param_2)
    //
    // {
    //   return *(double *)(param_1 + 0x98);
    // }
    //
    // ---- end pseudocode ----
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
    return nil;
}

- (void)setFadeDuration:(id)a0 {
    // AFP33 L1 | addr 0xe1bd0 | CSToastStyle -[setFadeDuration:]
    // evidence: capture/decompiled-arm64/objc-methods/CSToastStyle/setFadeDuration_.c
    // ---- Ghidra pseudocode (verbatim) ----
    //
    // /* Function Stack Size: 0x18 bytes */
    //
    // void CSToastStyle::setFadeDuration_(ID param_1,SEL param_2,double param_3)
    //
    // {
    //   *(double *)(param_1 + 0x98) = param_3;
    //   return;
    // }
    //
    // ---- end pseudocode ----
    (void)a0;
    // TODO: 行为未还原（结构占位，可编译）。完整伪代码见 evidence 路径。
}

@end

@interface CSToastManager ()

@property (strong, nonatomic) CSToastStyle *sharedStyle;
@property (assign, nonatomic, getter=isTapToDismissEnabled) BOOL tapToDismissEnabled;
@property (assign, nonatomic, getter=isQueueEnabled) BOOL queueEnabled;
@property (assign, nonatomic) NSTimeInterval defaultDuration;
@property (strong, nonatomic) id defaultPosition;

@end

@implementation CSToastManager

#pragma mark - Constructors

+ (instancetype)sharedManager {
    static CSToastManager *_sharedManager = nil;
    static dispatch_once_t oncePredicate;
    dispatch_once(&oncePredicate, ^{
        _sharedManager = [[self alloc] init];
    });
    
    return _sharedManager;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        self.sharedStyle = [[CSToastStyle alloc] initWithDefaultStyle];
        self.tapToDismissEnabled = YES;
        self.queueEnabled = NO;
        self.defaultDuration = 3.0;
        self.defaultPosition = CSToastPositionBottom;
    }
    return self;
}

#pragma mark - Singleton Methods

+ (void)setSharedStyle:(CSToastStyle *)sharedStyle {
    [[self sharedManager] setSharedStyle:sharedStyle];
}

+ (CSToastStyle *)sharedStyle {
    return [[self sharedManager] sharedStyle];
}

+ (void)setTapToDismissEnabled:(BOOL)tapToDismissEnabled {
    [[self sharedManager] setTapToDismissEnabled:tapToDismissEnabled];
}

+ (BOOL)isTapToDismissEnabled {
    return [[self sharedManager] isTapToDismissEnabled];
}

+ (void)setQueueEnabled:(BOOL)queueEnabled {
    [[self sharedManager] setQueueEnabled:queueEnabled];
}

+ (BOOL)isQueueEnabled {
    return [[self sharedManager] isQueueEnabled];
}

+ (void)setDefaultDuration:(NSTimeInterval)duration {
    [[self sharedManager] setDefaultDuration:duration];
}

+ (NSTimeInterval)defaultDuration {
    return [[self sharedManager] defaultDuration];
}

+ (void)setDefaultPosition:(id)position {
    if ([position isKindOfClass:[NSString class]] || [position isKindOfClass:[NSValue class]]) {
        [[self sharedManager] setDefaultPosition:position];
    }
}

+ (id)defaultPosition {
    return [[self sharedManager] defaultPosition];
}

@end
