# 辅助功能权限指南

## 为什么从 Xcode 运行不会提示权限？

### 原因分析

1. **Xcode 调试环境**
   - 从 Xcode 运行时，应用在调试模式下运行
   - 可能使用 Xcode 的权限而不是应用自己的权限
   - 沙盒或调试器可能拦截全局事件监听

2. **代码签名问题**
   - 调试版本通常使用临时签名
   - 系统可能不认为需要弹出权限提示

3. **应用身份**
   - 从 Xcode 运行时，系统可能将其识别为 Xcode 的子进程
   - 权限检查可能被绕过或使用 Xcode 的权限

## ✅ 正确的测试方法

### 方法一：使用快速构建脚本（推荐）

```bash
cd /Users/weika/projects/make_popover
./quick_build.sh
```

这会：
1. 用 `swiftc` 编译独立的可执行文件
2. 直接运行可执行文件（不通过 Xcode）
3. **首次运行时会弹出权限提示**

### 方法二：使用完整构建脚本

```bash
cd /Users/weika/projects/make_popover
./build_and_run.sh
```

这会：
1. 使用 `xcodebuild` 构建 Release 版本
2. 运行独立的可执行文件
3. 弹出权限提示

### 方法三：手动编译和运行

```bash
cd /Users/weika/projects/make_popover

# 编译
swiftc -O make_popover/main.swift -o make_popover_app

# 运行
./make_popover_app
```

## 📋 查看权限检查日志

运行应用后，查看控制台输出：

### ✅ 已授予权限
```
✅ 已获得辅助功能权限
✅ 全局鼠标监听器已成功注册
鼠标位置: x=1234.0, y=567.0
Popover 已显示，点击任意位置可关闭
```

### ❌ 未授予权限
```
⚠️ 未获得辅助功能权限，全局事件监听可能无法工作
   请在 系统设置 > 隐私与安全性 > 辅助功能 中启用本应用
❌ 全局鼠标监听器注册失败（可能需要辅助功能权限）
鼠标位置: x=1234.0, y=567.0
Popover 已显示，点击任意位置可关闭
```

## 🔧 手动授予权限

如果没有弹出权限提示，可以手动设置：

### macOS Ventura 及更高版本

1. 打开 **系统设置**
2. 点击左侧 **隐私与安全性**
3. 点击右侧 **辅助功能**
4. 点击锁图标解锁（需要输入密码）
5. 点击 **+** 按钮
6. 导航到应用的位置：
   - 使用 quick_build.sh: `/Users/weika/projects/make_popover/make_popover_app`
   - 使用 build_and_run.sh: `/Users/weika/projects/make_popover/build/Release/make_popover`
7. 选择应用并点击 **打开**
8. 确保开关已打开

### macOS Monterey 及更早版本

1. 打开 **系统偏好设置**
2. 点击 **安全性与隐私**
3. 选择 **隐私** 标签页
4. 在左侧列表中选择 **辅助功能**
5. 点击锁图标解锁（需要输入密码）
6. 点击 **+** 按钮添加应用
7. 找到并选择可执行文件
8. 确保应用已勾选

## 🧪 测试权限是否生效

运行应用后：

1. **测试全局点击**
   - Popover 显示后
   - 点击屏幕任意位置
   - 如果有权限：Popover 关闭，控制台显示 "✅ 检测到全局点击"
   - 如果无权限：Popover 不会关闭（除非点击 Popover 外部或按 Esc）

2. **测试失去焦点**
   - Popover 显示后
   - 切换到其他应用（⌘+Tab）
   - Popover 应该自动关闭

3. **测试 Esc 键**
   - Popover 显示后
   - 按 Esc 键
   - Popover 应该关闭（这个不需要权限）

## 🐛 故障排除

### 问题：从 Xcode 运行时点击不关闭 Popover

**解决方案**：不要从 Xcode 运行，使用构建脚本

### 问题：运行脚本后没有弹出权限提示

**可能原因**：
1. 之前已经拒绝过权限
2. 系统缓存了权限决策

**解决方案**：
1. 手动添加权限（见上文）
2. 清理系统缓存：
   ```bash
   tccutil reset Accessibility
   ```
3. 重新编译并运行

### 问题：控制台显示权限已授予，但点击不关闭

**可能原因**：
- 全局事件监听器可能被沙盒限制

**解决方案**：
1. 确保从命令行直接运行可执行文件
2. 不要通过 Xcode 或其他 IDE 运行

### 问题：权限提示总是弹出

这是正常的，每次运行新编译的可执行文件时，如果位置变了，系统可能再次提示。

**解决方案**：
- 将可执行文件复制到固定位置
- 或者使用 Xcode 的 Product > Archive 创建正式版本

## 📊 代码中的权限检查

应用现在包含了权限检查代码：

```swift
func checkAccessibilityPermission() {
    let options: NSDictionary = [
        kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true
    ]
    let accessEnabled = AXIsProcessTrustedWithOptions(options)
    
    if accessEnabled {
        print("✅ 已获得辅助功能权限")
    } else {
        print("⚠️ 未获得辅助功能权限")
    }
}
```

这个函数会：
1. 检查是否有辅助功能权限
2. 如果没有，弹出系统权限提示（仅首次）
3. 打印权限状态到控制台

## 🎯 总结

### ❌ 不推荐：从 Xcode 运行
- 可能不会弹出权限提示
- 全局事件监听可能不工作
- 仅用于开发和调试代码逻辑

### ✅ 推荐：使用构建脚本
- 会弹出权限提示
- 全局事件监听正常工作
- 真实模拟用户使用场景

---
更新日期: 2026-01-14
