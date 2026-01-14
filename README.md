# make_popover

在鼠标位置显示 Popover 的 macOS 工具应用

## ✨ 核心功能

- ✅ 在鼠标当前位置显示 Popover
- ✅ 从命令行接受参数作为显示内容
- ✅ **多个参数自动换行分隔** ⭐
- ✅ **单行文本居中显示（水平+垂直）** ⭐
- ✅ **多行文本左对齐显示** ⭐
- ✅ Popover 大小自动适应内容
- ✅ 点击任意位置关闭
- ✅ 支持多行文本和 Emoji

## 🚀 快速开始

```bash
cd /Users/weika/projects/make_popover

# Debug 模式（有调试输出，默认）
./quick_build.sh "你好，世界！"

# Release 模式（无调试输出，推荐日常使用）
./quick_build.sh --release "你好，世界！"
./quick_build.sh -r "你好，世界！"  # 简写

# 后续使用（直接运行已编译版本）
./run.sh "居中显示的单行文本"
./run.sh 第一行 第二行 第三行  # 多行左对齐
```

## 📐 对齐规则

### 单行文本 → 居中显示
```bash
./run.sh "✅ 任务完成"
```
效果：文本水平和垂直都居中

### 多行文本 → 左对齐显示
```bash
./run.sh 第一行 第二行 第三行
```
效果：自动换行，左对齐

## 💡 使用示例

```bash
# 简短提醒（居中）
./run.sh "⏰ 休息时间"

# 待办清单（左对齐）
./run.sh "今日任务:" "✅ 代码审查" "⬜ 更新文档"

# 当前时间（居中）
./run.sh "$(date '+%H:%M:%S')"

# 查看所有示例
./examples.sh
```

## 📚 完整文档

所有文档位于 `doc/` 目录：

- **[doc/QUICKSTART.md](doc/QUICKSTART.md)** - 快速参考
- **[doc/BUILD_MODES.md](doc/BUILD_MODES.md)** ⭐ - Debug/Release 构建说明
- **[doc/USAGE.md](doc/USAGE.md)** - 详细使用指南
- **[doc/ALIGNMENT.md](doc/ALIGNMENT.md)** - 对齐规则说明
- **[doc/PERMISSION_GUIDE.md](doc/PERMISSION_GUIDE.md)** - 权限配置
- **[doc/CLICK_TO_CLOSE.md](doc/CLICK_TO_CLOSE.md)** - 关闭功能说明
- **[doc/OPTIMIZATION.md](doc/OPTIMIZATION.md)** - 编译优化说明

## 🎯 关闭方式

- 点击 Popover 外部
- 按 Esc 键
- 切换应用
- 点击右键

## ⚙️ 系统要求

- macOS 12.0+
- 需要"辅助功能"权限（用于全局点击关闭）

---

**快速开始**: `./quick_build.sh "测试"`  
**查看文档**: `ls doc/`
