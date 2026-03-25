#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

!t::
last_clip := Clipboard
Clipboard := A_Hour . ":" . A_Min . " | "
Send, ^v
Sleep, 100
Clipboard := last_clip
return