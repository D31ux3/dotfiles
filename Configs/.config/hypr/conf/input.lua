-- https://wiki.hypr.land/Configuring/Basics/Variables/#input

-- Mouse speed for this machine lives in input_local.lua (not versioned), written in DPI:
--   return { mouse_dpi = 1600, dpi = 800 }
-- mouse_dpi is what the mouse is set to in hardware (Piper / the vendor's tool),
-- dpi is how fast you want the pointer to feel. Without the file the speed is left as it is.
local sensitivity = 0
local file = io.open(os.getenv("HOME") .. "/.config/hypr/conf/input_local.lua")
if file then
    file:close()
    -- require (not dofile) so Hyprland watches the file and reloads when it is saved
    local spd = require("conf.input_local")
    -- With the flat profile libinput multiplies the movement by (1 + sensitivity),
    -- so dpi / mouse_dpi is the multiplier. It can go from 0x to 2x the hardware DPI.
    sensitivity = math.max(-1, math.min(1, spd.dpi / spd.mouse_dpi - 1))
end

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "altgr-intl", -- US keys; AltGr gives ñ, á, é, ¿, ¡...
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        accel_profile = "flat", -- no acceleration: the same hand movement always moves the pointer the same distance
        sensitivity   = sensitivity,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})
