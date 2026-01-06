
#Requires AutoHotkey v1.1.36
#Include %A_ScriptDir%
#Include .\lib\LocaleInfo.ahk
;==============================================================
; getLocaleTextDirection — Gets a locale's text reading direction (LTR/RTL) from IREADINGLAYOUT
;
; GitHub: https://github.com/SevenKeyboard/get-locale-text-direction
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_getLocaleTextDirection
{
    static _ := VersionManager_getLocaleTextDirection._init()
    _init()    {
        global
        GETLOCALETEXTDIRECTION_VERSION := "1.0.0"
        if (!this._verCheck(LOCALEINFO_VERSION, "1.0.0"))
            throw exception("LocaleInfo version 1.x is required (minimum 1.0.0).")
        return true
    }
    _verCheck(byRef actual, required)    {
        if !isSet(actual)
            return false
        actualMajor     := strSplit(actual, ".",, 2)[1]
        requiredMajor   := strSplit(required, ".",, 2)[1]
        if (actualMajor !== requiredMajor)
            return false
        return verCompare(actual, ">=" required)
    }
}
getLocaleTextDirection(localeName := "NAME_USER_DEFAULT", default := "LTR")    {
    /*
    Windows 7 and later: The reading layout for text. Possible values are defined in the following table.
    */
    switch (LocaleInfo.getEx(localeName, "IREADINGLAYOUT")) ;  LOCALE_IREADINGLAYOUT
    {
        case 0:     return "LTR" ;  Read from left to right, as for the English (United States) locale.
        case 1:     return "RTL" ;  Read from right to left, as for Arabic locales.
        case 2:     return "LTR" ;  Either read vertically from top to bottom with columns going from right to left, or read in horizontal rows from left to right, as for the Japanese (Japan) locale.
        case 3:     return "LTR" ;  Read vertically from top to bottom with columns going from left to right, as for the Mongolian (Mongolian) locale.
        default:    return default
    }
}