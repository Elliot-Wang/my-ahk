# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Personal AutoHotkey v1 script suite for Windows productivity. The entry point is `main.ahk`, which sets up a custom tray icon, disables CapsLock, creates a GUI command controller (Win+\), and includes all library modules.

## Architecture

**Entry point:** `main.ahk` — initializes settings, builds the command GUI, and `#Include`s all Lib modules.

**Lib modules** (loaded by main.ahk):
- `Win.ahk` — Win+letter hotkeys that call `openAndHide()` to toggle app windows; also Win+Esc to close, Ctrl+Win+V for plain paste
- `Caps.ahk` — CapsLock remapped to Esc; CapsLock+WASD for virtual desktop switching; CapsLock+QE for alt-tab; CapsLock+scroll for volume
- `HotString.ahk` — text expansion shortcuts (emails, IDs, markdown/OneNote separators)
- `MyFunc.ahk` — core functions: `openAndHide()` (app toggle by key), `sendScriptControl()` (command dispatcher), `notify()`, `CbAutoComplete()`, PAC mode switcher
- `alt-key.ahk` — Alt+T inserts current time

**Config files** (`config/`):
- `apps.ini` — maps Win+letter keys to apps via three INI sections: `[Key Map]` (key→app name), `[App Path]` (app name→exe path), `[App Title]` (app name→ahk window matcher)
- `ScriptControl.ini` — defines commands available in the GUI controller; `[command]` section runs shell commands, `[function]` section calls AHK functions

**Other directories:**
- `Data/` — assets (tray icon, images)
- `Example/` — standalone example scripts and "1HourSoftware" collection
- `Utils/` — utility tools (AHK-Rare reference, noAdmRun helper)
- `Doc/` — documentation

## Key Patterns

- **App toggling:** Win+key → `openAndHide(key)` reads `config/apps.ini` to find, launch, activate, or minimize the target app. To add a new app shortcut, add entries in all three INI sections and the Win+key binding in `Win.ahk`.
- **Command controller:** Win+\ opens a ComboBox GUI. Commands are dispatched through `sendScriptControl()` which reads `config/ScriptControl.ini` and either runs a shell command or calls an AHK function by name.
- **All scripts are AHK v1 syntax** (legacy `#NoEnv`, `:=` assignments, `IfWinNotExist`, label-based hotkeys). Do not use v2 syntax.

## Language

Comments and UI strings are in Chinese. Maintain Chinese for user-facing text.
