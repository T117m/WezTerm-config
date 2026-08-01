local wezterm = require 'wezterm'
local mux = wezterm.mux
local config = wezterm.config_builder()

-- config.default_prog = {"wsl.exe", "--cd", "~"}
config.default_prog = { "pwsh.exe" }

wezterm.on('gui-startup', function(cmd)
    local tab, pane, window = mux.spawn_window(cmd or {})
    window:gui_window():maximize()
    window:gui_window():focus()
end)

config.keys = {
    { key = '1', mods = 'ALT',       action = wezterm.action.ActivateTab(0), },
    { key = '2', mods = 'ALT',       action = wezterm.action.ActivateTab(1), },
    { key = '3', mods = 'ALT',       action = wezterm.action.ActivateTab(2), },
    { key = '4', mods = 'ALT',       action = wezterm.action.ActivateTab(3), },
    { key = '5', mods = 'ALT',       action = wezterm.action.ActivateTab(4), },
    { key = '6', mods = 'ALT',       action = wezterm.action.ActivateTab(5), },
    { key = '7', mods = 'ALT',       action = wezterm.action.ActivateTab(6), },
    { key = '8', mods = 'ALT',       action = wezterm.action.ActivateTab(7), },
    { key = '9', mods = 'ALT',       action = wezterm.action.ActivateTab(-1), },

    { key = 'k', mods = 'ALT',       action = wezterm.action.ActivateTabRelative(1), },
    { key = 'j', mods = 'ALT',       action = wezterm.action.ActivateTabRelative(-1), },

    { key = '.', mods = 'ALT',       action = wezterm.action.MoveTabRelative(1), },
    { key = ',', mods = 'ALT',       action = wezterm.action.MoveTabRelative(-1), },

    { key = 't', mods = 'ALT',       action = wezterm.action.SpawnTab 'CurrentPaneDomain', },
    { key = 'w', mods = 'ALT',       action = wezterm.action.CloseCurrentTab { confirm = false }, },

    { key = 'k', mods = 'ALT|SHIFT', action = wezterm.action.ScrollByPage(-1), },
    { key = 'j', mods = 'ALT|SHIFT', action = wezterm.action.ScrollByPage(1), },
}

config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.tab_max_width = 32

config.colors = {
    tab_bar = {
        background = '#000000',
        active_tab = {
            bg_color = '#000000',
            fg_color = '#50c878',
            intensity = 'Bold',
            underline = 'Single',
        },
        inactive_tab = {
            bg_color = '#000000',
            fg_color = '#ffffff',
            intensity = 'Half',
        },
        inactive_tab_hover = {
            bg_color = '#000000',
            fg_color = '#50c878',
            intensity = 'Bold',
            underline = 'Double',
        },
        new_tab = {
            bg_color = '#000000',
            fg_color = '#ffffff',
            intensity = 'Half',
        },
        new_tab_hover = {
            bg_color = '#000000',
            fg_color = '50c878',
            intensity = 'Bold',
            underline = 'Double',
        }
    }
}

-- config.font = wezterm.font('Old English Text MT', { weight = 'Bold' })
-- config.font = wezterm.font('Cascadia Code')
-- config.font = wezterm.font('Departure Mono')
config.font = wezterm.font('Go Mono')

config.window_padding = {
    left = 0,
    right = 0,
    top = '0.25cell',
    bottom = 0,
}

config.default_cursor_style = 'SteadyUnderline'

return config
