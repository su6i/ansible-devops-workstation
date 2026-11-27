-- ====================================================================
-- WezTerm Configuration (Cross-Platform DevOps & Persian BiDi Setup)
-- ====================================================================

local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Cross-platform font fallback (Nerd Font + Monospace Persian Vazir Code + Vazirmatn)
config.font = wezterm.font_with_fallback({
  'JetBrainsMono Nerd Font',
  'Vazir Code',
  'Vazirmatn',
})
config.font_size = 11.0

-- Bidirectional text / RTL support (seamless Persian rendering)
config.bidi_enabled = true
config.bidi_direction = 'LeftToRight'

-- Color scheme & appearance
config.color_scheme = 'Catppuccin Mocha'
config.window_background_opacity = 0.95
config.macos_window_background_blur = 20

-- Window padding
config.window_padding = {
  left = 8,
  right = 8,
  top = 8,
  bottom = 8,
}

-- Tab bar appearance
config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false

-- Behavior
config.automatically_reload_config = true
config.window_close_confirmation = 'NeverPrompt'
config.scrollback_lines = 10000

-- macOS Option keys: Left Option composes French/AZERTY symbols (~, {, [, |, \), Right Option acts as terminal Alt/Meta
config.send_composed_key_when_left_alt_is_pressed = true
config.send_composed_key_when_right_alt_is_pressed = false

-- Cursor style
config.default_cursor_style = 'BlinkingBar'

return config
