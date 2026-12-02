SDK := $(shell xcrun --sdk iphoneos --show-sdk-path)
CLANG := $(shell xcrun --sdk iphoneos --find clang)
LIPO := $(shell xcrun --sdk iphoneos --find lipo)
# Product identity of THIS rebuilt project.  `AntForestPort-v3.3.28-ci.dylib`
# is the reverse-engineering SOURCE binary and keeps that name in capture/ and
# in the evidence documents -- it is not this project's release version.
PRODUCT := alipayHelp
VERSION := 3.5.0
TARGET := build/$(PRODUCT)-$(VERSION).dylib
IOS14_TARGET := build/$(PRODUCT)-$(VERSION)-iOS14.dylib
# alipayHelp 3.5.0 build: merged skeleton + 5 new classes + 1669 C stubs
RECOVERED_CLASSES := $(wildcard RecoveredV3328/classes/*.m)
RECOVERED_C := $(wildcard RecoveredV3328/c-functions/*.m)
SOURCES := PortEntryV3328Merged.m antforest/AntForestManagerV3328Merged.m antforest/StepSimulator.m antforest/DebugTool/Tool.m antforest/DebugTool/UIView+Toast.m $(RECOVERED_CLASSES) $(RECOVERED_C)

.PHONY: all clean test ios14

all: $(TARGET) $(IOS14_TARGET)

test:
	sh tests/check_water_gift_recheck.sh
	sh tests/check_reward_patrol_paths.sh
	sh tests/check_ocean_task_paths.sh
	sh tests/check_manor_automation_paths.sh
	sh tests/check_farm_task_paths.sh
	sh tests/check_auto_revive_paths.sh

$(TARGET): $(SOURCES)
	@mkdir -p build
	$(CLANG) -target arm64-apple-ios15.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -o build/$(PRODUCT)-arm64-ios15.dylib
	$(CLANG) -target arm64e-apple-ios15.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -o build/$(PRODUCT)-arm64e-ios15.dylib
	$(LIPO) -create build/$(PRODUCT)-arm64-ios15.dylib build/$(PRODUCT)-arm64e-ios15.dylib -output $@
	rm -f build/$(PRODUCT)-arm64-ios15.dylib build/$(PRODUCT)-arm64e-ios15.dylib

$(IOS14_TARGET): $(SOURCES)
	@mkdir -p build
	$(CLANG) -target arm64-apple-ios14.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -o build/$(PRODUCT)-arm64-ios14.dylib
	$(CLANG) -target arm64e-apple-ios14.0 -isysroot $(SDK) -fobjc-arc -dynamiclib $(SOURCES) -Iantforest -Iantforest/Headers/PSDJsBridge -Iantforest/Headers/PSDJsBridge/Protocol -Iantforest/DebugTool -IRecoveredV3328/classes -framework Foundation -framework UIKit -framework QuartzCore -framework CoreGraphics -framework WebKit -o build/$(PRODUCT)-arm64e-ios14.dylib
	$(LIPO) -create build/$(PRODUCT)-arm64-ios14.dylib build/$(PRODUCT)-arm64e-ios14.dylib -output $@
	rm -f build/$(PRODUCT)-arm64-ios14.dylib build/$(PRODUCT)-arm64e-ios14.dylib

clean:
	rm -rf build
