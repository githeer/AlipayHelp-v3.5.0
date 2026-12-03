#!/bin/sh
# Energy-rain loading fix guard: the 5 load-bearing anchors must survive every
# regeneration/merge of PortEntryV3328Merged.m.  See rebuild/V4012-MERGE.md.
set -e

FILE=PortEntryV3328Merged.m

need() {
    grep -qF "$1" "$FILE" || { echo "FAIL: missing anchor: $1"; exit 1; }
}

echo "[1/3] rain detection + bridge marker"
need 'static BOOL isEnergyRainOperation(NSString *operation)'
need 'static BOOL isRainPageBridge(id bridge)'
need 'RainPageBridgeKey'

echo "[2/3] response passthrough + exception safety"
need 'isForestHomeURL(rainUrl)'
need 'transformResponseData exception'

echo "[3/3] af_silent clobber narrowed to plugin-generated ids"
need 'hasPrefix:@"rpc_af_silent_"'
if grep -qF 'respId containsString:@"af_silent_"' "$FILE"; then
    echo "FAIL: broad af_silent_ match reintroduced (it clobbers page-side silent RPC replies)"
    exit 1
fi

echo "Energy-rain guard: OK"
