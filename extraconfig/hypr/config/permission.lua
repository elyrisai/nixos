----- PERMISSIONS ----
-- W: permission changes here require a Hyprland restart and are not applied on-the-fly for security reasons

hl.config({ ecosystem = { enforce_permissions = true } })

-- hl.permission({ binary = ".quickshell-wrapped", type = "screencopy", mode = "allow" })
hl.permission({
	binary = "/nix/store/[a-z0-9]{32}-quickshell-[0-9.]*/bin/quickshell",
	type = "screencopy",
	mode = "allow",
})

hl.permission({
	binary = "/nix/store/[a-z0-9]{32}-xdg-desktop-portal-hyprland-[0-9.]*/libexec/xdg-desktop-portal-hyprland",
	type = "screencopy",
	mode = "allow",
})
hl.permission({ binary = "${pkgs.wf-recorder}/bin/wf-recorder", type = "screencopy", mode = "allow" })
hl.permission({ binary = "/nix/store/[a-z0-9]{32}-noctalia-[0-9.]*/bin/noctalia", type = "screencopy", mode = "allow" })
hl.permission({
	binary = "/nix/store/[a-z0-9]{32}-noctalia-[0-9.]*/bin/.noctalia-wrapped",
	type = "screencopy",
	mode = "allow",
})
hl.permission({ binary = "/nix/store/[a-z0-9]{32}-grim-[0-9.]*/bin/grim", type = "screencopy", mode = "allow" })
hl.permission({
	binary = "/nix/store/[a-z0-9]{32}-.xdg-desktop-portal-hyprland-[0-9.]*/bin/hyprland-share-picker",
	type = "screencopy",
	mode = "allow",
})
