#!/bin/bash

cd "$(dirname "$0")/.."

# 清理之前的构建
echo "🧹 清理之前的构建..."
rm -rf build/

# 使用 xcodebuild 构建 Release 版本
echo "🔨 编译应用..."
xcodebuild -project make_popover.xcodeproj \
    -scheme make_popover \
    -configuration Release \
    -derivedDataPath build \
    BUILD_DIR=build \
    clean build 2>&1 | grep -E "(error|warning|succeeded|failed)" || true

if [ $? -eq 0 ]; then
    echo "✅ 编译成功"
else
    echo "❌ 编译失败"
    exit 1
fi
