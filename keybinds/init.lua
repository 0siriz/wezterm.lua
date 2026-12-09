local wezterm = require('wezterm')
local act = wezterm.action

local is_macos = wezterm.target_triple:find('darwin') ~= nil

local M = {}

M.leader = {
	key = 'Space',
	mods = 'CTRL',
	timeout_milliseconds = 1000,
}

-- On macOS, Ctrl+Space is the input-source shortcut, so don't use it as a
-- second chord after the leader.
local launcher_key = is_macos and 'f' or 'Space'
local launcher_mods = is_macos and 'LEADER' or 'LEADER|CTRL'

local function extend(tbl, other)
	for _, value in ipairs(other) do
		table.insert(tbl, value)
	end
end

M.keys = {
	{
		key = 'Enter',
		mods = 'LEADER',
		action = act.SpawnWindow,
	},
	{
		key = 'd',
		mods = 'LEADER',
		action = act.DetachDomain('CurrentPaneDomain'),
	},
	{
		key = 'x',
		mods = 'LEADER',
		action = act.ActivateCopyMode,
	},
	{
		key = 'u',
		mods = 'LEADER',
		action = act.CharSelect({
			copy_on_select = false,
		})
	},
	{
		key = 'r',
		mods = 'LEADER',
		action = act.ActivateKeyTable {
			name = 'resize_mode',
			one_shot = false,
		}
	},
	{
		key = 's',
		mods = 'LEADER',
		action = act.ActivateKeyTable {
			name = 'scroll_mode',
			one_shot = false,
		}
	},
	{
		key = launcher_key,
		mods = launcher_mods,
		action = act.ShowLauncherArgs {
			flags = 'FUZZY|TABS|WORKSPACES|DOMAINS|LAUNCH_MENU_ITEMS',
			title = 'Launcher'
		},
	},
}

extend(M.keys, require('keybinds.fontsize'))
extend(M.keys, require('keybinds.clipboard'))
extend(M.keys, require('keybinds.panes'))
extend(M.keys, require('keybinds.tabs'))
extend(M.keys, require('keybinds.workspaces'))

if is_macos then
	extend(M.keys, require('keybinds.macos'))
end

M.key_tables = {
	resize_mode = require('keybinds.tables.resize_mode'),
	scroll_mode = require('keybinds.tables.scroll_mode'),
}

return M
