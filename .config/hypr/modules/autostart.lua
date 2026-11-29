hl.on("hyprland.start", function ()

    -- Wallpaper daemon
    hl.exec_cmd("awww-daemon")

    -- Restore last wallpaper
    hl.exec_cmd("sleep 2; awww img \"$(readlink -f ~/.current.wall)\"")

    -- Ax-Shell
    hl.exec_cmd("sleep 3; cd ~/.config/Ax-Shell && /usr/bin/python main.py")

    -- Clipboard
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Idle manager
    hl.exec_cmd("hypridle")

end)
