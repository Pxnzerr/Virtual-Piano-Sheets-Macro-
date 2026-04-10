#SingleInstance Force
#Persistent
#NoEnv
SetBatchLines, -1

Gui, +AlwaysOnTop -MaximizeBox
Gui, Color, 2b2b2b, 1e1e1e
Gui, Font, s10 cWhite, Segoe UI

Gui, Font, s14 bold c00A2ED
Gui, Add, Text, x10 y15 w420 Center, 🎹 Roblox Virtual Piano Autoplayer 🎹
Gui, Font, s9 norm cWhite

Gui, Add, GroupBox, x10 y50 w420 h85 c00A2ED, ℹ️ Informações e Atalhos
Gui, Add, Text, xp+10 yp+20 w400, Cole as partituras na caixa abaixo.
Gui, Add, Text, xp yp+20 w400, Atalhos para tocar: - (Menos), = (Igual), [ (Esq), ] (Dir)
Gui, Font, s8 italic c888888
Gui, Add, Text, xp yp+25 w400, Modificações por TULULU | Interface Atualizada
Gui, Font, s10 norm cWhite

Gui, Add, GroupBox, x10 y145 w420 h180 c00A2ED, 🎼 Partitura
Gui, Add, Edit, xp+10 yp+25 R8 w400 vPianoMusic gSheetChanged -VScroll, 

Gui, Add, GroupBox, x10 y335 w420 h70 c00A2ED, 🎵 Próximas Notas
Gui, Font, s12 bold c00FF00
Gui, Add, Edit, xp+10 yp+25 ReadOnly w400 h30 vNextNotes Center, 
Gui, Font, s10 norm cWhite

Gui, Font, s11 bold
Gui, Add, Button, x10 y420 w420 h45 vTogglePlayStopButton gTogglePlayStop Default, ▶️ INICIAR (Ativar Atalhos)

Gui, Show, w440 h480, Piano Autoplayer v2.1

PianoMusic := ""
CurrentPos := 1
DisplayPos := 1
KeyPressStartTime := 0
KeyDelay := 0.1
isPlaying := false

Suspend, On

return

PlayNextNote()
{
    global PianoMusic, CurrentPos, DisplayPos, KeyDelay, KeyPressStartTime
    Gui, Submit, Nohide
    DisplayMusic := PianoMusic
    PianoMusic := RegExReplace(PianoMusic, "`n|`r|/| ")

    if (CurrentPos > StrLen(PianoMusic))
    {
        CurrentPos := 1
        DisplayPos := 1
    }

    if (CurrentPos <= StrLen(PianoMusic) && A_TickCount - KeyPressStartTime < 3000)
    {
        if (RegExMatch(PianoMusic, "U)(\[.*]|.)", Keys, CurrentPos))
        {
            CurrentPos += StrLen(Keys)

            while (DisplayPos <= StrLen(DisplayMusic) && InStr(" `n`r/", SubStr(DisplayMusic, DisplayPos, 1)))
                DisplayPos++

            DisplayPos += StrLen(Keys)

            Keys := Trim(Keys, "[]")
            SendInput, {Raw}%Keys%

            NextNotes := SubStr(DisplayMusic, DisplayPos, 90)
            GuiControl,, NextNotes, %NextNotes%
            
            Sleep, %KeyDelay%
        }
    }
}

-::
=::
[::
]::
    KeyPressStartTime := A_TickCount
    PlayNextNote()
    KeyPressStartTime := 0
return

TogglePlayStop:
    isPlaying := !isPlaying
    if (isPlaying)
    {
        Suspend, Off
        GuiControl,, TogglePlayStopButton, ⏹️ PARAR (Desativar Atalhos)
    }
    else
    {
        Suspend, On
        GuiControl,, TogglePlayStopButton, ▶️ INICIAR (Ativar Atalhos)
        CurrentPos := 1
        DisplayPos := 1
        GuiControl,, NextNotes
    }
return

SheetChanged:
    Gui, Submit, Nohide
    CurrentPos := 1
    DisplayPos := 1
    GuiControl,, NextNotes
return

GuiClose:
    ExitApp