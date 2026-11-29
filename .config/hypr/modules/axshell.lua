local function ax(command)
    return hl.dsp.exec_cmd(
        "fabric-cli exec ax-shell '" .. command .. "'"
    )
end

-- Dashboard
hl.bind("SUPER + D", ax('notch.open_notch("dashboard")'))

-- Launcher
hl.bind("SUPER + SPACE", ax('notch.open_notch("launcher")'))

-- Bluetooth
hl.bind("SUPER + B", ax('notch.open_notch("bluetooth")'))

-- Pins
hl.bind("SUPER + ALT + Q", ax('notch.open_notch("pins")'))

-- Kanban
hl.bind("SUPER + N", ax('notch.open_notch("kanban")'))

-- Tmux
hl.bind("SUPER + T", ax('notch.open_notch("tmux")'))

-- Clipboard
hl.bind("SUPER + SHIFT + V", ax('notch.open_notch("cliphist")'))

-- Toolbox
hl.bind("SUPER + ALT + S", ax('notch.open_notch("tools")'))

-- Overview
hl.bind("SUPER + TAB", ax('notch.open_notch("overview")'))

-- Wallpapers
hl.bind("SUPER + COMMA", ax('notch.open_notch("wallpapers")'))

-- Audio mixer
hl.bind("SUPER + ALT + M", ax('notch.open_notch("mixer")'))

-- Emoji picker
hl.bind("SUPER + PERIOD", ax('notch.open_notch("emoji")'))

-- Power menu
hl.bind("SUPER + ESCAPE", ax('notch.open_notch("power")'))

-- Reload CSS
hl.bind("SUPER + SHIFT + B", ax('app.set_css()'))

-- Restart Ax-Shell without UWSM
hl.bind("SUPER + ALT + B", hl.dsp.exec_cmd(
    "killall ax-shell 2>/dev/null; sleep 1; /usr/bin/python /home/Kerbecs/.config/Ax-Shell/main.py"
))
