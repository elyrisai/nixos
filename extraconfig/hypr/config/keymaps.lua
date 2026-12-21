local mod = "SUPER + "
local ipc = "noctalia msg "
-- local appLauncher = "noctalia msg panel-toggle launcher"
local appLauncher = "vicinae toggle"
local runPrefix = "uwsm app -- "
local terminal = "foot"
local fileManager = "luciole"
local webBrowser = "zen-beta"
local zenSeco = "zen-beta --profile ~/.config/zen/seco"
local zenRi = "zen-beta --profile ~/.config/zen/nicas"

-- 1. Applications
hl.bind(mod .. "Return", hl.dsp.exec_cmd(runPrefix .. terminal .. " --title footFloat"), { desc = "Float Terminal" })
hl.bind(mod .. "A", hl.dsp.exec_cmd(runPrefix .. appLauncher), { desc = "Open Application Launcher" })
hl.bind(mod .. "T", hl.dsp.exec_cmd(runPrefix .. terminal), { desc = "Launch Terminal" })
hl.bind(mod .. "F", hl.dsp.exec_cmd(runPrefix .. fileManager), { desc = "File Manager" })
hl.bind(mod .. "W", hl.dsp.exec_cmd(runPrefix .. webBrowser), { desc = "Web Browser (main)" })
hl.bind(mod .. "CTRL + W", hl.dsp.exec_cmd(runPrefix .. zenSeco), { desc = "Web Browser (Seco)" })
hl.bind(mod .. "SHIFT + W", hl.dsp.exec_cmd(runPrefix .. zenRi), { desc = "Web Browser (ricus)" })

hl.bind(mod .. "CTRL + B", hl.dsp.exec_cmd(runPrefix .. "foot --title footFloat -e btop"), { desc = "System Monitor" })
hl.bind(mod .. "CTRL + C", hl.dsp.exec_cmd(runPrefix .. "foot -e cmatrix"), { desc = "cmatrix" })

-- 2. SHELL
local cc = "panel-toggle control-center "
hl.bind("ALT + TAB", hl.dsp.exec_cmd(ipc .. "window-switcher hold"), { desc = "Switch Window" })
hl.bind(
	"ALT + SHIFT + TAB",
	hl.dsp.exec_cmd(ipc .. "window-switcher hold reverse"),
	{ desc = "Switch Window (reverse)" }
)
hl.bind("CTRL + ALT + TAB", hl.dsp.exec_cmd(ipc .. "window-switcher current"), { desc = "Switch window (current)" })

hl.bind("F1", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"), { desc = "Noctalia launcher" })
hl.bind("CTRL + F1", hl.dsp.exec_cmd(ipc .. "panel-toggle blackbartblues/keymap:panel"), { desc = "View keymaps" })
hl.bind("CTRL + F2", hl.dsp.exec_cmd(ipc .. "panel-toggle 8bury/mini-docker:manager"), { desc = "Docker status" })
hl.bind("CTRL + F3", hl.dsp.exec_cmd(ipc .. "panel-open launcher /tm"), { desc = "View running tmus sessions" })
hl.bind("CTRL + F4", hl.dsp.exec_cmd(ipc .. "panel-open noctalia/notes:panel"), { desc = "Quick Notes" })
hl.bind("CTRL + F7", hl.dsp.exec_cmd(ipc .. cc .. " media"), { desc = "Media Playback" })
hl.bind("CTRL + F9", hl.dsp.exec_cmd(ipc .. "wallpaper-random"), { desc = "Pick Wallpaper" })
hl.bind("CTRL + SHIFT + F9", hl.dsp.exec_cmd(ipc .. "panel-toggle noctalia/wallhaven:browser"))
hl.bind("SHIFT + F9", hl.dsp.exec_cmd(ipc .. "nightlight-toggle"), { desc = "Night Light" })
hl.bind("ALT + F9", hl.dsp.exec_cmd(ipc .. "theme-mode-toggle"), { desc = "Toggle Theme Mode" })
hl.bind("CTRL + F10", hl.dsp.exec_cmd(ipc .. cc .. "system"), { desc = "System Monitor" })
hl.bind("F12", hl.dsp.exec_cmd(ipc .. "bar-toggle"), { desc = "Status Bar" })
hl.bind("CTRL + F12", hl.dsp.exec_cmd(ipc .. cc), { desc = "Toggle Control Center" })
hl.bind("SHIFT+F12", hl.dsp.exec_cmd(ipc .. "dock-toggle"), { desc = "Dock Toggle" })
hl.bind("ALT + F12", hl.dsp.exec_cmd(ipc .. "settings-toggle"), { desc = "Settings" })
hl.bind("SUPER + F12", hl.dsp.exec_cmd(ipc .. "panel-toggle session"), { desc = "Session Menu" })

hl.bind(mod .. "ALT + F", hl.dsp.exec_cmd("vicinae vicinae://launch/files/search"), { desc = "Search Files" })
hl.bind(mod .. "V", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"), { desc = "Clipboard" })
-- hl.bind("V", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"), { desc = "Clipboard" })
-- hl.bind("V", hl.dsp.exec_cmd("vicinae vicinae://launch/clipboard/history"), { desc = "Clipboard" })

-- screenshots
hl.bind("Print", hl.dsp.exec_cmd("grim - | wl-copy"), { desc = "Screenshot (clipboard)" })
hl.bind(mod .. "Print", hl.dsp.exec_cmd(ipc .. " screenshot-region"), { desc = "Screenshot (region)" })
hl.bind(
	"CTRL + Print",
	hl.dsp.exec_cmd('grim -g "$(slurp)" - | satty -f - -o ~/Pictures/screenshot/img_%H%M.png'),
	{ desc = "Take shot and edit" }
)
hl.bind(
	"SHIFT + Print",
	hl.dsp.exec_cmd("grim ~/Pictures/shots/img_$(date '+%Y%m%d_%H%M%S').png"),
	{ desc = "Take a screenshot" }
)

hl.bind("CTRL + XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. " dpms-on"), { desc = "Turn Monitors On" })
hl.bind("CTRL + XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. " dpms-off"), { desc = "Turn Monitors Off" })
hl.bind("ALT + XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. " brightness-up"), { desc = "Inc Brightness" })
hl.bind("ALT + XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. " brightness-down"), { desc = "Dec Brightness" })

-- 3. Media
-- 3. Media (Hardware Keys)
-- These use 'locked = true' to work on lockscreen
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(ipc .. "volume-up"), { desc = "Volume increase" }, { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(ipc .. "volume-down"), { desc = "Volume decrease" }, { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(ipc .. " volume-mute"), { desc = "Volume mute" }, { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(ipc .. "media previous"), { desc = "Media previous" }, { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(ipc .. "media next"), { desc = "Media next" }, { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(ipc .. "media playPause"), { desc = "Media pause/play" }, { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(ipc .. "media pause"), { desc = "Media pause" }, { locked = true })
hl.bind("XF86Mail", hl.dsp.exec_cmd(ipc .. "notification-show"), { desc = "Notifications" }, { locked = true })
hl.bind("XF86Favorites", hl.dsp.exec_cmd(runPrefix .. "zen-beta https://localhost:9090"), { desc = "Bookmarks" })

-- 4. WINDOW
hl.bind(mod .. " + Q", hl.dsp.window.close(), { desc = "Close Active Window" })
hl.bind(mod .. " + CTRL + F", hl.dsp.window.fullscreen({ action = "toggle" }), { desc = "Fullscreen Window" })
hl.bind(mod .. " + CTRL + SPACE", hl.dsp.window.float({ action = "toggle" }), { desc = "Floating Mode" })
hl.bind(mod .. " + P", hl.dsp.window.pseudo(), { desc = "Toggle Pseudotile Mode" })

hl.bind(mod .. " + mouse:272", hl.dsp.window.resize(), { mouse = true, desc = "Resize window" })
hl.bind(mod .. " + mouse:273", hl.dsp.window.drag(), { mouse = true, desc = "Drag window" })
hl.bind(mod .. " + mouse:274", hl.dsp.window.kill(), { mouse = true, desc = "Kill window" })

hl.bind("ALT + Tab", function() -- switch window
	hl.dispatch(hl.dsp.window.cycle_next()) -- Change focus to another window
	hl.dispatch(hl.dsp.window.bring_to_top()) -- Bring it to the top
end, { desc = "Bring next window on top" })

--  Window actions
local function layout_bind(bind_table)
	return function()
		local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
		local layout = workspace.tiled_layout
		if not workspace then
			return
		end

		if bind_table[layout] then
			hl.dispatch(bind_table[layout])
		end
	end
end
-- FOCUS DIRECTIONAL KEYS
hl.bind(
	mod .. " + H",
	layout_bind({
		scrolling = hl.dsp.layout("move -col"),
		dwindle = hl.dsp.focus({ direction = "left" }),
		master = hl.dsp.focus({ direction = "left" }),
	}),
	{ desc = "Focus on Left" }
)
hl.bind(
	mod .. " + J",
	layout_bind({
		-- scrolling = hl.dsp.layout("move -row"),
		dwindle = hl.dsp.focus({ direction = "down" }),
		master = hl.dsp.focus({ direction = "down" }),
	}),
	{ desc = "Focus on Down" }
)
hl.bind(
	mod .. " + K",
	layout_bind({
		-- scrolling = hl.dsp.layout("move up"),
		dwindle = hl.dsp.focus({ direction = "up" }),
		master = hl.dsp.focus({ direction = "up" }),
	}),
	{ desc = "Focus on Up" }
)

hl.bind(
	mod .. " + L",
	layout_bind({
		scrolling = hl.dsp.layout("move +col"),
		dwindle = hl.dsp.focus({ direction = "right" }),
		master = hl.dsp.focus({ direction = "right" }),
	}),
	{ desc = "Focus on Right" }
)

hl.bind(
	"SUPER + ALT + H",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol l"),
		dwindle = hl.dsp.layout("swapsplit"),
		monocle = hl.dsp.layout("cycleprev"),
		master = hl.dsp.layout("cycleprev"),
	}),
	{ desc = "Alter current window on left" }
)

hl.bind(
	"SUPER + ALT + L",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol r"),
		dwindle = hl.dsp.layout("togglesplit"),
		monocle = hl.dsp.layout("cyclenext"),
		master = hl.dsp.layout("cyclenext"),
	}),
	{ desc = "Alter current window on right" }
)

hl.bind(mod .. " + SHIFT + H", hl.dsp.layout("colresize -conf"), { desc = "Resize window (left)" })
hl.bind(mod .. " + SHIFT + L", hl.dsp.layout("colresize +conf"), { desc = "Resize window (right)" })

hl.bind(mod .. " + R", hl.dsp.submap("resize"), { desc = "Resize window (submap)" }) -- resize windows
hl.define_submap("resize", function()
	hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 10, y = -10, relative = true }), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- 5. WORKSPACEs
hl.bind(mod .. " + END", hl.dsp.focus({ workspace = "empty" }), { desc = "empty workspace" })
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e+1" }), { desc = "Next workspace" })
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }), { desc = "Previous workspace" })
hl.bind(mod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }), { desc = "Next Workspace" })
hl.bind(mod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }), { desc = "Previous Workspace" })

for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }), { desc = "Switch to workspace " .. i })
	hl.bind(
		mod .. " + SHIFT + " .. key,
		hl.dsp.window.move({ workspace = i }),
		{ desc = "Move window to workspace " .. i }
	)
end

-- hl.bind(mod .. "SPACE", hl.plugin.gloview.toggle)
-- hl.bind("SUPER + CTRL + TAB", hl.plugin.gloview.desktop)
-- hl.bind("SUPER + CTRL + TAB", hl.plugin.gloview.allworkspaces)
--
-- hl.bind("SUPER + bracketright", hl.plugin.gloview.next)
-- hl.bind("SUPER + bracketleft", hl.plugin.gloview.prev)
-- hl.bind("SUPER + 2", function()
-- 	hl.plugin.gloview.setworkspace(2)
-- end)

-- Special workspaces
hl.bind(mod .. " + E", hl.dsp.workspace.toggle_special("temp"), { desc = "Temporary workspace" })
hl.bind(mod .. " + O", hl.dsp.workspace.toggle_special("shellAcess"), { desc = "Special workspace" })
hl.bind(
	mod .. " + SHIFT + E",
	hl.dsp.window.move({ workspace = "special:temp" }),
	{ desc = "Move window to Temporary workspace" }
)
hl.bind(
	mod .. " + SHIFT + O",
	hl.dsp.window.move({ workspace = "special:shellAcess" }),
	{ desc = "Move window to Special workspace" }
)

hl.bind(mod .. " + C", hl.dsp.submap("switchWorkspaces"), { desc = "Workspace switch (submap)" })
hl.define_submap("switchWorkspaces", function()
	hl.bind("escape", hl.dsp.submap("reset"))
	for i = 1, 10 do
		local key = i % 10 -- 10 maps to key 0
		hl.bind(key, hl.dsp.focus({ workspace = i }), { desc = "Switch to workspace" .. i })
	end
end)
