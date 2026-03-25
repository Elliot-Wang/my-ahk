
GuiClose:
GuiEscape:
Gui, Cancel
return

Doit:
Gui, submit
sendScriptControl(cmd)
return

flash_cmd_list(){
	IniRead, output_c, %A_ScriptDir%\config\ScriptControl.ini, command
	IniRead, output_f, %A_ScriptDir%\config\ScriptControl.ini, function
	output := output_c . output_f
	cmd_list =
	Loop, Parse, output, "`n"
	{
		pos := InStr(A_LoopField, "=")
		cmd := SubStr(A_LoopField, 1, pos-1)
		cmd_list := cmd_list . "|" . cmd
	}
	GuiControlGet, controlID, hwnd, cmd
	GuiControl, , %controlID%, %cmd_list%
	return
	;~ MsgBox, %cmd_list%
}

; 控制脚本命令
sendScriptControl(input){
	; 编辑、重启、挂起、退出脚本；打开在线ahk文档；打开spy.ahk
	global SciTE
	global Editor

	IniRead, a_cmd, %A_ScriptDir%\config\ScriptControl.ini, command, %input%
	IniRead, a_func, %A_ScriptDir%\config\ScriptControl.ini, function, %input%
	if(a_cmd!="ERROR"){
		cmds := StrSplit(a_cmd, ", ")
		method := cmds[1]
		para := cmds[2]
		para := strReplace(para, "%SciTE%", SciTE)
		para := strReplace(para, "%Editor%", Editor)
		para := strReplace(para, "%A_ScriptDir%", A_ScriptDir)
		para := strReplace(para, "%A_AhkPath%", A_AhkPath)
		if(method=="run")
			run, %para%
		return
	}
	else if(a_func!="ERROR")
	{
		cmds := StrSplit(a_func, ", ")
		function := cmds[1]
		fn := Func(function)
		if(cmds.length()==1)
			fn.call()
		else if(cmds.length()==2)
			fn.call(cmds[2])
		return
	}
	notify("无效指令！", "AHK 控制")
	return
}

AHK_Action(cmd){
	if(cmd=="exit"){
		notify("main.ahk已退出。")
		ExitApp
	}
	else if(cmd == "reload"){
		if(A_IsAdmin != 0)
			;~ RunAs
		Run, %A_ScriptFullPath%, %A_ScriptDir%
	}
	else if(cmd == "admin"){
		if(A_IsAdmin != 0)
			notify("已经处于管理员模式！")
		else
			notify("处于非管理员模式。")
	}
	else if(cmd == "suspend")
		Suspend, on
	return
}

; Run As Administrator
Run_Adm(cmd){
	Run, %cmd%
	return
}

/*
	=======================================================================================
	 Function:			CbAutoComplete
	 Description:		Auto-completes typed values in a ComboBox.

	 Author:			Pulover [Rodolfo U. Batista]
	 Usage:
		Gui, Add, ComboBox, w200 h50 gCbAutoComplete, Billy|Joel|Samual|Jim|Max|Jackson|George
	=======================================================================================
*/
CbAutoComplete() {
	; CB_GETEDITSEL = 0x0140, CB_SETEDITSEL = 0x0142
	If ((GetKeyState("Delete", "P")) || (GetKeyState("Backspace", "P")))
		Return
	GuiControlGet, lHwnd, Hwnd, %A_GuiControl%
	SendMessage, 0x0140, 0, 0,, ahk_id %lHwnd%
	MakeShort(ErrorLevel, Start, End)
	GuiControlGet, CurContent,, %lHwnd%
	GuiControl, ChooseString, %A_GuiControl%, %CurContent%
	If (ErrorLevel) {
		ControlSetText,, %CurContent%, ahk_id %lHwnd%
		PostMessage, 0x0142, 0, MakeLong(Start, End),, ahk_id %lHwnd%
		Return
	}
	GuiControlGet, CurContent,, %lHwnd%
	PostMessage, 0x0142, 0, MakeLong(Start, StrLen(CurContent)),, ahk_id %lHwnd%
}

; Required for: CbAutoComplete()
MakeLong(LoWord, HiWord) {
	Return, (HiWord << 16) | (LoWord & 0xffff)
}

; Required for: CbAutoComplete()
MakeShort(Long, ByRef LoWord, ByRef HiWord) {
	LoWord := Long & 0xffff
	HiWord := Long >> 16
	return
}

; 打开和隐藏应用
openAndHide(key){
    apps_info := A_ScriptDir . "\config\apps.ini"

	if (StrLen(key) == 1)
		IniRead, app_name, %apps_info%, Key Map, %key%
	else
		return
	if (app_name = "ERROR")
		return
    IniRead, title, %apps_info%, App Title, %app_name%
    IniRead, path, %apps_info%, App Path, %app_name%
	; 打开应用
    IfWinNotExist % title
    {
        Run, % path
		WinWait % title
        WinActivate
    }
	; 显示应用
    Else IfWinNotActive % title
    {
        WinActivate
    }
	; 最小化应用
    Else
    {
        WinMinimize
    }
    Return
}

; win10 弹出通知
notify(msg, title := "AHK 通知")
{
	TrayTip %title%, % msg
	return
}


