#!/bin/sh
# v4.0.12 merge gate: settings rows, AFV4Modules wiring, and scenario anchors.
set -e
ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT_DIR"

fail() { echo "[v4012-settings] FAILED: $1"; exit 1; }

# 1) Settings rows: v4 group title + 7 keys, support-agri / make-snack rows.
grep -q 'v4 新移植' RecoveredV3328/classes/AFP33Support.h || fail "missing v4 settings section"
for key in enableEggDonation enableParcelJourney enableMinerTrial enableYouthPrivilege \
           enableDelegatedRepoll enableCloseH5AfterTask enableNetCapture; do
  grep -q "$key" RecoveredV3328/classes/AFP33Support.h || fail "missing settings row: $key"
done
grep -q 'enableSupportAgri' RecoveredV3328/classes/AFP33Support.h || fail "missing support-agri row"
grep -q 'enableMakeSnack' RecoveredV3328/classes/AFP33Support.h || fail "missing make-snack row"
grep -q 'enableOceanCleanStrangers' RecoveredV3328/classes/AFP33Support.h || fail "missing ocean-stranger row"

# 2) Settings panel: import AFV4Modules and fall back to it for v4 keys.
grep -q 'AFV4Modules.h' RecoveredV3328/classes/AntForestGoddessSettingsPanel.m || fail "panel missing AFV4Modules import"
grep -qF '[[AFV4Modules shared] setValue' RecoveredV3328/classes/AntForestGoddessSettingsPanel.m \
  || fail "panel missing KVC fallback to AFV4Modules"

# 3) AFV4Modules: daily state, egg donation, kitchen, close-container, net capture.
grep -q 'markDone:' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing markDone:"
grep -q 'handleActivityInfoResponse:' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing activity-info handler"
grep -q 'runEggDonationIfPossible' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing egg-donation entry"
grep -q 'v4actinfo' RecoveredV4012/classes/AFV4Modules.m || fail "egg listActivityInfo tag missing (expect v4actinfo)"
grep -q 'com.alipay.antfarm.getCharityAccount' RecoveredV4012/classes/AFV4Modules.m || fail "egg entry must start with getCharityAccount"
grep -q 'v4charity' RecoveredV4012/classes/AFV4Modules.m || fail "egg entry tag missing (expect v4charity)"
grep -q 'com.alipay.antfarm.listActivityInfo' RecoveredV4012/classes/AFV4Modules.m \
  || fail "charity handler must chain to listActivityInfo"
grep -q 'closeTopH5ContainerIfNeeded' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing closeTopH5ContainerIfNeeded"
grep -q 'afp_net_' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing afp_net_ log naming"
grep -q 'afv4_writeNetCapture' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing net-capture writer"
grep -q 'handleKitchenEnterResponse:' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing kitchen handler"
grep -q 'afv4_sendMakeSnackCount' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing make-snack sender"
grep -q 'resultCode' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing resultCode key"
grep -q '@"memo"' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing memo key"
# 捐蛋回执按二进制键判定（0x1436c8=memo / 0x1436a8=resultDesc / 0x142ac8=SUCCESS / 0x145408=100）。
grep -q 'afv4_findValue:@"memo"' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing donation memo key"
grep -q '@"100"' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing donation resultCode 100"
grep -q 'snackCount' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing snackCount key"

# 4) Support-agri (certificate / scratch-card) full chain.
grep -q 'runSupportAgriIfPossible' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing runSupportAgriIfPossible"
grep -q 'com.alipay.antorchard.orchardLazyIndex' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing orchardLazyIndex RPC"
grep -q 'supportAgriIndexSentAt' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing support-agri throttle state"
grep -q 'handleSupportAgriIndexResponse' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing support-agri index handler"
grep -q 'com.alipay.antorchard.claimSupportAgriReward' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing claim RPC"
grep -q 'com.alipay.antiepdrawprod.enterDrawActivityantorchard' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing enter-draw RPC"
grep -q 'supportAgriDoneDate' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing support-agri done key"
grep -q 'handleSupportAgriDrawResponse' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing draw handler"
grep -q 'com.alipay.antiepdrawprod.batchDrawantorchard' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing batch-draw RPC"
grep -q 'com.alipay.antiepdrawprod.drawantorchard' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing single-draw RPC"

# 5) Parcel journey chain.
grep -q 'runParcelJourneyIfPossible' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel entry"
grep -q 'parcelMap.queryTaskRewards' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel query RPC"
grep -q 'parcelMap.receiveAllRewards' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel receive RPC"
grep -q 'alipay.promoprod.task.listQuery' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel listQuery RPC"
grep -q 'alipay.promoprod.applet.trigger' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel applet trigger RPC"
grep -q 'handleParcelListQueryResponse' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel list handler"
# taskCenInfo 是固定 token（0x14fb88，二进制 0xe8218 / 0xe8aec 作为 %@ 实参），不是任务字段。
grep -q 'kAFV4ParcelTaskCenInfo' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel task token constant"
grep -q 'MZVPQ0DScvD6NjaPJzk8iE31OtnKddQY' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing parcel task token literal"
# 直塞判定必须带引号："immediateClaim":true（0xe8ab4），不带引号的写法永远匹配不到真实 JSON。
grep -qF 'containsString:@"\"immediateClaim\":true"' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing quoted immediateClaim check"

# 6) Youth privilege chain.
grep -q 'runYouthIfPossible' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing youth entry"
grep -q 'youthprivilege.rpc.mgw.checkIn' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing youth checkIn RPC"
grep -q 'student.queryLotteryIndex' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing youth index RPC"
grep -q 'student.multiDrawsLottery' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing youth draw RPC"
grep -q 'youthDoneDate' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing youth done date"

# 7) Miner trial + charity / soldby.
grep -q 'runMinerTrialIfPossible' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing miner entry"
grep -q 'com.alipay.goldenbean.miner.index' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing miner index RPC"
grep -q 'com.alipay.antieptask.finishTaskantorchard' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing miner finish RPC"
grep -q 'handleSoldByProjectInfoResponse' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing soldby handler"
grep -q 'v4donatesoldby' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing soldby donation tag"
grep -q 'handleCharityAccountResponse' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing charity handler"

# 8) Both PortEntry copies must trigger the v4 entries from the home-ready block.
for f in PortEntryV3328Merged.m PortEntry.m; do
  grep -q 'runEggDonationIfPossible' "$f" || fail "$f missing egg-donation trigger"
  grep -q 'runMakeSnackIfPossible' "$f" || fail "$f missing make-snack trigger"
  grep -q 'runSupportAgriIfPossible' "$f" || fail "$f missing support-agri trigger"
  grep -q 'runParcelJourneyIfPossible' "$f" || fail "$f missing parcel trigger"
  grep -q 'runYouthIfPossible' "$f" || fail "$f missing youth trigger"
  grep -q 'runMinerTrialIfPossible' "$f" || fail "$f missing miner trigger"
done

# 9) Ocean stranger blacklist (Manager side): switch, state set, three containsString hints.
grep -q 'enableOceanCleanStrangers' antforest/AntForestManager.h || fail "Manager missing ocean-stranger switch"
grep -q 'oceanStrangerUids' antforest/AntForestManagerV3328Merged.m || fail "Manager missing ocean-stranger blacklist"
grep -qF 'containsString:@"串门"' antforest/AntForestManagerV3328Merged.m || fail "Manager missing binary-matched hint"
grep -qF 'containsString:@"不是好友"' antforest/AntForestManagerV3328Merged.m || fail "Manager missing binary-matched hint"
grep -qF 'containsString:@"不是支付宝好友"' antforest/AntForestManagerV3328Merged.m || fail "Manager missing binary-matched hint"
grep -q 'NOT_FRIEND' antforest/AntForestManagerV3328Merged.m || fail "Manager missing NOT_FRIEND result code"

# 10) Background scenes / delegated repoll / page-action dispatcher.
grep -q 'runAllScenesBackground' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing background scenes"
grep -q 'queryAIFishTaskListWithForce' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules background scenes missing manager block"
grep -q 'afpAutoOpenTaskPages' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing auto-open pages"
grep -qF '!B||!B.call' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules auto-open JS bridge check drifted"
grep -q 'orchardListTask' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing delegated repoll op"
grep -q 'repollAfterDelegation' RecoveredV4012/classes/AFV4Modules.m || fail "AFV4Modules missing delegated repoll entry"
# 二进制里 runAllScenesBackground 唯一代码调用点在 checkAndTriggerPageActionsForUrl:；
# 回到前台直接跑会绕过该分发器，制造无对应页面的一次性 12 条 RPC，属于行为偏差。
if grep -q 'runAllScenesBackground' PortEntryV3328Merged.m; then fail "PortEntry must not call runAllScenesBackground directly"; fi
if grep -q 'runAllScenesBackground' PortEntry.m; then fail "PortEntry mirror must not call runAllScenesBackground directly"; fi
grep -q 'afpCheckAndTriggerPageActionsForUrl' PortEntryV3328Merged.m || fail "merged PortEntry missing page-actions wiring"
grep -q 'afpCheckAndTriggerPageActionsForUrl' PortEntry.m || fail "PortEntry mirror missing page-actions wiring"
grep -q 'claimAllVisibleRewardTaskRewardsOnWebView' RecoveredV4012/classes/AFV4Modules.m || fail "dispatcher missing reward-task claim"
grep -q 'beginRound' RecoveredV4012/classes/AFV4Modules.m || fail "beginRound missing"
grep -q 'markForestRestricted' RecoveredV4012/classes/AFV4Modules.m || fail "markForestRestricted missing"
grep -q 'handleMakeSnackResponse' RecoveredV4012/classes/AFV4Modules.m || fail "handleMakeSnackResponse missing"
grep -q 'scene = @"snack"' RecoveredV4012/classes/AFV4Modules.m || fail "snack scene missing"

# 11) dispatchResponse wiring: only Manager handleFarmResponse:, never PortEntry again.
grep -qF '[[AFV4Modules shared] dispatchResponse:dict]' antforest/AntForestManagerV3328Merged.m \
  || fail "Manager handleFarmResponse: missing AFV4 dispatchResponse wiring"
if grep -q 'dispatchResponse:value' PortEntryV3328Merged.m PortEntry.m; then
  fail "PortEntry still has the old dispatchResponse placeholder (would double-dispatch)"
fi

# 12) makeSnack 报文：version 固定字面量 + callbackId 用毫秒时间戳（证据 0x6bcd4 / 0x145888）。
grep -qF 'kAFV4MakeSnackVersion = @"1.8.2302070202.46"' RecoveredV4012/classes/AFV4Modules.m \
  || fail "makeSnack version literal missing"
grep -qF '"callbackId\":\"rpc_%@.%@_snack\"' RecoveredV4012/classes/AFV4Modules.m \
  || fail "makeSnack callbackId template missing"

# 13) kitchen 回包字段是 snackMachineInfo（CFString 0x145f88），不是 kitchen。
grep -qF 'resData[@"snackMachineInfo"]' RecoveredV4012/classes/AFV4Modules.m \
  || fail "kitchen handler must read snackMachineInfo"
grep -qF '回执里没有 snackMachineInfo' RecoveredV4012/classes/AFV4Modules.m \
  || fail "kitchen missing-snackMachineInfo stage missing"
grep -qF '饲料不足以做面包（低于保留值）' RecoveredV4012/classes/AFV4Modules.m \
  || fail "kitchen low-food stage missing"

# 14) enterKitchen 报文：callbackId 第二段用毫秒时间戳，userId 缺省空串（证据 0x6b130）。
grep -qF '"callbackId\":\"rpc_%@.%@_kitchen\"' RecoveredV4012/classes/AFV4Modules.m \
  || fail "enterKitchen callbackId template missing"
grep -qF 'mgr.myUserId ?: @""' RecoveredV4012/classes/AFV4Modules.m \
  || fail "enterKitchen userId fallback must be empty string"

# 15) ocean not-friend branch: ON -> "skip" log, OFF -> "stop" log (v4 evidence 0xbe690 vs 0xbe5f8)
grep -qF '不是支付宝好友，已拉黑跳过' antforest/AntForestManagerV3328Merged.m \
  || fail "ocean stranger skip message missing"
grep -qF '不是支付宝好友，已拉黑并停止本轮清理' antforest/AntForestManagerV3328Merged.m \
  || fail "ocean stranger stop message missing"

grep -qF 'kAFV4OrchardVersion = @"20261022.01"' RecoveredV4012/classes/AFV4Modules.m \
  || fail "orchard version constant missing"
grep -qF 'kAFV4ListActivityVersion = @"1.8.2302070202.46"' RecoveredV4012/classes/AFV4Modules.m \
  || fail "listActivity version constant missing"

grep -qF 'kAFV4MinerVersion = @"20261106.01"' RecoveredV4012/classes/AFV4Modules.m \
  || fail "miner version constant missing"
echo "v4012 settings: ok"

# ---- dispatch 分派不做开关门控（第 59 轮）：二进制 dispatchResponse: 里没有 enable* getter ----
grep -qF '分派**不**做开关判断' RecoveredV4012/classes/AFV4Modules.m \
  || fail "dispatch-no-enable-gates: parity note missing"
if grep -qF 'scene isEqualToString:@"activityInfo"] && self.enableEggDonation' RecoveredV4012/classes/AFV4Modules.m; then
  fail "dispatch-no-enable-gates: old gated dispatch branch is back"
fi

# --- v4 settings UI rows (settings panel must expose the 4.0.12 "v4 新移植" group) ---
for F in PortEntryV3328Merged.m PortEntry.m; do
  grep -qF 'v4SwitchKeys' "$F" || fail "v4 switch key table missing in $(basename "$F")"
  grep -qF 'toggleV4Switch:' "$F" || fail "v4 switch handler missing in $(basename "$F")"
  grep -qF '@"每日捐蛋"' "$F" || fail "v4 row 每日捐蛋 missing in $(basename "$F")"
  grep -qF '@"小鸡厨房 · 做面包"' "$F" || fail "v4 row 小鸡厨房 missing in $(basename "$F")"
done

# --- 3.5.3 regression: dispatchResponse must use the bounded single-pass scene scan ---
grep -qF 'afv4_sceneKeysInResponse' RecoveredV4012/classes/AFV4Modules.m || fail "bounded scene scan missing (full-tree recursion is back)"
if grep -qF 'afv4_findValue:@"charityRecords" inObject:dict depth:0' RecoveredV4012/classes/AFV4Modules.m; then
  fail "dispatchResponse went back to per-key full-tree recursion"
fi

# --- 3.5.4: 日志面板按 4.0.12 的「全部/森林/庄园/农场」四 tab 分类 ---
for F in PortEntryV3328Merged.m PortEntry.m; do
  grep -qF '@"全部记录"' "$F" || fail "log tab 全部记录 missing in $(basename "$F")"
  grep -qF '@"森林记录"' "$F" || fail "log tab 森林记录 missing in $(basename "$F")"
  grep -qF '@"庄园记录"' "$F" || fail "log tab 庄园记录 missing in $(basename "$F")"
  grep -qF '@"农场记录"' "$F" || fail "log tab 农场记录 missing in $(basename "$F")"
  grep -qF 'afLogCategoryForLine' "$F" || fail "log category classifier missing in $(basename "$F")"
  grep -qF '暂无庄园日志' "$F" || fail "log empty state 庄园 missing in $(basename "$F")"
done

# --- 3.5.5: 保活倒计时归一化 + 庄园投喂日志去重 ---
grep -qF 'AFKeepAliveDurationText' antforest/BackgroundKeepAlive.m || fail "keepalive duration formatter missing"
grep -qF '系统剩余=%@' antforest/BackgroundKeepAlive.m || fail "keepalive log line lost system-remaining field"
if grep -qF '剩余后台时间=%.0f 秒' antforest/BackgroundKeepAlive.m; then
  fail "keepalive went back to printing backgroundTimeRemaining with %.0f (DBL_MAX)"
fi
grep -qF 'sLastManorFeedLogAt' antforest/AntForestManagerV3328Merged.m || fail "manor feed log dedupe missing"

# --- 3.5.7: 森林寻宝/领奖励 单任务冷却（本轮 1 次、同日失败即跳过） ---
grep -qF 'NSInteger maxRetries = isLotteryOrRewardTask ? 1' antforest/AntForestManagerV3328Merged.m || fail "lottery/reward single-attempt cap missing"
grep -qF 'isLotteryOrRewardTask' antforest/AntForestManagerV3328Merged.m || fail "isLotteryOrRewardTask flag missing"
grep -qF 'restoredFailed' antforest/AntForestManagerV3328Merged.m || fail "same-day failed set restore missing"
grep -qF '今日已失败过（本轮只尝试 1 次）' antforest/AntForestManagerV3328Merged.m || fail "cooldown skip log missing"

# --- 3.5.8: 设置页开关归位 + 统计字号 + 保活双绑定（结构细节由 tools/check_settings_layout.py 校验） ---
grep -qF '自动能量雨' PortEntryV3328Merged.m || fail "auto-rain row missing"
grep -qF 'monospacedDigitSystemFontOfSize:13' PortEntryV3328Merged.m || fail "stats label font not reduced"

# --- 3.5.9: 场景判定只看顶层键 + 归类日志 2 秒去重 ---
grep -qF '只认顶层键' RecoveredV4012/classes/AFV4Modules.m || fail "scene scan not top-level"
if grep -qF 'if (depth >= 4) continue;' RecoveredV4012/classes/AFV4Modules.m; then fail "deep scene BFS came back"; fi
grep -qF 'sLastClassifyLogKey' RecoveredV4012/classes/AFV4Modules.m || fail "classify log not throttled"
