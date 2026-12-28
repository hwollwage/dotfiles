-- ====================
-- WINDOWRULES.lua
-- ====================

-- notifications blur
hl.layer_rule({ match = { namespace = "notifications" }, blur = true })
-- rofi animation
hl.layer_rule({ match = { namespace = "rofi" }, animation = "slide" })
hl.animation({ leaf = "layers", enabled = true, speed = 0.5, bezier = "default" })

-- copyq rules float, size, pos
hl.window_rule({
	match = { class = "^(com\\.github\\.hluk\\.copyq)$" },
	-- match = { class = "^(copyq)$" },
	float = true,
	size = "600 700",
	-- move = "35% 30%",
	center = true,
})

-- pip brave
hl.window_rule({
	match = { class = "^(brave-browser)$", title = "(?i).*picture[- ]in[- ]picture.*" },
	float = true,
	size = "370 210",
	center = true,
	pin = true,
})

-- dolphin properties
hl.window_rule({
	match = { class = "^(org\\.kde\\.dolphin)$", title = "^(Properties for .*)$" },
	float = true,
	size = "400 500",
	center = true,
	stay_focused = true,
})
-- brave-popup
hl.window_rule({
	match = { class = "^brave-browser$", initial_title = "^Untitled - Brave$" },
	float = true,
	center = true,
	size = "600 700",
})
-- mpv music player
hl.window_rule({
	match = { class = "mpv-music" },
	float = true,
	size = { 195, 195 },
	move = { "monitor_w * 0.89", "monitor_h * 0.05" },
	pin = true,
})
-- vbox
hl.window_rule({
	match = {
		class = "^(VirtualBox)$",
		title = "negative:^(Oracle VirtualBox Manager)$",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "^(VirtualBoxVM)$",
		title = "negative:^.*\\[Running\\].*$",
	},
	float = true,
})
hl.window_rule({
	match = {
		class = "^(VirtualBox|VirtualBoxVM)$",
		title = "^(.* - Settings|VirtualBox - Settings|Preferences)$",
	},
	size = { 800, 600 },
	center = true,
})
-- qdisk
hl.window_rule({ match = { class = "^(QDiskInfo)$" }, float = true, size = { 800, 600 }, center = true })
-- gnome clocks / alarm
hl.window_rule({ match = { class = "org.gnome.clocks" }, float = true, size = { 400, 500 }, center = true })
-- display picker (obs, zoom, etc)
hl.window_rule({ match = { class = "hyprland-share-picker" }, float = true, size = { 400, 500 }, center = true })
-- archive manager fileroller
hl.window_rule({ match = { class = "org.gnome.FileRoller" }, float = true, size = { 800, 600 }, center = true })
-- mpv video player
hl.window_rule({ match = { class = "mpv" }, float = true, size = { 1280, 720 }, center = true, pin = true })
-- kde passwd popup
hl.window_rule({ match = { class = "org.kde.kded6" }, float = true, size = { 800, 600 }, center = true })
-- file picker popup
hl.window_rule({ match = { class = "xdg-desktop-portal-gtk" }, float = true, center = true })
-- floating nmtui
hl.window_rule({ match = { class = "^(floating-nmtui)$" }, float = true, size = { 600, 500 }, center = true })
-- gwenview img
hl.window_rule({ match = { class = "^(org.kde.gwenview)$" }, float = true, size = { 1280, 720 }, center = true })
-- audio controll
hl.window_rule({ match = { class = "org.pulseaudio.pavucontrol" }, float = true, size = { 800, 700 }, center = true })
-- bluetooth tui
hl.window_rule({ match = { class = "^(floating-bluetui)$" }, float = true, size = { 700, 400 }, center = true })
-- calculator (qalculate-gtk)
hl.window_rule({ match = { class = "qalculate-gtk" }, float = true, size = { 200, 250 }, center = true })
-- circuitjs
hl.window_rule({ match = { class = "^(Circuit JS1)$" }, float = true, size = { 800, 600 }, center = true })
-- kde dolphin edit default app
hl.window_rule({ match = { class = "^(org.kde.keditfiletype)$" }, float = true, size = { 800, 600 }, center = true })
-- kate float
hl.window_rule({ match = { class = "^(org.kde.kate)$" }, float = true, size = { 1200, 800 }, center = true })
-- libreoffice override
hl.window_rule({ match = { class = "^(libreoffice.*|soffice.*)$" }, suppress_event = "maximize fullscreen" })
-- emote stay focus
hl.window_rule({ match = { class = "^(emote)$" }, float = true, stay_focused = true, center = true })
