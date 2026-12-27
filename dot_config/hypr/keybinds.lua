local MAIN_MOD = "SUPER"
local TERMINAL = "kitty"
local FILE_MANAGER = TERMINAL .. " -e yazi"
local BROWSER_PRIV = "flatpak run app.zen_browser.zen --private-window"

local function closeAllWindowsCurrentWorkspace()
    local cws = hl.get_active_special_workspace() or hl.get_active_workspace()
    local windows = hl.get_windows({ workspace = cws })

    for _,w in pairs(windows) do
        hl.dispatch(hl.dsp.window.close({ window = w }))
    end
end

local binds = {
-- General
  { key = MAIN_MOD .. " + Q",           dispatch = hl.dsp.exec_cmd(TERMINAL) },
  { key = MAIN_MOD .. " + B",           dispatch = hl.dsp.exec_cmd(BROWSER_PRIV) },
  { key = MAIN_MOD .. " + P",           dispatch = hl.dsp.window.pin() },
  { key = MAIN_MOD .. " + C",           dispatch = hl.dsp.window.close() },
  { key = MAIN_MOD .. " + V",           dispatch = hl.dsp.window.float({ action = "toggle" }) },
  { key = MAIN_MOD .. " + F12",         dispatch = hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'") },
  { cmd = "SUPER + BackSpace",          dispatch = closeAllWindowsCurrentWorkspace  },
  { key = "Print",                      dispatch = hl.dsp.exec_cmd("flameshot gui") },

-- Special workspaces
  { key = MAIN_MOD .. " + S",            dispatch = hl.dsp.workspace.toggle_special("terminal") } ,
  { key = MAIN_MOD .. " + X",            dispatch = hl.dsp.workspace.toggle_special("btop") },
  { key = MAIN_MOD .. " + E",            dispatch = hl.dsp.workspace.toggle_special("file_manager") },
  { key = MAIN_MOD .. " + M",            dispatch = hl.dsp.workspace.toggle_special("music") } ,

-- Noctalia
  { key = MAIN_MOD .. " + space",        dispatch = hl.dsp.exec_cmd("noctalia msg panel-toggle launcher") },
  { key = MAIN_MOD .. " + apostrophe",   dispatch = hl.dsp.exec_cmd("noctalia msg session lock") },
  { key = MAIN_MOD .. " + period",       dispatch = hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper") },
  { key = "HOME",                        dispatch = hl.dsp.exec_cmd("noctalia msg panel-toggle control-center") },

-- Window managing
  { key = MAIN_MOD .. " + H",            dispatch = hl.dsp.focus({ direction = "left" }) },
  { key = MAIN_MOD .. " + L",            dispatch = hl.dsp.focus({ direction = "right" }) },
  { key = MAIN_MOD .. " + K",            dispatch = hl.dsp.focus({ direction = "up" }) },
  { key = MAIN_MOD .. " + J",            dispatch = hl.dsp.focus({ direction = "down" }) },
  { key = MAIN_MOD .. " + F",            dispatch = hl.dsp.window.fullscreen() },
  { key = MAIN_MOD .. " + bracketleft",  dispatch = hl.dsp.focus({ workspace = "-1" }) },
  { key = MAIN_MOD .. " + bracketright", dispatch = hl.dsp.focus({ workspace = "+1" }) },
  { key = MAIN_MOD .. " + mouse:272",    dispatch = hl.dsp.window.drag(),                                                                                          { mouse = true } },
  { key = MAIN_MOD .. " + mouse:273",    dispatch = hl.dsp.window.resize(),                                                                                        { mouse = true } },
  { key = MAIN_MOD .. " + CTRL + H",     dispatch = hl.dsp.layout("colresize -0.15") },
  { key = MAIN_MOD .. " + CTRL + L",     dispatch = hl.dsp.layout("colresize +0.15") },
  { key = MAIN_MOD .. " + SHIFT + L",    dispatch = hl.dsp.window.move({ direction = "r" }) },
  { key = MAIN_MOD .. " + SHIFT + H",    dispatch = hl.dsp.window.move({ direction = "l" }) },

-- Laptop multimedia keys for volume and LCD brightness
  { key = "XF86AudioRaiseVolume",        dispatch = hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true } },
  { key = "XF86AudioLowerVolume",        dispatch = hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true } },
  { key = "XF86AudioMute",               dispatch = hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true } },
  { key = "XF86MonBrightnessUp",         dispatch = hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true } },
  { key = "XF86MonBrightnessDown",       dispatch = hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true } },

-- Audio control
  { key = "XF86AudioNext",               dispatch = hl.dsp.exec_cmd("playerctl next"), { locked = true } },
  { key = "XF86AudioPause",              dispatch = hl.dsp.exec_cmd("playerctl play-pause"), { locked = true } },
  { key = "XF86AudioPlay",               dispatch = hl.dsp.exec_cmd("playerctl play-pause"), { locked = true } },
  { key = "XF86AudioPrev",               dispatch = hl.dsp.exec_cmd("playerctl previous"), { locked = true } },
  { key = "Pause",                       dispatch = hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle") },
}

for _, bind in ipairs(binds) do
  hl.bind(bind.key, bind.dispatch)
end


-- Workspaces auto run
local workspaces_on_empty = {
  ["special:terminal"] = {TERMINAL},
  ["special:btop"] = {TERMINAL .. " -e btop"},
  ["special:file_manager"] = {FILE_MANAGER},
  ["special:music"] = {"ytm-rs"}
}

hl.on("workspace.created", function(ws)
  if not ws.is_empty then return end

  local program = ws.id and workspaces_on_empty[tostring(ws.id)] or workspaces_on_empty[ws.name]
  if program == nil then return end

  local cmd, provided_rules = table.unpack(program)
  local rules = {}
  if provided_rules ~= nil then
    for k, v in provided_rules do rules[k] = v end
  end

  rules.workspace = (ws.id and tostring(ws.id) or ws.name) .. " silent"
  hl.exec_cmd(cmd, rules)
end)

local function moveWindowsCurrentWorkspace(ws, follow)
    local cws = hl.get_active_special_workspace() or hl.get_active_workspace()
    local windows = hl.get_windows({ workspace = cws })

    for _, w in pairs(windows) do
        hl.dispatch(
            hl.dsp.window.move({
                window = w,
                workspace = ws,
                follow = follow
            })
        )
    end
end

for i = 1, 10 do
	local key = i % 10
	hl.bind(MAIN_MOD .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(MAIN_MOD .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))

  hl.bind(MAIN_MOD .. " + SHIFT + Z + " .. key, function()
        moveWindowsCurrentWorkspace(i, true)
    end)

  hl.bind(MAIN_MOD .. " + CTRL + SHIFT + " .. key, function()
      moveWindowsCurrentWorkspace(i, false)
  end)
end


