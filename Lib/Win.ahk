; ----------------a-z A-z------------------------
; 被注释的一些hotkey，无法被修改

;~ #a::send, #a ; 移动中心
#a::openAndHide("a")
#b::openAndHide("b")
#c::openAndHide("c")
;~ #d::send, #d	; 显示桌面
;~ #e::send, #e	; 文件浏览器
#e::openAndHide("e")
#f::openAndHide("f")
#g::openAndHide("g")
#h::openAndHide("h")
#i::openAndHide("i")
#j::openAndHide("j")
;~ #k::send, #k ; 连接选项
#k::openAndHide("k")
;~ #l::send, #l ; 不可更改的锁屏
#m::openAndHide("m")
#n::openAndHide("n")
#o::openAndHide("o")
#p::openAndHide("p")
#q::openAndHide("q")
;~ #r::send, #r	; 运行
#s::openAndHide("s")
#t::openAndHide("t")
#u::openAndHide("u")
;~ #v::send, #v	; win10 粘贴历史
;~ #w::send, #w	; 手写工具
#w::openAndHide("w")
#x::openAndHide("x")
#y::openAndHide("y")
#z::openAndHide("y")

; Arrows - no change
; Esc - close windows
#Esc Up::send,!{F4}
; Dot
; Backspace
; Tab
; Enter
; Del

; Back Splash - xx - myahk control
#\::
	Suspend, 0
	GuiControl, Text, cmd,
	GuiControl, Focus, cmd
	Gui, Show, w320 h110, MyCommand
return

; ----------------with ctrl press------------------------


;^#l::	; 快速创建超链接，在OneNote当中
;	send, ^c
;	a_link := Clipboard
;	WinActivate, ahk_exe onenote.exe
;	WinWait, ahk_exe onenote.exe
;	Clipboard = 链接
;	send, ^v
;	send, {Shift down}{Left 2}{Shift Up}^k
; 	Clipboard := a_link
;	send, ^v{Enter}
;	Sleep, 200
;	send, {AltTab}
;return

^#v::   ; 清除格式粘贴，可以有效清除OneNote中的格式（避免成为图片）
		; 大概这个功能也能适用于其他office软件，只是目前比较少用到
	Clipboard := Clipboard
	send, ^v
return
