; 切换大写锁定
^CapsLock::CapsLock

~CapsLock::
	Send, {Esc}
return

;~ CapsLock::
	;~ Vim_mode := not Vim_mode
	;~ if(Vim_mode)
		;~ SplashImage, Data\vim.png, b fs5 x0 y1600, Vim Mode
	;~ else
		;~ SplashImage, off
;~ return

; 虚拟桌面切换,新建和删除
CapsLock & a::Send, ^#{left}
CapsLock & d::Send, ^#{Right}
CapsLock & w::send, ^#{F4}
CapsLock & s::send, ^#d

; 切换应用
CapsLock & q::ShiftAltTab
CapsLock & e::AltTab

; 调节音量
CapsLock & WheelUp::Volume_Up
CapsLock & WheelDown::Volume_Down