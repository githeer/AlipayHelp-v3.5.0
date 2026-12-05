SDK := $(shell xcrun --sdk iphoneos --show-sdk-path)
CLANG := $(shell xcrun --sdk iphoneos --find clang)
LIPO := $(shell xcrun --sdk iphoneos --find lipo)
# Product identity of THIS rebuilt project.  `AntForestPort-v3.3.28-ci.dylib`
# is the reverse-engineering SOURCE binary and keeps that name in capture/ and
# in the evidence documents -- it is not this project's release version.
PRODUCT := alipayHelp
VERSION := 3.6.7
TARGET := build/$(PRODUCT)-$(VERSION).dylib
IOS14_TARGET := build/$(PRODUCT)-$(VERSION)-iOS14.dylib
# alipayHelp 3.5.3 build: merged skeleton + 5 new classes + 1669 C stubs
RECOVERED_CLASSES := $(wildcard RecoveredV3328/classes/*.m)
RECOVERED_C := $(wildcard RecoveredV3328/c-functions/*.m)
# v4.0.12 merge layer (AFV4Modules and later classes), see V4012-MERGE.md
RECOVERED_V4012 := $(wildcard RecoveredV4012/classes/*.m)
SOURCES := PortEntryV3328Merged.m antforest/AntForestManagerV3328Merged.m antforest/StepSimulator.m antforest/BackgroundKeepAlive.m antforest/DebugTool/Tool.m antforest/DebugTool/UIView+Toast.m antforest/AFRpcGateway.m antforest/AFModuleDrawer.m antforest/AFManorModule.m antforest/AFDodoModule.m antforest/AFStallModule.m $(RECOVERED_CLASSES) $(RECOVERED_C) $(RECOVERED_V4012)

# Fail fast with a readable message instead of a wall of undefined-symbol errors.
ifeq ($(strip $(SDK)),)
$(error xcrun cannot find the iphoneos SDK -- this target must build on macOS with Xcode)
endif
ifeq ($(strip $(RECOVERED_V4012)),)
$(error RecoveredV4012/classes/*.m not found -- the v4.0.12 layer (AFV4Modules) is required)
endif

.PHONY: all clean test ios14

all: $(TARGET) $(IOS14_TARGET)

# One gate list for local and CI: tools/run_ci_gates.py prints (and annotates) the
# exact failing gate, then the 10 shell assertions run under macOS sh.
test:
	python3 ../tools/run_ci_gates.py
	sh tests/check_water_gift_recheck.sh
	sh tests/check_reward_patrol_paths.sh
	sh tests/check_ocean_task_paths.sh
	sh tests/check_manor_automation_paths.sh
	sh tests/check_farm_task_paths.sh
	sh tests/check_auto_revive_paths.sh
	sh tests/check_energy_rain_guard.sh
	sh tests/check_v4012_defaults.sh
	sh tests/check_v4012_settings.sh
	sh tests/check_v4012_dispatch_keys.sh

$(TARGET): $(SOURCES)
	@mkdir -p build
	$(CLANG) -target arm64-apple-ios15.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -IRecoveredV4012/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -framework AVFoundation -framework CoreLocation -o build/$(PRODUCT)-arm64-ios15.dylib
	$(CLANG) -target arm64e-apple-ios15.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -IRecoveredV4012/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -framework AVFoundation -framework CoreLocation -o build/$(PRODUCT)-arm64e-ios15.dylib
	$(LIPO) -create build/$(PRODUCT)-arm64-ios15.dylib build/$(PRODUCT)-arm64e-ios15.dylib -output $@
	rm -f build/$(PRODUCT)-arm64-ios15.dylib build/$(PRODUCT)-arm64e-ios15.dylib

$(IOS14_TARGET): $(SOURCES)
	@mkdir -p build
	$(CLANG) -target arm64-apple-ios14.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -IRecoveredV4012/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -framework AVFoundation -framework CoreLocation -o build/$(PRODUCT)-arm64-ios14.dylib
	$(CLANG) -target arm64e-apple-ios14.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -IRecoveredV4012/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -framework AVFoundation -framework CoreLocation -o build/$(PRODUCT)-arm64e-ios14.dylib
	$(LIPO) -create build/$(PRODUCT)-arm64-ios14.dylib build/$(PRODUCT)-arm64e-ios14.dylib -output $@
	rm -f build/$(PRODUCT)-arm64-ios14.dylib build/$(PRODUCT)-arm64e-ios14.dylib

clean:
	rm -rf build
