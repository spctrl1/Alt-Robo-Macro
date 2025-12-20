#Requires AutoHotkey v2.0+
#SingleInstance Force
CoordMode "Pixel", "Client"
CoordMode "Mouse", "Client"

Global IniFile := "settings.ini"
Global MacroRunning := false
Global isDrifting := false 

SavedLink := ""
SavedClose := "0"
SavedDrift := "1000"

if FileExist(IniFile) {
    SavedLink := IniRead(IniFile, "General", "PrivateServer", "")
    SavedClose := IniRead(IniFile, "General", "CloseBrowser", "0")
    SavedDrift := IniRead(IniFile, "General", "DriftTime", "1000")
}

; GUI Setup 
MyGui := Gui(, "Alt Robo Macro - spctrl") 
MyGui.SetFont("s10", "Segoe UI")

MyGui.Add("Text", "x20 y20 w360", "Private Server Link:")
LinkEdit := MyGui.Add("Edit", "x20 y+5 w360 vServerLink", SavedLink)

MyGui.Add("Checkbox", "x20 y+10 vCloseBrowser Checked" . SavedClose, "Close Browser after Launch?")

MyGui.Add("Text", "x20 y+10", "Drift Check (ms):")
MyGui.Add("Edit", "x130 yp w100 vDriftTime Number", SavedDrift) 

MyGui.Add("Text", "x20 y+20 cBlue", "F1: Open Link | F2: Start/Stop Macro")

MyGui.Add("Picture", "x280 y120 w100 h-1", "image.png")

; Credits
MyGui.SetFont("s9 cGray Italic")
MyGui.Add("Text", "x0 y+20 w400 Center", "CHATGPT WHATS MY NAME 1!!!11!")
MyGui.Add("Text", "x0 y+5 w400 Center", "made by 45LEGEND_X (spctrl - discord)")

MyGui.Show("w400 h265")

; Hotkeys 

F1::
{
    GuiCtrl := MyGui.Submit(false)
    serverUrl := GuiCtrl.ServerLink
    shouldClose := GuiCtrl.CloseBrowser
    
    if (serverUrl = "") {
        MsgBox("Please enter a link first.")
        return
    }
    
    IniWrite(serverUrl, IniFile, "General", "PrivateServer")
    IniWrite(shouldClose, IniFile, "General", "CloseBrowser")
    IniWrite(GuiCtrl.DriftTime, IniFile, "General", "DriftTime")

    Run serverUrl

    if (shouldClose = 1) {
        Sleep 8000 
      
        ; add your browser here
        if WinExist("ahk_exe chrome.exe")
            WinClose("ahk_exe chrome.exe")
            
        if WinExist("ahk_exe msedge.exe")
            WinClose("ahk_exe msedge.exe")

        if WinExist("ahk_exe firefox.exe")
            WinClose("ahk_exe firefox.exe")

        if WinExist("ahk_exe brave.exe")
            WinClose("ahk_exe brave.exe")
    }
}

F2::
{
    Send "{1 down}"
    Sleep 50
    Send "{1 up}"

    Global MacroRunning
    MacroRunning := !MacroRunning 

    if MacroRunning {
        GuiCtrl := MyGui.Submit(false)
        Interval := GuiCtrl.DriftTime

        if (Interval = "" or Interval < 100)
            Interval := 1000
            
        IniWrite(Interval, IniFile, "General", "DriftTime")

        ToolTip "Macro Started`nCheck every: " Interval "ms"
        SetTimer ToolTip, -2000
        
        SetTimer CompensateDrift, Interval
        SetTimer MovementLoop, -10 
    } else {
        ToolTip "Macro Stopped"
        SetTimer ToolTip, -1000
        SetTimer CompensateDrift, 0 
        LiftKeys() 
    }
}

; Funcs

MovementLoop()
{
    Loop 11 {
        if !MacroRunning 
            return
        Send "{PgUp}"
        Sleep 5
    }

    Loop {
        if !MacroRunning {
            LiftKeys() 
            break
        }
            
        ; MAIN MOVEMENT PATTERN
        Send "{Lbutton down}"
   
        Send "{w Down}"
        SafeSleep(300) 
        Send "{w Up}"
        SafeSleep(50) 
        
        Send "{d Down}"
        Send "{s Down}"
        SafeSleep(403) 
        Send "{d Up}"
        Send "{s Up}"
        SafeSleep(50) 
        
        Send "{a Down}"
        SafeSleep(300) 
        Send "{a Up}" 
        SafeSleep(50) 
        
        Send "{s Down}" 
        SafeSleep(300) 
        Send "{s Up}"
        SafeSleep(50) 
     
        Send "{w Down}"
        Send "{d Down}"
        SafeSleep(403) 
        Send "{w Up}"
        Send "{d Up}"
        SafeSleep(50) 
        
        Send "{a Down}"
        SafeSleep(300) 
        Send "{a up}"
        SafeSleep(50) 
    }
}

SafeSleep(duration) {
    EndTime := A_TickCount + duration
    while (A_TickCount < EndTime) {
        if !MacroRunning
            Exit
        
        while isDrifting { 
            if !MacroRunning
                Exit
            Sleep 50 
        }
        Sleep 10
    }
}

CompensateDrift()
{
    Global isDrifting
    
    if !WinActive("Roblox") or !MacroRunning
        return

    TargetColor := 0x01D8FF 
    Variation := 15 
    
    WinGetClientPos &WinX, &WinY, &WinW, &WinH, "Roblox"
    CenterX := WinW / 2
    CenterY := WinH / 2
    
    ScanY_Start := Integer(WinH * 0.10)
    ScanY_End   := Integer(WinH * 0.90)

    DeadZoneX := WinW * 0.05 
    DeadZoneY := WinH * 0.05 

    if PixelSearch(&FoundX, &FoundY, 0, ScanY_Start, WinW, ScanY_End, TargetColor, Variation)
    {
        isDrifting := true
        LiftKeys()
        
        LoopLimit := 0
        
        Loop 
        {
            if !MacroRunning or LoopLimit > 40 
                break

            if !PixelSearch(&FoundX, &FoundY, 0, ScanY_Start, WinW, ScanY_End, TargetColor, Variation)
                break 

            DiffX := FoundX - CenterX
            DiffY := FoundY - CenterY

            if (Abs(DiffX) < DeadZoneX && Abs(DiffY) < DeadZoneY)
                break

            if (Abs(DiffX) > DeadZoneX) {
                PressDuration := Abs(DiffX) * 0.8 
                PressDuration := Min(Max(PressDuration, 30), 150) 
                
                DirKey := (DiffX > 0) ? "d" : "a"
                Send "{" DirKey " down}"
                Sleep PressDuration
                Send "{" DirKey " up}"
            }

            if (Abs(DiffY) > DeadZoneY) {
                PressDuration := Abs(DiffY) * 0.8 
                PressDuration := Min(Max(PressDuration, 30), 150) 
                
                DirKey := (DiffY > 0) ? "s" : "w"
                Send "{" DirKey " down}"
                Sleep PressDuration
                Send "{" DirKey " up}"
            }
            
            LoopLimit++
            Sleep 50 
        }
        
        isDrifting := false
    }
}

LiftKeys()
{
    Send "{Lbutton up}"
    for key in ["w", "a", "s", "d"]
        if GetKeyState(key)
            Send "{" key " Up}"
}

SaveAndExit(*)
{
    Saved := MyGui.Submit(false)
    
    IniWrite(Saved.ServerLink, IniFile, "General", "PrivateServer")
    IniWrite(Saved.CloseBrowser, IniFile, "General", "CloseBrowser")
    IniWrite(Saved.DriftTime, IniFile, "General", "DriftTime")
    
    ExitApp()
}

MyGui.OnEvent("Close", SaveAndExit)