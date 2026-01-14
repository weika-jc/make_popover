# time_convert

可以用于 iTerm2 Smart Selection 便捷转换时间. 设置好后按住 Cmd 点击时间戳, 会转为本地事件并在气泡内显示.

![usage.png](./doc/img/usage.png)

## 快速开始

1. 找一个地方放这个脚本, 比如

```shell
mkdir -p $HOME/.scripts/bin
curl -o $HOME/.scripts/bin/time_convert https://raw.githubusercontent.com/weika-jc/make_popover/refs/heads/var/time-convert/bin/make_popover
chmod +x $HOME/.scripts/bin/time_convert
```

2. 设置 Smart Selectio

* 打开 iTerm2 设置, 在 Settings / Profiles / Advanced 下找到 Smart Selection, 点击 Edit.

  ![step1.png](./doc/img/step1.png)

* 点击左下角 + 号创建新的模式

    Name 填入 "Unix Timestamp" (随意)

    Regular expression 填入 "\b\d{10,13}\b" (不需要双引号)

    Precision 选 High

  ![step2.png](./doc/img/step2.png)

* 点击 Precision 下方的 Actions..., 在新窗口中点击左下角 + 号创建新调用

    Title 填入 "convert time" (随意)
    
    Action 选 Run Command...
    
    Command 填入刚才脚本的绝对路径, 参数为 \0, 例如我这里是 `/Users/weika/scripts/bin/time_convert \0`.

  ![step3.png](./doc/img/step3.png)

## 备注

首次使用会弹出权限请求, 用于获取全局鼠标点击事件, 方便关闭气泡用的, 可以加一下.
