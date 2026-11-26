on run
    set appPath to POSIX path of (path to me)
    set targetPath to do shell script "/usr/bin/dirname " & quoted form of appPath
    set userApps to (POSIX path of (path to home folder)) & "Applications"
    if targetPath is "/Applications" or targetPath is userApps then
        set targetPath to POSIX path of (path to home folder)
        tell application "Finder"
            try
                set targetPath to POSIX path of (target of front window as alias)
            end try
        end tell
    end if
    my launchGemini(targetPath)
end run

on open droppedItems
    if (count droppedItems) is not 1 then
        display alert "Gemini Now" message "请一次拖入一个文件夹。"
        return
    end if
    set targetPath to POSIX path of (item 1 of droppedItems)
    try
        do shell script "/bin/test -d " & quoted form of targetPath
        my launchGemini(targetPath)
    on error
        display alert "Gemini Now" message "请拖入文件夹，而不是文件。"
    end try
end open

on launchGemini(targetPath)
    set appPath to POSIX path of (path to me)
    set runnerPath to appPath & "Contents/Resources/launch.zsh"
    set innerCommand to "source " & quoted form of runnerPath & " " & quoted form of targetPath
    set terminalCommand to "cd -- " & quoted form of targetPath & " && /bin/zsh -lic " & quoted form of innerCommand
    try
        tell application "Terminal"
            activate
            do script terminalCommand
        end tell
    on error errorText
        display alert "Gemini Now 启动失败" message errorText
    end try
end launchGemini
