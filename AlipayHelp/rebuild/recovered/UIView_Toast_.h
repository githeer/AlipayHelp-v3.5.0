// 恢复自 AntForestPort-v3.3.28-ci.dylib 符号表（只读静态取证）
// 方法签名有符号证据；参数/返回类型无证据，以 id 占位并标注 TODO。
// 本文件不含目标项目原始代码，不含 UI 文案/图标/资源。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface UIView(Toast) : NSObject

#pragma mark - Instance methods
- (id)clearToastQueue;  // TODO: 返回类型未从静态证据恢复
- (id)cs_activeToasts;  // TODO: 返回类型未从静态证据恢复
- (id)cs_centerPointForPosition:(id)arg0 withToast:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)cs_handleToastTapped:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)cs_hideToast:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)cs_hideToast:(id)arg0 fromTap:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)cs_showToast:(id)arg0 duration:(id)arg1 position:(id)arg2;  // TODO: 参数/返回类型未从静态证据恢复
- (id)cs_toastQueue;  // TODO: 返回类型未从静态证据恢复
- (id)cs_toastTimerDidFinish:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)hideAllToasts;  // TODO: 返回类型未从静态证据恢复
- (id)hideAllToasts:(id)arg0 clearQueue:(id)arg1;  // TODO: 参数/返回类型未从静态证据恢复
- (id)hideToast;  // TODO: 返回类型未从静态证据恢复
- (id)hideToast:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)hideToastActivity;  // TODO: 返回类型未从静态证据恢复
- (id)makeToast:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)makeToast:(id)arg0 duration:(id)arg1 position:(id)arg2;  // TODO: 参数/返回类型未从静态证据恢复
- (id)makeToast:(id)arg0 duration:(id)arg1 position:(id)arg2 style:(id)arg3;  // TODO: 参数/返回类型未从静态证据恢复
- (id)makeToast:(id)arg0 duration:(id)arg1 position:(id)arg2 title:(id)arg3 image:(id)arg4 style:(id)arg5 completion:(id)arg6;  // TODO: 参数/返回类型未从静态证据恢复
- (id)makeToastActivity:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)showToast:(id)arg0;  // TODO: 参数/返回类型未从静态证据恢复
- (id)showToast:(id)arg0 duration:(id)arg1 position:(id)arg2 completion:(id)arg3;  // TODO: 参数/返回类型未从静态证据恢复
- (id)toastViewForMessage:(id)arg0 title:(id)arg1 image:(id)arg2 style:(id)arg3;  // TODO: 参数/返回类型未从静态证据恢复

@end
