SetTitleMatchMode, 2 ;Match by title contents (doesn't have to be full title)

CapsLock::Esc
Esc::CapsLock

LAlt & 1::
RAlt & 1::
    if (WinExist("ahk_exe chrome.exe")) ;Uses PATH env variable to find process (can check in cmd whether the exe is set in the PATH)
    {
        if (!WinActive("ahk_exe chrome.exe"))
        {
            WinActivate, ahk_exe chrome.exe
        }
        else
            WinMinimize, ahk_exe chrome.exe
    }
    else
        Run, chrome.exe
return

LAlt & 2::
RAlt & 2::
    if (WinExist("ahk_exe obsidian.exe"))
    {
        if (!WinActive("ahk_exe obsidian.exe"))
        {
            WinActivate, ahk_exe obsidian.exe
        }
        else
            WinMinimize, ahk_exe obsidian.exe
    }
    else
        Run, obsidian.exe
return

LAlt & 3::
RAlt & 3::
    if (WinExist("ahk_exe Code.exe"))
    {
        if (!WinActive("ahk_exe Code.exe"))
        {
            WinActivate, ahk_exe Code.exe
        }
        else
            WinMinimize, ahk_exe Code.exe
    }
    else
        Run, Code.exe
return

LAlt & 4::
RAlt & 4::
    if (WinExist("Exceed")) ;Checks window title instead of process
    {
        if (!WinActive("Exceed"))
        {
            WinActivate, Exceed
        }
        else
            WinMinimize, Exceed
    }
return

LAlt & 5::
RAlt & 5::
    if (WinExist("ahk_exe SumatraPDF.exe"))
    {
        if (!WinActive("ahk_exe SumatraPDF.exe"))
        {
            WinActivate, SumatraPDF
        }
        else
            WinMinimize, SumatraPDF
    }
    else
        Run, SumatraPDF.exe
return

LAlt & 7::
RAlt & 7::
    WinGet, chats, List, ChatGPT ahk_exe ChatGPT.exe
    Loop, %chats%
    {
        hwnd := chats%A_Index%
        WinGet, exStyle, ExStyle, ahk_id %hwnd%

        if !(exStyle & 0x40000) ; Skip the pet
            continue

        if WinActive("ahk_id " hwnd)
            WinMinimize, ahk_id %hwnd%
        else
            WinActivate, ahk_id %hwnd%
        break
    }
return

LAlt & 8::
RAlt & 8::
    if (WinExist("WhatsApp"))
    {
        if (!WinActive("WhatsApp"))
        {
            WinActivate, WhatsApp
        }
        else
            WinMinimize, WhatsApp
    }
return

LAlt & 9::
RAlt & 9::
    if (WinExist("Outlook"))
    {
        if (!WinActive("Outlook"))
        {
            WinActivate, Outlook
        }
        else
            WinMinimize, Outlook
    }
    else
        Run, OUTLOOK.exe
return

LAlt & 0::
RAlt & 0::
    if (WinExist("ahk_exe Slack.exe"))
    {
        if (!WinActive("ahk_exe Slack.exe"))
        {
            WinActivate, ahk_exe Slack.exe
        }
        else
            WinMinimize, ahk_exe Slack.exe
    }
    else
        Run, Slack.exe
return