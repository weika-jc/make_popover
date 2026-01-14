# 快速参考

## 🚀 立即开始

```bash
cd /Users/weika/projects/make_popover
./quick_build.sh "你好，世界！"
```

## 📝 常用命令

```bash
# 编译并运行（首次或代码更新后）
./quick_build.sh "显示内容"

# 直接运行（已编译）
./run.sh "显示内容"

# 查看示例演示
./examples.sh

# 无参数（显示使用说明）
./run.sh
```

## 💡 实用示例

```bash
# 简单提醒
./run.sh "⏰ 休息时间！"

# 多行文本
./run.sh "待办事项:
✅ 任务1
⬜ 任务2
⬜ 任务3"

# 显示时间
./run.sh "$(date '+%H:%M:%S')"

# 显示剪贴板
./run.sh "$(pbpaste)"

# 多个参数（自动换行）
./run.sh 第一行 第二行 第三行

# 单行文本（居中显示）
./run.sh "居中的单行文本"

# 长文本（自动换行）
./run.sh "这是一段很长的文本内容，会自动换行显示..."
```

## 📐 尺寸规则

- 最小: 200x60px
- 最大宽度: 600px（超过自动换行）
- 高度: 根据内容自动调整

## 🎯 关闭方式

- 点击外部任意位置
- 按 Esc 键
- 切换应用
- 点击右键

## 🔗 创建别名（可选）

在 `~/.zshrc` 或 `~/.bashrc` 中添加：

```bash
alias popover='/Users/weika/projects/make_popover/run.sh'
```

然后：

```bash
popover "你好"
```

## 📖 详细文档

- [README.md](README.md) - 完整说明
- [USAGE.md](USAGE.md) - 详细用法
- [PERMISSION_GUIDE.md](PERMISSION_GUIDE.md) - 权限配置

---
⚡️ 提示：首次运行需要授予"辅助功能"权限
