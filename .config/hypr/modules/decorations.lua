-- Dynamic Matugen colors
local colors = {
    primary = "ffb3ae",
    background = "1a1111",
}

local home = os.getenv("HOME")
local file = io.open(
    home .. "/.config/Ax-Shell/config/hypr/colors.conf",
    "r"
)

if file then
    for line in file:lines() do
        local key, value = line:match(
            "^%$([%w_]+)%s*=%s*(%x+)%s*$"
        )

        if key and value and #value == 6 then
            colors[key] = value
        end
    end

    file:close()
end

hl.config({
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 2,

        col = {
            active_border = {
                colors = {
                    "rgba(" .. colors.primary .. "ff)"
                }
            },
            inactive_border =
                "rgba(" .. colors.background .. "ff)",
        },

        resize_on_border = false,
        allow_tearing = false,
    },

    decoration = {
        rounding = 14,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 10,
            render_power = 2,
            color = 0x40000000,
        },

        blur = {
            enabled = true,
            size = 1,
            passes = 3,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

hl.curve("axBezier", {
    type = "bezier",
    points = {{0.4, 0.0}, {0.2, 1.0}}
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 2.5,
    bezier = "axBezier",
    style = "popin 80%"
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 2.5,
    bezier = "axBezier"
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2.5,
    bezier = "axBezier"
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2.5,
    bezier = "axBezier",
    style = "slidefade 20%"
})
