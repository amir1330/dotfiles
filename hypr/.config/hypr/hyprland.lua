-- Hyprland 0.57+ (Lua config). Minimal: no animations, no rounding, no blur.
-- Everything compositor-side is native Hyprland — no sway helper scripts.

hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1 })

hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")
hl.env("QT_QPA_PLATFORMTHEME_QT6", "gtk3")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 0,
        border_size = 4,
        layout = "dwindle",
        resize_on_border = false,
        allow_tearing = false,
        col = {
            active_border = { colors = { "rgba(79590cff)" } },
            inactive_border = "rgba(7f7667ff)",
        },
    },
    decoration = {
        rounding = 0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = false },
        blur = { enabled = false },
    },
    -- master switch on, but every leaf is off below except a tiny
    -- fullscreen/bar fade that hides the one-frame background flash.
    animations = { enabled = true },
    input = {
        kb_layout = "us,ru",
        follow_mouse = 1,
        sensitivity = 0,
        accel_profile = "flat",
        touchpad = {
            natural_scroll = true,
            disable_while_typing = true,
            tap_to_click = true,
            middle_button_emulation = true,
        },
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = -1,
        focus_on_activate = true,
    },
    dwindle = { preserve_split = true },
    render = { ctm_animation = 0 },
})

-- Hard cuts make fullscreen toggle flash the wallpaper for one frame
-- (bar hides before the window covers it). 80ms fade instead.
hl.animation({ leaf = "global", enabled = false })
hl.animation({ leaf = "windows", enabled = true, speed = 0.8, bezier = "default" })
hl.animation({ leaf = "layers", enabled = true, speed = 0.8, bezier = "default" })
hl.animation({ leaf = "windowsIn", enabled = false })
hl.animation({ leaf = "windowsOut", enabled = false })
hl.animation({ leaf = "workspaces", enabled = false })
hl.animation({ leaf = "fade", enabled = false })
hl.animation({ leaf = "border", enabled = false })
hl.animation({ leaf = "zoomFactor", enabled = false })

-- DMS regenerates this fragment from the current wallpaper palette.
pcall(require, "dms.colors")

hl.on("hyprland.start", function()
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE HYPRLAND_INSTANCE_SIGNATURE GTK_USE_PORTAL")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE HYPRLAND_INSTANCE_SIGNATURE GTK_USE_PORTAL")
    hl.exec_cmd("systemctl --user restart dms.service")
    hl.exec_cmd("systemctl --user restart hex.service")
    hl.exec_cmd("pkill -f '^python3 /usr/bin/libinput-gestures' ; setsid libinput-gestures -c ~/.config/libinput-gestures/hypr.conf")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprsunset")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("udiskie")
end)

local mod = "SUPER"

-- basics ---------------------------------------------------------------
hl.bind(mod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + D", hl.dsp.exec_cmd("dms ipc call launcher toggle"))
hl.bind(mod .. " + SHIFT + D", hl.dsp.exec_cmd("dms ipc call spotlight-bar toggle"))
hl.bind(mod .. " + B", hl.dsp.exec_cmd("qutebrowser"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("/usr/bin/nautilus --new-window"))
hl.bind(mod .. " + Z", hl.dsp.exec_cmd("dms ipc call control-center toggle"))
hl.bind(mod .. " + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind(mod .. " + SHIFT + W", hl.dsp.exec_cmd("dms ipc call dash toggle wallpaper"))
hl.bind(mod .. " + N", hl.dsp.exec_cmd("dms ipc call dash toggle overview"))
hl.bind(mod .. " + comma", hl.dsp.exec_cmd("dms ipc call settings toggle"))
hl.bind(mod .. " + slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))
hl.bind(mod .. " + C", hl.dsp.exec_cmd("~/.local/bin/hex dictation toggle"))

-- lock / session -------------------------------------------------------
hl.bind(mod .. " + ALT + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock"), { locked = true })
hl.bind(mod .. " + SHIFT + C", function()
    hl.reload_config()
end)
hl.bind(mod .. " + SHIFT + Q", hl.dsp.exec_cmd("hyprshutdown"))

-- night light (hyprsunset) ---------------------------------------------
hl.bind(mod .. " + CTRL + SHIFT + N", hl.dsp.exec_cmd("hyprctl hyprsunset temperature 5000"), { locked = true })
hl.bind(mod .. " + CTRL + ALT + N", hl.dsp.exec_cmd("hyprctl hyprsunset identity"), { locked = true })

-- recording ------------------------------------------------------------
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("dms ipc call quickCapture recordToggle"))
hl.bind(mod .. " + CTRL + R", hl.dsp.exec_cmd("dms ipc call quickCapture recordToggleMode region"))

-- screenshots ----------------------------------------------------------
hl.bind("print", hl.dsp.exec_cmd("dms ipc call quickCapture screenshot full edit"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd("dms ipc call quickCapture screenshot region edit"))

-- keyboard layout ------------------------------------------------------
hl.bind(mod .. " + space", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- focus / move ---------------------------------------------------------
hl.bind(mod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + down",  hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))

hl.bind(mod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- workspaces -----------------------------------------------------------
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + CTRL + L", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + CTRL + H", hl.dsp.focus({ workspace = "e-1" }))

-- layout ---------------------------------------------------------------
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + X", hl.dsp.layout("togglesplit"))
hl.bind(mod .. " + S", hl.dsp.window.pseudo())
hl.bind(mod .. " + W", hl.dsp.group.toggle())
hl.bind(mod .. " + tab", hl.dsp.group.next())

-- mouse ----------------------------------------------------------------
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- media / brightness ---------------------------------------------------
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("dms ipc call audio mute"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("dms ipc call audio decrement 2"), { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("dms ipc call audio increment 2"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("dms ipc call mic mute"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("dms ipc call brightness decrement 5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("dms ipc call brightness increment 5"), { locked = true, repeating = true })
hl.bind(mod .. " + CTRL + minus", hl.dsp.exec_cmd("dms ipc call brightness decrement 5"), { locked = true })
hl.bind(mod .. " + CTRL + equal", hl.dsp.exec_cmd("dms ipc call brightness increment 5"), { locked = true })

-- window rules ---------------------------------------------------------
hl.window_rule({ match = { title = "^Quick Capture$" }, float = true, center = true, border_size = 0 })
hl.window_rule({ match = { title = "^Keybinds$" }, float = true, center = true })
hl.window_rule({ match = { class = "^(org.gnome.Characters)$" }, float = true })
hl.window_rule({ match = { class = "^(galculator)$" }, float = true })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, float = true })
hl.window_rule({ match = { class = "^(blueman-manager)$" }, float = true })
hl.window_rule({ match = { class = "^(bluetui)$" }, float = true })
hl.window_rule({ match = { class = "^(nmtui)$" }, float = true })
hl.window_rule({ match = { class = "^(xdman-Main)$" }, float = true })
hl.window_rule({ match = { class = "^(Windscribe)$" }, float = true })

-- DMS layers: no animations (global animations are off anyway)
hl.layer_rule({ match = { namespace = "^(dms|dms:.*)$" }, no_anim = true })
