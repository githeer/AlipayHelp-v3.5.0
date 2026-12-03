#!/bin/sh
# v4.0.12 融合层：dispatch 的场景字段名与抓包落盘格式必须与二进制一致。
# 证据：tools/cfstring_scan.py 解出的 CFString 常量 + captureResponse:tag: @ 0xec4bc。
# 见 rebuild/V4012-MERGE.md §8 / §2.11。
set -e

F=RecoveredV4012/classes/AFV4Modules.m

need() { grep -qF "$1" "$F" || { echo "FAIL: missing $1"; exit 1; }; }

echo "[1/3] dispatch scene keys (decoded from __DATA_CONST CFString records)"
for k in charityRecords activityInfos batchInfo taskDetailList rewardAmount minerInfo awardInfo; do
    need "@\"$k\""
done

echo "[2/3] makeSnack response keys (0x142ae8=resultCode / 0x1436c8=memo / 0x1460c8=snackCount)"
for k in resultCode memo snackCount; do
    need "@\"$k\""
done
need '"100"'

echo "[3/3] net capture format (afp_net_%@.log / [%@][%s] %@ / hard-coded dir)"
need 'afp_net_%@.log'
need '[%@][%s] %@'
need '/var/mobile/Documents/AntForestPort'

echo "v4 dispatch keys + net capture: OK"
