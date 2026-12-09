local wezterm = require('wezterm')
local act = wezterm.action

local M = {
	{
		key = 'c',
		mods = 'SUPER',
		action = act.CopyTo('Clipboard'),
	},
	{
		key = 'v',
		mods = 'SUPER',
		action = act.PasteFrom('Clipboard'),
	},
	{
		key = 't',
		mods = 'SUPER',
		action = act.SpawnTab('CurrentPaneDomain'),
	},
	{
		key = 'w',
		mods = 'SUPER',
		action = act.CloseCurrentTab({ confirm = true }),
	},
	{
		key = 'n',
		mods = 'SUPER',
		action = act.SpawnWindow,
	},
	{
		key = 'q',
		mods = 'SUPER',
		action = act.QuitApplication,
	},
	{
		key = 'r',
		mods = 'SUPER',
		action = act.ReloadConfiguration,
	},
	{
		key = 'f',
		mods = 'SUPER',
		action = act.Search({ CaseSensitiveString = '' }),
	},
	{
		key = 'k',
		mods = 'SUPER',
		action = act.ClearScrollback('ScrollbackOnly'),
	},
	{
		key = '=',
		mods = 'SUPER',
		action = act.IncreaseFontSize,
	},
	{
		key = '-',
		mods = 'SUPER',
		action = act.DecreaseFontSize,
	},
	{
		key = '0',
		mods = 'SUPER',
		action = act.ResetFontSize,
	},
	{
		key = 'm',
		mods = 'SUPER',
		action = act.Hide,
	},
	{
		key = 'h',
		mods = 'SUPER',
		action = act.HideApplication,
	},
	{
		key = 'f',
		mods = 'SUPER|CTRL',
		action = act.ToggleFullScreen,
	},
	{
		key = 'p',
		mods = 'SUPER|SHIFT',
		action = act.ActivateCommandPalette,
	},
	{
		key = '[',
		mods = 'SUPER|SHIFT',
		action = act.ActivateTabRelative(-1),
	},
	{
		key = ']',
		mods = 'SUPER|SHIFT',
		action = act.ActivateTabRelative(1),
	},
}

for i = 1, 8 do
	table.insert(M, {
		key = tostring(i),
		mods = 'SUPER',
		action = act.ActivateTab(i - 1),
	})
end

table.insert(M, {
	key = '9',
	mods = 'SUPER',
	action = act.ActivateTab(-1),
})

return M
