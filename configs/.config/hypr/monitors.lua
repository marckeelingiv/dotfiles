-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- List current monitors and supported resolutions with: hyprctl monitors all

local omarchy_gdk_scale = 3
local omarchy_monitor_scale = 3

hl.env("GDK_SCALE", tostring(omarchy_gdk_scale))

-- Arrange the external displays to match their physical left-to-right order.
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 3 })
hl.monitor({ output = "desc:Hewlett Packard HP 27er 3CM73112YP", mode = "1920x1080@60", position = "1920x0", scale = 1.25 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "3456x0", scale = 1.25 })

-- Configure a specific monitor.
-- hl.monitor({ output = "DP-2", mode = "2560x1440@144", position = "0x0", scale = 1 })

-- Portrait/rotated secondary monitor (transform: 1 = 90°, 3 = 270°).
-- hl.monitor({ output = "DP-2", mode = "preferred", position = "auto", scale = 1, transform = 1 })
