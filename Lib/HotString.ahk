;***********hotstring*****************

; 个人信息（邮箱、账号等）已拆分到 HotString.personal.ahk
; 请参考 HotString.personal.example.ahk 创建你自己的配置
#Include *i %A_ScriptDir%\Lib\HotString.personal.ahk

; HTML和markdown
::!--::
    lastClip := Clipboard
	Clipboard := "<!--  -->"
	send, ^v
	Sleep, 100
	send, {left 4}
	Clipboard := lastClip
return

; 用于OneNote页面
:*:--date--::
	lastClip := Clipboard
	Clipboard := "—————————————"
	Clipboard := Clipboard A_YYYY "年" A_MM "月" A_DD "日 更新"
	Clipboard := Clipboard "—————————————"
	send, ^v
	Sleep, 100
	Clipboard := lastClip
return

:*:----::
	lastClip := Clipboard
	Clipboard := "———————————————分割线———————————————"
	send, ^v
	Sleep, 100
	Clipboard := lastClip
return

; 用于OneNote标题
:*:--ac--::
	lastClip := Clipboard
	Clipboard := "——————Archive——————"
	send, ^v
	Sleep, 100
	Clipboard := lastClip
return

:*:--td--::
	lastClip := Clipboard
	Clipboard := "——————↓Todo↓——————"
	send, ^v
	Sleep, 100
	Clipboard := lastClip
return

