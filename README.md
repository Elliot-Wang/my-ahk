# MyAHK

Windows 个人效率工具，基于 AutoHotkey v1。

## 功能

- **Win+字母** 快速切换应用（打开/激活/最小化），通过 `config/apps.ini` 配置映射
- **CapsLock 改键** — Esc、虚拟桌面切换(WASD)、Alt-Tab(QE)、音量调节(滚轮)
- **文本展开** — 邮箱、常用 ID、Markdown/OneNote 分隔线等快捷输入
- **命令控制器** — Win+\ 呼出 GUI，执行脚本管理命令（编辑/重载/挂起/退出等）
- **其他热键** — PrintScreen 窗口置顶、AppsKey+方向键 翻页/行首行尾、Alt+T 插入时间、Ctrl+Win+V 纯文本粘贴

## 结构

```
main.ahk                  # 主入口
Lib/
  Win.ahk                 # Win+字母热键 → openAndHide()
  Caps.ahk                # CapsLock 改键
  HotString.ahk           # 文本展开
  MyFunc.ahk              # 核心函数（命令控制器、应用切换、通知）
  alt-key.ahk             # Alt+T 插入时间
config/
  apps.ini                # 应用快捷键映射配置
  ScriptControl.ini       # 命令控制器命令定义
Data/                     # 资源文件（图标等）
```

## 使用

双击 `main.ahk` 运行，或加参数 `startup` 配合开机启动。
