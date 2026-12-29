hl.window_rule({
	match = { class = "blueman-manager" },
	float = true,
})
hl.window_rule({
	match = { class = "com.mitchellh.ghostty", title = "edit-in-nvim.sh" },
	float = true,
})
hl.window_rule({
	match = { class = "com.mitchellh.ghostty", title = "nmtui-connect" },
	float = true,
})

-- Needs the Hypr-DarkWindow plugin, which loads after this file is first read.
-- Hyprland reads it again once the plugin is in, and the rule applies then.
if hl.plugin.darkwindow ~= nil then
	hl.window_rule({
		match = { class = "anki" },
		["darkwindow:shade"] = "chromakey bkg=[0 0 0] targetOpacity=0.67",
	})
end
