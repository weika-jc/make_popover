#!/bin/bash

echo "=========================================="
echo "  快速编译并运行 (使用 swiftc)"
echo "=========================================="

cd "$(dirname "$0")/.."

# 检查是否是 release 模式
BUILD_MODE="debug"
SWIFT_FLAGS=""

if [[ "$1" == "--release" ]] || [[ "$1" == "-r" ]]; then
    BUILD_MODE="release"
    SWIFT_FLAGS="-O"
    shift  # 移除第一个参数
    echo "🚀 Release 模式（无调试输出）"
else
    SWIFT_FLAGS="-g -D DEBUG"
    echo "🐛 Debug 模式（包含调试输出）"
fi

# 编译
echo "🔨 编译中..."
swiftc $SWIFT_FLAGS make_popover/main.swift -o make_popover_app

if [ $? -eq 0 ]; then
    echo "✅ 编译成功"
else
    echo "❌ 编译失败"
    exit 1
fi

echo ""
echo "=========================================="
echo "  运行应用"
echo "=========================================="

# 检查是否有参数传递
if [ $# -eq 0 ]; then
    echo "📝 未提供参数，将显示使用说明"
    echo ""
    echo "⚠️  首次运行时会弹出权限提示"
    echo "   请允许访问'辅助功能'"
    echo ""
    ./make_popover_app
else
    echo "📝 显示内容: $*"
    echo ""
    echo "⚠️  首次运行时会弹出权限提示"
    echo "   请允许访问'辅助功能'"
    echo ""
    ./make_popover_app "$@"
fi

echo ""
echo "=========================================="
echo "应用已退出"
echo "=========================================="
