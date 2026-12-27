local autostrat = {
  { cmd = "kdeconnectd" },
  { cmd = "kdeconnect-indicator" },
  { cmd = "syncthing --no-browser" },
  { cmd = "noctalia" },
  { cmd = "otd-daemon" },
  { cmd = "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP" },
  { cmd = "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP" },
  { cmd = "systemctl --user start xdg-desktop-portal-hyprland" },
  { cmd = "systemctl --user start hyprland-session.target" },
  { cmd = "flatpak run app.zen_browser.zen", rule = { workspace = "1" } },
}

hl.on("hyprland.start", function()
  for _, start in ipairs(autostrat) do
    hl.exec_cmd(start.cmd, start.rule)
  end
end
)
