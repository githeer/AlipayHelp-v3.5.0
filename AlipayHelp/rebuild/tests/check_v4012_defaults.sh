#!/bin/sh
# v4.0.12 融合层：AFV4Modules 的开关默认值必须与二进制一致。
# 证据地址见 rebuild/V4012-MERGE.md（loadSwitchesFromDefaults @ 0xe4f78）。
set -e

F=RecoveredV4012/classes/AFV4Modules.m

need() { grep -q "$1" "$F" || { echo "FAIL: missing $1"; exit 1; }; }

echo "[1/2] switch keys"
for k in enableEggDonation enableParcelJourney enableYouthPrivilege enableMinerTrial \
         enableCloseH5AfterTask enableNetCapture enableDelegatedRepoll eggDonationAmount; do
    need "\"$k\""
done

echo "[2/2] defaults (only delegatedRepoll defaults to YES; amount falls back to 1)"
need ': YES;'
grep -q 'enableDelegatedRepoll.*: YES;' "$F" || { echo "FAIL: enableDelegatedRepoll default not YES"; exit 1; }
need 'amount = 1;'
need 'amount > 10'

echo "AFV4Modules switches: OK"
