local wezterm = require('wezterm')
local keybinds = require('keybinds')
local mousebinds = require('mousebinds')
local tabline = wezterm.plugin.require("https://github.com/michaelbrusegard/tabline.wez")

local is_macos = wezterm.target_triple:find('darwin') ~= nil

local config = {}

-- Font
local font_families = {
	{
		family = 'MonaspiceNe Nerd Font',
		harfbuzz_features = {
			'calt',
			'clig',
			'liga',
			-- 'ss01',
			-- 'ss02',
			-- 'ss03',
			-- 'ss04',
			-- 'ss05',
			-- 'ss06',
			-- 'ss07',
			-- 'ss08'
		}
	},
}

if is_macos then
	table.insert(font_families, 'Menlo')
	table.insert(font_families, 'Apple Color Emoji')
end

config.font = wezterm.font_with_fallback(font_families)
config.font_size = is_macos and 14 or 12
config.warn_about_missing_glyphs = false

-- Misc
config.term = 'wezterm'
config.audible_bell = 'Disabled'
config.inactive_pane_hsb = {
	hue = 1.0,
	saturation = 0.8,
	brightness = 0.7,
}
config.hyperlink_rules = wezterm.default_hyperlink_rules()
config.scrollback_lines = 3500

-- macOS
if is_macos then
	config.native_macos_fullscreen_mode = false
	config.max_fps = 120
	config.send_composed_key_when_left_alt_is_pressed = false
	config.send_composed_key_when_right_alt_is_pressed = true
end

-- Color
config.colors = wezterm.color.load_scheme(wezterm.config_dir .. '/colors/rose-pine.toml')
config.bold_brightens_ansi_colors = "No"

-- Tabline / Statusbar
tabline.setup({
	options = {
		icons_enabled = true,
		theme = config.colors,
		tabs_enabled = true,
		section_separators = {
			left = wezterm.nerdfonts.ple_right_half_circle_thick,
			right = wezterm.nerdfonts.ple_left_half_circle_thick,
		},
		component_separators = '│',
		tab_separators = {
			left = wezterm.nerdfonts.ple_right_half_circle_thick,
			right = wezterm.nerdfonts.ple_left_half_circle_thick,
		},
		theme_overrides = {
			resize_mode = {
				a = { fg = config.colors.background, bg = config.colors.ansi[2] },
				b = { fg = config.colors.ansi[2], bg = config.colors.ansi[1] },
				c = { fg = config.colors.ansi[8], bg = config.colors.background },
			},
			scroll_mode = {
				a = { fg = config.colors.background, bg = config.colors.ansi[6] },
				b = { fg = config.colors.ansi[6], bg = config.colors.ansi[1] },
				c = { fg = config.colors.ansi[8], bg = config.colors.background },
			},
		},
	},
	sections = {
		tabline_a = { 'mode' },
		tabline_b = { { 'workspace', icons_enabled = false } },
		tabline_c = { ' ' },
		tab_active = {
			'index',
			{
				'tab',
				cond = function(tab)
					return tab.tab_title ~= ''
				end
			},
			{
				'process',
				process_to_icon = {
					['ssh'] = { wezterm.nerdfonts.dev_terminal, color = { fg = config.colors.cursor_bg or nil } },
				},
				padding = { left = 0, right = 1 },
			},
			{ 'zoomed', padding = 0 },
		},
		tab_inactive = {
			'index',
			{
				'tab',
				cond = function(tab)
					return tab.tab_title ~= ''
				end
			},
			{
				'process',
				process_to_icon = {
					['ssh'] = { wezterm.nerdfonts.dev_terminal, color = { fg = config.colors.cursor_bg or nil } },
				},
				padding = { left = 0, right = 1 }
			},
		},
		tabline_x = {},
		tabline_y = { { 'datetime', icons_enabled = false }, 'hostname' },
		tabline_z = { { 'domain', icons_enabled = false } },
	}
})
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = true
config.tab_max_width = 32
config.show_new_tab_button_in_tab_bar = false
config.status_update_interval = 500
config.window_decorations = is_macos and 'TITLE|RESIZE' or 'NONE'

if is_macos then
	config.integrated_title_button_style = 'MacOsNative'
	config.integrated_title_button_alignment = 'Left'
	config.initial_cols = 80
	config.initial_rows = 24
end
config.adjust_window_size_when_changing_font_size = false
config.colors.tab_bar = config.colors.tab_bar or {}
config.colors.tab_bar.background = require('tabline.config').theme.normal_mode.c.bg

-- Keybinds
config.disable_default_key_bindings = true
config.leader = keybinds.leader
config.keys = keybinds.keys
config.key_tables = keybinds.key_tables
config.disable_default_mouse_bindings = true
config.mouse_bindings = mousebinds.mouse_bindings

-- Domains
config.ssh_domains = {}

-- Launch Menu
config.launch_menu = {}

return config
