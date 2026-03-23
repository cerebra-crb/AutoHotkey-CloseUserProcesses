#Requires AutoHotkey v2.0

F1:: CloseUserProcesses()

CloseUserProcesses() {
    ; 白名单进程（不可关闭）
excludeList := [
    "explorer.exe",
    "taskmgr.exe",
    "autohotkey.exe",
    "sihost.exe",
    "TextInputHost.exe",
    "csrss.exe",
    "wininit.exe",
    "winlogon.exe",
    "services.exe",
    "lsass.exe",
    "svchost.exe",
    "RuntimeBroker.exe",
    "dwm.exe",
    "System",
    "System Idle Process",
    "wallpaper32.exe"  ; 添加到排除列表中
]

    ; 系统路径（不可关闭）
systemDirs := [
    A_WinDir "\System32\",
    A_WinDir "\SysWOW64\",
    "C:\Program Files\WindowsApps\"
]

    closedCount := 0

    for proc in ProcessGetList() {
        try {
            exeName := proc.Name
            exePath := proc.Path
            pid := proc.PID

            ; 白名单检查
            if IsInList(exeName, excludeList)
                continue

            ; 系统目录检查
            if IsSystemPath(exePath, systemDirs)
                continue

            ; 尝试关闭
            ProcessClose(pid)
            closedCount++
        }
        catch {
            ; 忽略权限或其他错误
        }
    }

    ; 无论是否关闭，都重新启动explorer.exe
    Run "explorer.exe"

    TrayTip "清理结果", closedCount ? ("已关闭 " closedCount " 个进程") : "无可关闭进程", 1
}

IsSystemPath(exePath, systemDirs) {
    if !exePath || StrLen(exePath) < 5
        return true  ; 无路径或异常路径，保险起见跳过

    for dir in systemDirs {
        if InStr(exePath, dir)
            return true
    }
    return false
}

IsInList(exeName, list) {
    lowerName := StrLower(exeName)
    for item in list {
        if (lowerName = StrLower(item))
            return true
    }
    return false
}

ProcessGetList() {
    processes := []
    for proc in ComObjGet("winmgmts:").ExecQuery("Select * From Win32_Process") {
        try {
            processes.Push({
                Name: proc.Name,
                Path: proc.ExecutablePath,
                PID: proc.ProcessId
            })
        } catch {
            ; 某些系统进程可能无法访问路径
        }
    }
    return processes
}
