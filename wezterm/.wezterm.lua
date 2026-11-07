-- ==========================================
-- .wezterm.lua - managed by dotfiles
-- ==========================================
local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- ---------- Theme ----------
-- Tokyo Night keeps the cyan and green of the Oh My Zsh "cloud" prompt distinct
config.color_scheme = 'Tokyo Night'

-- ---------- Font ----------
config.font = wezterm.font 'JetBrains Mono'
config.font_size = 14.0

return config
