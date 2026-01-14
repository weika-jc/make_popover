# 构建模式说明

## 🔧 构建模式对比

make_popover 支持两种构建模式：**Debug** 和 **Release**

| 特性 | Debug 模式 | Release 模式 |
|------|-----------|-------------|
| 调试输出 | ✅ 有 | ❌ 无 |
| 编译优化 | ❌ 无 (-g) | ✅ 有 (-O) |
| 二进制大小 | 较大 | 较小 |
| 启动速度 | 较慢 | 较快 |
| 适用场景 | 开发调试 | 日常使用 |

## 🚀 使用方法

### Debug 模式（默认）

```bash
# 方式 1: 默认就是 Debug 模式
./quick_build.sh "测试内容"

# 方式 2: 显式指定（可选）
./quick_build.sh --debug "测试内容"
```

**控制台输出**：
```
🐛 Debug 模式（包含调试输出）
🔨 编译中...
✅ 编译成功
🖱️  鼠标位置: x=1234.0, y=567.0
✅ 已获得辅助功能权限
✅ 全局鼠标监听器已成功注册
📐 单行居中显示: 250 x 80
💬 显示内容: 测试内容
📝 行数: 1
📌 Popover 已显示，点击任意位置可关闭
```

### Release 模式（推荐日常使用）

```bash
# 方式 1: 使用 --release 标志
./quick_build.sh --release "测试内容"

# 方式 2: 使用简写 -r
./quick_build.sh -r "测试内容"
```

**控制台输出**：
```
🚀 Release 模式（无调试输出）
🔨 编译中...
✅ 编译成功
📝 显示内容: 测试内容
```

**注意**：Release 模式下不会有任何调试信息输出！

## 📊 调试信息详解

### Debug 模式下的调试输出

1. **权限检查**
   ```
   ✅ 已获得辅助功能权限
   或
   ⚠️  未获得辅助功能权限
   ```

2. **鼠标位置**
   ```
   🖱️  鼠标位置: x=1234.0, y=567.0
   ```

3. **监听器状态**
   ```
   ✅ 全局鼠标监听器已成功注册
   ```

4. **显示信息**
   ```
   📐 单行居中显示: 250 x 80
   或
   📐 多行左对齐显示: 300 x 120
   ```

5. **内容信息**
   ```
   💬 显示内容: xxx
   📝 行数: 3
   ```

6. **关闭事件**
   ```
   ✅ 检测到全局点击，关闭 Popover
   应用失去焦点，关闭 Popover
   Popover 已关闭，应用将退出
   ```

### Release 模式

**完全无调试输出** - 只显示编译信息，应用运行时静默执行。

## 🔍 技术实现

### 条件编译

代码中使用 `#if DEBUG` 进行条件编译：

```swift
// 调试输出辅助函数
func debugPrint(_ items: Any...) {
    #if DEBUG
    let output = items.map { "\($0)" }.joined(separator: " ")
    Swift.print(output)
    #endif
}
```

### 编译标志

**Debug 模式**：
```bash
swiftc -g -D DEBUG make_popover/main.swift -o make_popover_app
```
- `-g`: 包含调试信息
- `-D DEBUG`: 定义 DEBUG 宏

**Release 模式**：
```bash
swiftc -O make_popover/main.swift -o make_popover_app
```
- `-O`: 启用优化
- 不定义 DEBUG 宏

## 💡 使用建议

### 开发调试时

使用 **Debug 模式**，可以看到详细的运行信息：
```bash
./quick_build.sh "测试"
```

适合：
- 🐛 排查问题
- 🔍 了解运行流程
- ✅ 验证权限状态
- 📊 查看内部状态

### 日常使用时

使用 **Release 模式**，获得最佳性能：
```bash
./quick_build.sh --release "提醒内容"
```

优点：
- ⚡️ 启动更快
- 📦 体积更小
- 🎯 无干扰输出
- 🚀 运行更流畅

## 📦 二进制大小对比

```bash
# Debug 版本
-rwxr-xr-x  make_popover_app  ~80KB

# Release 版本
-rwxr-xr-x  make_popover_app  ~60KB
```

Release 版本通常比 Debug 版本小 20-30%。

## 🧪 测试对比

### 测试 Debug 模式

```bash
cd /Users/weika/projects/make_popover
./quick_build.sh "Debug 测试"
```

观察控制台输出大量调试信息。

### 测试 Release 模式

```bash
cd /Users/weika/projects/make_popover
./quick_build.sh --release "Release 测试"
```

观察控制台只有编译信息，无运行时输出。

## 🔧 高级用法

### 创建 Release 版本的别名

在 `~/.zshrc` 或 `~/.bashrc` 中添加：

```bash
alias popover='/Users/weika/projects/make_popover/quick_build.sh --release'
```

然后：
```bash
popover "快速显示内容"  # 使用 Release 模式，无调试输出
```

### 保持两个版本

```bash
# 编译 Debug 版本
./quick_build.sh
mv make_popover_app make_popover_debug

# 编译 Release 版本
./quick_build.sh --release
mv make_popover_app make_popover_release

# 使用
./make_popover_debug "调试"     # 有输出
./make_popover_release "正常"   # 无输出
```

## ⚠️ 注意事项

1. **首次运行**
   - 无论哪种模式，首次运行都会弹出权限提示
   - Release 模式下看不到权限状态输出

2. **故障排查**
   - 如果遇到问题，使用 Debug 模式查看详细信息
   - Debug 模式可以帮助确认权限、监听器等状态

3. **性能差异**
   - Debug 和 Release 模式的性能差异很小
   - 主要区别在于是否输出调试信息

## 📖 相关文档

- [QUICKSTART.md](QUICKSTART.md) - 快速开始
- [USAGE.md](USAGE.md) - 详细使用
- [PERMISSION_GUIDE.md](PERMISSION_GUIDE.md) - 权限配置

---
更新日期: 2026-01-14
