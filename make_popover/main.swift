import AppKit
import Cocoa

// 调试输出辅助函数
func debugPrint(_ items: Any..., separator: String = " ", terminator: String = "\n") {
    #if DEBUG
    let output = items.map { "\($0)" }.joined(separator: separator)
    Swift.print(output, terminator: terminator)
    #endif
}

// 创建一个简单的视图控制器来显示 Popover 内容
class PopoverContentViewController: NSViewController {
    var contentText: String

    init(contentText: String) {
        self.contentText = contentText
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func loadView() {
        // 判断是否为单行文本
        let isSingleLine = !contentText.contains("\n")

        // 创建文本标签
        let label = NSTextView()
        label.string = contentText
        if isSingleLine {
            // 单行文本 - 使用普通标签，居中对齐
            label.alignment = .center
        } else {
            // 多行文本 - 使用自动换行标签，左对齐
            label.alignment = .left
        }

        // 计算文本所需的尺寸
        let maxWidth: CGFloat = 600  // 最大宽度
        let minWidth: CGFloat = 120  // 最小宽度
        let padding: CGFloat = 16    // 内边距
        let fontSize: CGFloat = 16

        label.font = NSFont.systemFont(ofSize: fontSize)
        label.isEditable = false
        label.isSelectable = true
        label.drawsBackground = false
        label.textContainerInset = .zero
        label.textContainer?.lineFragmentPadding = 0

        // 计算文本实际大小
        let constraintSize = NSSize(width: maxWidth - padding * 2, height: CGFloat.greatestFiniteMagnitude)
        let textRect = contentText.boundingRect(
            with: constraintSize,
            options: [.usesLineFragmentOrigin, .usesFontLeading],
            attributes: [.font: NSFont.systemFont(ofSize: fontSize)]
        )

        // 确定最终尺寸
        let textWidth = max(minWidth - padding * 2, min(textRect.width, maxWidth - padding * 2))
        let textHeight = max(20, textRect.height)

        let finalWidth = textWidth + padding * 2
        let finalHeight = textHeight + padding * 2

        // 创建视图
        let view = NSView(frame: NSRect(x: 0, y: 0, width: finalWidth, height: finalHeight))

        if isSingleLine {
            // 单行文本：水平和垂直居中
            let labelX = padding
            let labelY = (finalHeight - textHeight) / 2
            label.frame = NSRect(x: labelX, y: labelY, width: textWidth, height: textHeight)
            debugPrint("📐 单行居中显示: \(finalWidth) x \(finalHeight)")
        } else {
            // 多行文本：左对齐，顶部对齐
            label.frame = NSRect(x: padding, y: padding, width: textWidth, height: textHeight)
            debugPrint("📐 多行左对齐显示: \(finalWidth) x \(finalHeight)")
        }

        view.addSubview(label)
        self.view = view
    }
}

// Popover 代理，用于处理关闭事件
class PopoverDelegate: NSObject, NSPopoverDelegate {
    func popoverDidClose(_ notification: Notification) {
        debugPrint("Popover 已关闭，应用将退出")
        // Popover 关闭时退出应用
        // NSApplication.shared.terminate(nil)
        exit(0)
    }
}

// 应用委托类，持有 Popover 和相关对象的强引用
class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow?
    var popover: NSPopover?
    var popoverDelegate: PopoverDelegate?
    var mouseMonitor: Any?
    var deactivateObserver: NSObjectProtocol?
    var contentText: String

    init(contentText: String) {
        self.contentText = contentText
        super.init()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        // 检查辅助功能权限
        checkAccessibilityPermission()

        // 获取鼠标位置（屏幕坐标，原点在左下角）
        let mouseLocation = NSEvent.mouseLocation
        debugPrint("🖱️  鼠标位置: x=\(mouseLocation.x), y=\(mouseLocation.y)")

        // 创建一个不可见的窗口来作为 Popover 的定位点
        let window = NSWindow(
            contentRect: NSRect(x: mouseLocation.x, y: mouseLocation.y, width: 1, height: 1),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.level = .popUpMenu
        window.isOpaque = false
        window.backgroundColor = .clear
        window.collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary]
        window.makeKeyAndOrderFront(nil)
        self.window = window

        // 创建内容视图控制器
        let contentViewController = PopoverContentViewController(contentText: contentText)

        // 创建 Popover
        let popover = NSPopover()
        popover.contentViewController = contentViewController
        popover.behavior = .semitransient

        // 根据内容自动调整大小
        let viewSize = contentViewController.view.frame.size
        popover.contentSize = viewSize

        // 设置代理（保持强引用）
        let delegate = PopoverDelegate()
        popover.delegate = delegate
        self.popoverDelegate = delegate
        self.popover = popover

        // 创建一个视图作为 Popover 的定位点
        let positioningView = NSView(frame: NSRect(x: 0, y: 0, width: 1, height: 1))
        window.contentView = positioningView

        // 显示 Popover（在鼠标位置上方显示）
        popover.show(relativeTo: positioningView.bounds, of: positioningView, preferredEdge: .minY)

        // 激活应用以确保可以接收事件
        NSApp.activate(ignoringOtherApps: true)

        // 添加全局鼠标监听器
        mouseMonitor = NSEvent.addGlobalMonitorForEvents(matching: [.leftMouseDown, .rightMouseDown]) { [weak self] event in
            guard let self = self, let popover = self.popover else { return }

            if popover.isShown {
                debugPrint("✅ 检测到全局点击，关闭 Popover")
                popover.performClose(nil)
            }
        }

        if mouseMonitor != nil {
            debugPrint("✅ 全局鼠标监听器已成功注册")
        } else {
            debugPrint("❌ 全局鼠标监听器注册失败（可能需要辅助功能权限）")
        }

        // 监听应用失去焦点事件
        deactivateObserver = NotificationCenter.default.addObserver(
            forName: NSApplication.didResignActiveNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            debugPrint("应用失去焦点，关闭 Popover")
            self?.popover?.performClose(nil)
        }

        let lineCount = contentText.components(separatedBy: "\n").count
        debugPrint("💬 显示内容: \(contentText)")
        debugPrint("📝 行数: \(lineCount)")
        debugPrint("📌 Popover 已显示，点击任意位置可关闭")
    }

    func checkAccessibilityPermission() {
        let options: NSDictionary = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true]
        let accessEnabled = AXIsProcessTrustedWithOptions(options)

        #if DEBUG
        if accessEnabled {
            debugPrint("✅ 已获得辅助功能权限")
        } else {
            debugPrint("⚠️  未获得辅助功能权限，全局事件监听可能无法工作")
            debugPrint("   请在 系统设置 > 隐私与安全性 > 辅助功能 中启用本应用")
        }
        #endif
    }

    func applicationWillTerminate(_ notification: Notification) {
        if let monitor = mouseMonitor {
            NSEvent.removeMonitor(monitor)
            debugPrint("已移除全局鼠标监听器")
        }
        if let observer = deactivateObserver {
            NotificationCenter.default.removeObserver(observer)
            debugPrint("已移除失去焦点观察者")
        }
    }
}

// 解析命令行参数
func parseArguments() -> String {
    let arguments = CommandLine.arguments
    if arguments.count != 2 {
        exit(1)
    }
    let f = Double(arguments[1])
    if f == nil {
        return "Invalid time"
    } else {
        var timestamp = f!
        if timestamp > 1e10 {
            timestamp = timestamp / 1000
        }
        let date = Date(timeIntervalSince1970: timestamp)
        let formatter = DateFormatter()
        formatter.timeZone = TimeZone.current
        formatter.locale = Locale.current
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss.SSS"
        return formatter.string(from: date)
    }
}

// 主函数
let contentText = parseArguments()

let app = NSApplication.shared
app.setActivationPolicy(.accessory)

let delegate = AppDelegate(contentText: contentText)
app.delegate = delegate

app.run()
