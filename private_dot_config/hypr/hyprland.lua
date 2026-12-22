----------------
--- PLUGINS
----------------
local hs = require("hyprsplit")
hs.config({
  num_workspaces = 5,
  persistent_workspaces = true
})

----------------
-- MONITORS
----------------
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080", position = "0x0", scale = 1 })
hl.monitor({ output = "DP-1", mode = "2560x1440", position = "1920x0", scale = 1.25 })
hl.monitor({ output = "HDMI-A-2", mode = "1920x1080", position = "3968x0", scale = 1 })

----------------
-- AUTOSTART
----------------
hl.on("hyprland.start", function()
  -- hl.exec_cmd("hyprpm reload -n")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
  hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("systemctl --user restart pipewire")
  hl.exec_cmd("~/.config/hypr/scripts/xdph")
  hl.exec_cmd("~/.config/hypr/scripts/v4l2.sh")
  hl.exec_cmd("sh -c 'killall hypridle; sleep 3; hypridle'")
  hl.exec_cmd("~/.azotebg-hyprland")
  hl.exec_cmd("waybar")
  hl.exec_cmd("dunst")
  hl.exec_cmd("thunar --daemon")
  hl.exec_cmd("playerctld daemon")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("hyprctl dispatch movecursor 2944 576")
  hl.exec_cmd([[hyprctl setcursor "Catppuccin Mocha Blue" 32]])
  -- hl.exec_cmd("systemctl --user start ica-browser.service")
end)

----------------
-- ENVIRONMENT
----------------
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

----------------
-- CONFIG
----------------
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 1,
    col = {
      active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },
    layout = "master",
    allow_tearing = true,
    resize_on_border = true,
    snap = {
      enabled = true,
      window_gap = 5,
      monitor_gap = 10,
      respect_gaps = true,
    },
  },

  decoration = {
    rounding_power = 2.4,
    rounding = 18,
    blur = {
      enabled = true,
      xray = true,
      special = false,
      new_optimizations = true,
      size = 10,
      passes = 3,
      brightness = 1,
      noise = 0.05,
      contrast = 0.89,
      vibrancy = 0.5,
      vibrancy_darkness = 0.5,
      popups = false,
      popups_ignorealpha = 0.6,
      input_methods = true,
      input_methods_ignorealpha = 0.8,
    },
    shadow = {
      enabled = true,
      range = 50,
      -- offset = "0 4",
      offset = { 0, 4 },
      -- render_power = 10,
      render_power = 4,
      color = "rgba(00000088)",
    },
    dim_inactive = true,
    dim_strength = 0.05,
    dim_special = 0.07,
  },

  animations = {
    enabled = true,
  },

  input = {
    kb_layout = "se",
    kb_variant = "",
    kb_model = "",
    kb_options = "",
    kb_rules = "",
    repeat_rate = 50,
    repeat_delay = 250,
    follow_mouse = 1,
    touchpad = {
      natural_scroll = false,
    },
    sensitivity = 0,
  },

  group = {
    groupbar = {
      font_size = 10,
      font_weight_active = "bold",
      font_weight_inactive = "bold",
      gradients = false,
      indicator_height = 3,
      rounding_power = 2.4,
      rounding = 18,
      gradient_rounding_power = 2.4,
      gradient_rounding = 12,
      col = {
        active = { colors = { "rgba(33ccffaa)", "rgba(00ff99aa)" }, angle = 45 },
        inactive = "rgba(595959aa)",
      },
    },
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    force_default_wallpaper = 0,
    enable_swallow = true,
    swallow_regex = "^(Alacritty|kitty)$",
    focus_on_activate = true,
    font_family = "Noto Sans Mono",
  },

  binds = {
    scroll_event_delay = 0,
  },

  xwayland = {
    force_zero_scaling = true,
  },

  cursor = {
    default_monitor = "DP-1",
    no_warps = true,
  },

  ecosystem = {
    no_donation_nag = true,
    no_update_news = true,
  },

  dwindle = {
    preserve_split = true,
  },

  master = {
    -- new_status = "slave", -- was master temp bugfix fixed with 1.57.0
    new_status = "master", -- was master temp bugfix
    mfact = 0.5,
    -- new_on_top = false,    -- was true temp bugfix
    new_on_top = true, -- was true temp bugfix
  },
})

----------------
-- ANIMATIONS
----------------
hl.curve("default", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("wind", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.13, 0.99 }, { 0.29, 1.08 } } })
hl.curve("liner", { type = "bezier", points = { { 1, 1 }, { 1, 1 } } })
hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "wind", style = "popin" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 7, bezier = "overshot", style = "popin" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "overshot", style = "popin" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 6, bezier = "overshot", style = "slide" })
hl.animation({ leaf = "layers", enabled = true, speed = 5, bezier = "default", style = "popin" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "overshot", style = "slidevert" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "liner" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 5, bezier = "liner", style = "once" })

----------------
-- WORKSPACES
----------------
for i = 1, 5 do
  hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-1", layout_opts = { orientation = "right" } })
end

for i = 6, 10 do
  hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-2" })
end

-- Single floating/tiled - No gaps
--hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
--hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })

----------------
-- WINDOW RULES
----------------
-- Floating windows - No border
hl.window_rule({ name = "floating-borderless", match = { float = true }, border_size = 0 })

-- Tiled windows - No shadow
hl.window_rule({ name = "tiled-no-shadow", match = { float = false }, no_shadow = true })

-- Single tiled window - No border, no rounding
hl.window_rule({ name = "no-border-single-tiled-window", match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
--hl.window_rule({ name = "no-rounding-single-tiled-window", match = { float = false, workspace = "w[tv1]" }, rounding = 0 })

-- Opacity
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.90 0.85" })
hl.window_rule({ match = { class = "^(kitty)$", title = "^(.*Nvim)$" }, opacity = "0.95 0.90" })
hl.window_rule({ match = { class = "^(neovide)$", title = "^(.*NVIM)$" }, opacity = "1.00 0.95" })
hl.window_rule({ match = { class = "^(signal)$" }, opacity = "0.90 0.85" })
hl.window_rule({ match = { class = "^(Slack)$" }, opacity = "0.90 0.85" })
hl.window_rule({ match = { title = "^(Spotify.*)$" }, opacity = "0.80 0.80" })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, opacity = "0.90 0.85" })
hl.window_rule({ match = { class = "^(thunar)$" }, opacity = "0.90 0.85" })

-- Modals and common dialogs
hl.window_rule({ match = { modal = true }, float = true })
hl.window_rule({ match = { modal = true }, center = true })
hl.window_rule({ match = { class = "^(jetbrains-.*)$" }, no_initial_focus = true })
hl.window_rule({ match = { class = "^(brave-.*-Default)$" }, center = true })
hl.window_rule({ match = { class = "^(brave-.*-Default)$" }, float = true })

local dialog_titles = {
  "^(Open File)(.*)$",
  "^(Choose Files)(.*)$",
  "^(Select a File)(.*)$",
  "^(Choose wallpaper)(.*)$",
  "^(Open Folder)(.*)$",
  "^(Save As)(.*)$",
  "^(Save File)(.*)$",
  "^(Library)(.*)$",
  "^(File Upload)(.*)$",
  "^(.*)(wants to save)$",
  "^(.*)(wants to open)$",
}

for _, title in ipairs(dialog_titles) do
  hl.window_rule({ match = { title = title }, center = true })
  hl.window_rule({ match = { title = title }, float = true })
end

hl.window_rule({ match = { title = "^(Choose wallpaper)(.*)$" }, size = { "monitor_w*.60", "monitor_h*.65" } })
hl.window_rule({ match = { title = "^(.*)(wants to save)$" }, size = { "monitor_w*.60", "monitor_h*.65" } })
hl.window_rule({ match = { title = "^(.*)(wants to open)$" }, size = { "monitor_w*.60", "monitor_h*.65" } })

-- Picture-in-Picture
local pip = [[^([Pp]icture[-\s]?[Ii]n[-\s]?[Pp]icture)(.*)$]]
hl.window_rule({ match = { title = pip }, float = true })
hl.window_rule({ match = { title = pip }, keep_aspect_ratio = true })
hl.window_rule({ match = { title = pip }, move = { "monitor_w*.73", "monitor_h*.72" } })
hl.window_rule({ match = { title = pip }, size = { "monitor_w*.25", "monitor_h*.25" } })
hl.window_rule({ match = { title = pip }, pin = true })

-- Program window rules
local function float_center_size(class, size)
  hl.window_rule({ match = { class = class }, center = true })
  hl.window_rule({ match = { class = class }, float = true })
  if size then hl.window_rule({ match = { class = class }, size = size }) end
end

float_center_size("^(azote)$", { "monitor_w*.60", "monitor_h*.65" })
float_center_size("^(brave-browser)$", { "monitor_w*.94", "monitor_h*.89" })
-- hl.window_rule({ match = { class = "^chromium-ica$" }, workspace = "special:ica silent", float = true })
hl.window_rule({ match = { class = "^(discord)$" }, monitor = "HDMI-A-1" })
hl.window_rule({ match = { class = "^(discord)$" }, center = true })
hl.window_rule({ match = { class = "^(discord)$" }, float = true })
hl.window_rule({ match = { class = "^(discord)$" }, no_screen_share = true })
hl.window_rule({ match = { class = "^(discord)$" }, size = { 1600, 768 } })
float_center_size("^(firefox)$", { "monitor_w*.94", "monitor_h*.89" })
hl.window_rule({ match = { class = "^(hyprland-share-picker)$" }, float = true })
hl.window_rule({ match = { class = "^(hyprland-share-picker)$" }, stay_focused = true })
hl.window_rule({ match = { class = "^(Hypnotix.*)$" }, float = true })
float_center_size("^(floating-kitty)$", { "monitor_w*.45", "monitor_h*.45" })
float_center_size("^(kvantummanager)$")
float_center_size("^(neovide)$", { "monitor_w*.90", "monitor_h*.85" })
float_center_size("^(com.nextcloud.desktopclient.nextcloud)$")
hl.window_rule({ match = { class = "^(com.nextcloud.desktopclient.nextcloud)$" }, stay_focused = true })
float_center_size("^(nm-connection-editor)$", { "monitor_w*.45", "monitor_h*.45" })
float_center_size("^(nwg-look)$")
float_center_size("^(org.pulseaudio.pavucontrol)$", { "monitor_w*.45", "monitor_h*.45" })
float_center_size("^(qt[5-6]ct)$", { "monitor_w*.45", "monitor_h*.45" })
float_center_size("^(ristretto)$", { "monitor_w*.80", "monitor_h*.85" })
hl.window_rule({ match = { class = "^(Rofi)$" }, float = true })
hl.window_rule({ match = { class = "^(Rofi)$" }, no_anim = true })
hl.window_rule({ match = { class = "^(Rofi)$" }, stay_focused = true })
hl.window_rule({ match = { class = "^(signal)$" }, monitor = "HDMI-A-1" })
hl.window_rule({ match = { class = "^(signal)$" }, center = true })
hl.window_rule({ match = { class = "^(signal)$" }, float = true })
hl.window_rule({ match = { class = "^(signal)$" }, no_screen_share = true })
hl.window_rule({ match = { class = "^(signal)$" }, size = { 1600, 768 } })
hl.window_rule({ match = { title = "^(Spotify.*)$" }, monitor = "HDMI-A-1" })
hl.window_rule({ match = { title = "^(Spotify.*)$" }, center = true })
hl.window_rule({ match = { title = "^(Spotify.*)$" }, float = true })
hl.window_rule({ match = { title = "^(Spotify.*)$" }, size = { "monitor_w*.95", "monitor_h*.90" } })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, monitor = "HDMI-A-1" })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, center = true })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, float = true })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, no_screen_share = true })
hl.window_rule({ match = { class = "^(org.telegram.desktop)$" }, size = { 1600, 768 } })
hl.window_rule({
  name = "telegram-media-viewer",
  match = {
    initial_class = [[^org\.telegram\.desktop$]],
    initial_title = "^Media viewer$",
  },
  float = true,
  fullscreen = false,
  suppress_event = "fullscreen maximize",
  size = { 800, 600 },
  center = true,
})
float_center_size("^(thunar)$", { "monitor_w*.60", "monitor_h*.65" })
float_center_size("^(dev.zed.Zed)$", { "monitor_w*.95", "monitor_h*.90" })

-- Window to workspace
hl.window_rule({ match = { class = "^(signal)$" }, workspace = "2 silent" })
hl.window_rule({ match = { title = "^(Spotify( Premium)?)$" }, workspace = "3 silent" })

-- Idle inhibit
hl.window_rule({ match = { class = "^(brave-browser)$", title = "^(.*YouTube.*)$" }, idle_inhibit = "focus" })
hl.window_rule({ match = { class = "^(brave-browser)$" }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { class = "^(com.github.iwalton3.jellyfin-media-player)$" }, idle_inhibit = "fullscreen" })
hl.window_rule({ match = { class = "^(Hypnotix.*)$" }, idle_inhibit = "always" })
hl.window_rule({ match = { class = "^(neovide)$" }, idle_inhibit = "fullscreen" })

-- Example window rules that are useful
hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  no_focus = true,
})

hl.window_rule({ match = { pin = true }, border_color = { colors = { "rgba(33ccff55)", "rgba(33ccff55)", "rgba(33ccff55)" } } })
hl.window_rule({ match = { pin = true }, border_size = 1 })

----------------
-- LAYER RULES
----------------
hl.layer_rule({ match = { namespace = "wallpaper" }, no_anim = true })
hl.layer_rule({ match = { namespace = "waybar" }, no_anim = true })
hl.layer_rule({ name = "no_anim_for_selection", match = { namespace = "selection" }, no_anim = true })

----------------
-- BINDS
----------------
local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.window.center())
hl.bind(mainMod .. " + D",
  hl.dsp.exec_cmd("killall rofi || rofi -normal-window -show drun -modi drun,ssh -theme ~/.config/hypr/themes/rofi.rasi"))

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "d" }))

hl.bind(mainMod .. " + SHIFT + left", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.workspace.move({ monitor = "r" }))

-- hyprsplit plugin binds
for i = 1, 5 do
  hl.bind("SUPER + " .. i, hs.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. i, hs.dsp.window.move({ workspace = i, follow = false }))
end

-- Zoom
local function zoomfunction(delta)
  local zoom = hl.get_config("cursor:zoom_factor")

  zoom = math.max(1.0, math.min(3.0, zoom + delta))

  hl.config({
    cursor = {
      zoom_factor = zoom
    }
  })
end
hl.bind(mainMod .. " + mouse_down", function() zoomfunction(0.3) end)
hl.bind(mainMod .. " + mouse_up", function() zoomfunction(-0.3) end)
hl.bind(mainMod .. " + SHIFT + mouse_down", function() hl.config({ cursor = { zoom_factor = 1.0 } }) end)
hl.bind(mainMod .. " + SHIFT + mouse_up", function() hl.config({ cursor = { zoom_factor = 1.0 } }) end)
hl.bind(mainMod .. " + plus", function() zoomfunction(0.3) end, { repeating = true, description = "Screen: Zoom in" })
hl.bind(mainMod .. " + minus", function() zoomfunction(-0.3) end, { repeating = true, description = "Screen: Zoom out" })
hl.bind(mainMod .. " + 0", function() hl.config({ cursor = { zoom_factor = 1.0 } }) end)

-- Move/resize windows with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Main keybindings
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 2 }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd("kitty --single-instance"))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd("kitty --single-instance --class floating-kitty"))
hl.bind(mainMod .. " + J", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + K", hl.dsp.layout("cycleprev"))
hl.bind(mainMod .. " + Tab", function()
  hl.dispatch(hl.dsp.window.cycle_next())
  hl.dispatch(hl.dsp.group.next())
  hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.group.prev())
hl.bind(mainMod .. " + H", hl.dsp.window.resize({ x = -40, y = -40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + L", hl.dsp.window.resize({ x = 40, y = 40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + Return", hl.dsp.layout("swapwithmaster"))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("swapnext"))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.layout("swapprev"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("addmaster"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("removemaster"))
hl.bind(mainMod .. " + U", hl.dsp.focus({ urgent_or_last = true }))
hl.bind(mainMod .. " + O", hl.dsp.layout("orientationcycle"))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(mainMod .. " + P", hl.dsp.window.pin())
hl.bind(mainMod .. " + V",
  hl.dsp.exec_cmd(
    "cliphist list | rofi -dmenu -normal-window -theme ~/.config/hypr/themes/rofi.rasi | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("killall rofi || networkmanager_dmenu"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())

-- Media keys
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --toggle"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --inc"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.config/hypr/scripts/volume.sh --dec"),
  { locked = true, repeating = true })
hl.bind("XF86AudioNext",
  hl.dsp.exec_cmd(
    [[playerctl next || playerctl position `bc <<< "100 * $(playerctl metadata mpris:length) / 1000000 / 100"`]]),
  { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

-- Resize submap
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
  hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
  hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
  hl.bind("up", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
  hl.bind("down", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
  hl.bind(mainMod .. " + L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
  hl.bind(mainMod .. " + H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
  hl.bind(mainMod .. " + K", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
  hl.bind(mainMod .. " + J", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
  hl.bind("escape", hl.dsp.submap("reset"))
end)

-- VPN toggle
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd("~/.local/bin/switchvpn"))

-- toggle chromium-ica
-- hl.bind(mainMod .. " + I", hl.dsp.workspace.toggle_special("ica"))

-- Screenshot
-- Mark area
hl.bind("Print", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | swappy -f -]]))
-- Capture screen
hl.bind("CTRL + Print",
  hl.dsp.exec_cmd([[grim -g "$(slurp -o)" $(xdg-user-dir PICTURES)/screenshots/$(date +'Screenshot_%Y%m%d_%H%M%S.png')]]))
-- Capture all screens
hl.bind("CTRL + SHIFT + Print",
  hl.dsp.exec_cmd([[grim $(xdg-user-dir PICTURES)/screenshots/$(date +'Screenshot_%Y%m%d_%H%M%S.png')]]))
-- Capture current window
hl.bind("CTRL + ALT + Print",
  hl.dsp.exec_cmd(
    [[grim -g "$(hyprctl activewindow -j | jq -r '. | select (.pid? and .hidden == false) | "\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')" $(xdg-user-dir PICTURES)/screenshots/$(date +'Screenshot_%Y%m%d_%H%M%S.png')]]))
