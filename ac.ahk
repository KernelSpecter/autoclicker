#NoEnv
SetBatchLines -1
ListLines Off

clickSpeed := 1  
toggleKey := "F6"  ; Press F6 to start/stop
stopKey := "ESC"  ; Press ESC to emergency stop

isClicking := false

TrayTip, AutoClicker, AutoClicker Started`nToggle: %toggleKey%`nStop: %stopKey%, 10

Hotkey, %toggleKey%, ToggleClicking

Hotkey, %stopKey%, EmergencyStop

Menu, Tray, NoStandard
Menu, Tray, Add, Toggle Clicking (%toggleKey%), ToggleClicking
Menu, Tray, Add, Emergency Stop (%stopKey%), EmergencyStop
Menu, Tray, Add, 
Menu, Tray, Add, About, ShowAbout
Menu, Tray, Add,
Menu, Tray, Add, Exit, ExitScript
Menu, Tray, Default, Toggle Clicking (%toggleKey%)

return

ToggleClicking:
    isClicking := !isClicking
    
    if (isClicking)
    {
        TrayTip, AutoClicker, Clicking ACTIVE, 10
        GoSub, ClickLoop
    }       
    else
    {
        TrayTip, AutoClicker, Clicking STOPPED, 10
    }
return

ClickLoop:
    Loop
    {
        if (!isClicking)
            break
        Click
        Sleep, %clickSpeed%
    }
return

EmergencyStop:
    isClicking := false
    TrayTip, AutoClicker, EMERGENCY STOP - Script Terminated, 10
    Sleep, 1000
    ExitApp
return

RButtonUp:
    if (A_ClickControl = "")
    {
        Menu, Tray, Show
    }
return

ShowAbout:
    cps := 1000 / clickSpeed
    MsgBox, 0, AutoClicker Info, AutoClicker v1.0`n`nFeatures:`n- Toggle: %toggleKey%`n- Emergency Stop: %stopKey%`n- Current CPS: ~%cps%`n`nModify clickSpeed variable to adjust CPS, 10
return

ExitScript:
    ExitApp
return