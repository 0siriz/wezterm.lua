local wezterm = require('wezterm')
local act = wezterm.action

local is_macos = wezterm.target_triple:find('darwin') ~= nil

local M = {}
M.mouse_bindings = {
	{
		event = { Down = { streak = 3, button = 'Left' } },
		mods = 'NONE',
		action = act.SelectTextAtMouseCursor('Line'),
	},
	{
		event = { Down = { streak = 2, button = 'Left' } },
		mods = 'NONE',
		action = act.SelectTextAtMouseCursor('Word'),
	},
	{
		event = { Down = { streak = 1, button = 'Left' } },
		mods = 'NONE',
		action = act.SelectTextAtMouseCursor('Cell'),
	},
	{
		event = { Down = { streak = 1, button = 'Left' } },
		mods = 'SHIFT',
		action = act.ExtendSelectionToMouseCursor('Cell'),
	},
	{
		event = { Down = { streak = 1, button = 'Left' } },
		mods = 'ALT',
		action = act.SelectTextAtMouseCursor('Block'),
	},
	{
		event = { Down = { streak = 1, button = 'Left' } },
		mods = 'SHIFT|ALT',
		action = act.ExtendSelectionToMouseCursor('Block'),
	},
	{
		event = { Down = { streak = 1, button = 'Middle' } },
		mods = 'NONE',
		action = act.PasteFrom(is_macos and 'Clipboard' or 'PrimarySelection'),
	},
	{
		event = { Up = { streak = 1, button = 'Left' } },
		mods = 'NONE',
		action = act.CompleteSelectionOrOpenLinkAtMouseCursor('ClipboardAndPrimarySelection'),
	},
	{
		event = { Up = { streak = 2, button = 'Left' } },
		mods = 'NONE',
		action = act.CompleteSelection('ClipboardAndPrimarySelection'),
	},
	{
		event = { Up = { streak = 3, button = 'Left' } },
		mods = 'NONE',
		action = act.CompleteSelection('ClipboardAndPrimarySelection'),
	},
	{
		event = { Up = { streak = 1, button = 'Left' } },
		mods = 'SHIFT',
		action = act.CompleteSelectionOrOpenLinkAtMouseCursor('ClipboardAndPrimarySelection'),
	},
	{
		event = { Up = { streak = 1, button = 'Left' } },
		mods = 'ALT',
		action = act.CompleteSelection('ClipboardAndPrimarySelection'),
	},
	{
		event = { Up = { streak = 1, button = 'Left' } },
		mods = 'SHIFT|ALT',
		action = act.CompleteSelection('ClipboardAndPrimarySelection'),
	},
	{
		event = { Drag = { streak = 1, button = 'Left' } },
		mods = 'NONE',
		action = act.ExtendSelectionToMouseCursor('Cell'),
	},
	{
		event = { Drag = { streak = 2, button = 'Left' } },
		mods = 'NONE',
		action = act.ExtendSelectionToMouseCursor('Word')
	},
	{
		event = { Drag = { streak = 3, button = 'Left' } },
		mods = 'NONE',
		action = act.ExtendSelectionToMouseCursor('Line')
	},
	{
		event = { Drag = { streak = 1, button = 'Left' } },
		mods = 'ALT',
		action = act.ExtendSelectionToMouseCursor('Block'),
	},
	{
		event = { Drag = { streak = 1, button = 'Left' } },
		mods = 'SUPER',
		action = act.StartWindowDrag,
	},
	{
		event = { Down = { streak = 1, button = { WheelUp = 1 } } },
		mods = 'NONE',
		action = act.ScrollByLine(-3),
		alt_screen = false,
	},
	{
		event = { Down = { streak = 1, button = { WheelDown = 1 } } },
		mods = 'NONE',
		action = act.ScrollByLine(3),
		alt_screen = false,
	},
	{
		event = { Down = { streak = 1, button = { WheelUp = 1 } } },
		mods = 'NONE',
		action = act.SendKey({ key = 'UpArrow' }),
		alt_screen = true,
	},
	{
		event = { Down = { streak = 1, button = { WheelDown = 1 } } },
		mods = 'NONE',
		action = act.SendKey({ key = 'DownArrow' }),
		alt_screen = true,
	},
}

return M
