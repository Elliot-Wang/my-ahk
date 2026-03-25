;~ Process Priority,,High
Menu, Tray, Icon, %A_ScriptDir%\Data\tray_icon.ico, 1, 1
SetCapsLockState, alwaysoff
#NoEnv
#SingleInstance Force
; 避免用管理员权限打开应用

; Read Config
global SciTE := "C:\Program Files\AutoHotkey\SciTE\SciTE.exe"
; 默认编辑器：优先 Sublime Text，兜底 notepad
global Editor := FileExist("C:\Program Files\Sublime Text\sublime_text.exe")
	? "C:\Program Files\Sublime Text\sublime_text.exe"
	: "notepad.exe"

sta = %1%
if(sta == "startup"){

}
; 自定义脚本控制器
{
	Gui, Add, Text, x30 y15 w120 h20 , 请输入命令：
	Gui, Add, ComboBox, x140 y15 w160 h80 +sort +simple vCmd gCbAutoComplete,
	Gui, Add, Button, x20 y70 w90 h20 gGuiEscape, 取消
	Gui, Add, Button, Default x20 y40 w90 h20 gDoit, 确定
	flash_cmd_list()
}

; 各个组件的库%
#Include %A_ScriptDir%\Lib\Win.ahk
#include %A_ScriptDir%\Lib\Caps.ahk
#include %A_ScriptDir%\Lib\HotString.ahk
;#Include %A_ScriptDir%\Lib\forOneNote.ahk
#Include %A_ScriptDir%\Lib\MyFunc.ahk
#Include %A_ScriptDir%\Lib\alt-key.ahk
;~ #Include %A_ScriptDir%\test.ahk

; --- Hotkey ---
~%::
IfWinActive, ahk_class SciTEWindow
	send, `%{left}
return
; Fn 功能键区
; 窗口置顶
PrintScreen::WinSet, AlwaysOntop, Toggle, A

; Right Hand
; 顺手的page up，down和home，end
; 可以和Ctrl、Alt、Win相结合
AppsKey & Up::PgUp
AppsKey & Down::PgDn
AppsKey & Left::Home
AppsKey & Right::End


