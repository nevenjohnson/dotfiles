local themes = {
    nord = {
        border_1 = "rgb(8fbcbb)",
        border_2 = "rgb(88c0d0)",
        inactive_border = "rgb(4c566a)",
        wallpaper = "~/Documents/Wallpapers/nord-1.png",
    },

    gruvbox = {
        border_1 = "rgb(98971a)",
        border_2 = "rgb(fabd2f)",
        inactive_border = "rgb(665c54)",
        wallpaper = "~/Documents/Wallpapers/gruvbox-1.jpg",
    },

    rose_pine = {
        border_1 = "rgb(eb6f92)",
        border_2 = "rgb(f6c177)",
        inactive_border = "rgb(403d52)",
        wallpaper = "~/Documents/Wallpapers/rose-pine-2.png",
    },

    tokyonight = {
        border_1 = "rgb(3d59a1)",
        border_2 = "rgb(9d7cd8)",
        inactive_border = "rgb(414868)",
        wallpaper = "~/Documents/Wallpapers/wallhaven-jxjm1m_2560x1600.png",
    },

    catppuccin_mocha = {
        border_1 = "rgb(89b4fa)",
        border_2 = "rgb(b4befe)",
        inactive_border = "rgb(45475a)",
        wallpaper = "~/Documents/Wallpapers/Catppuccin/wallpaper_1.png",
    },
}

local default_theme = "catppuccin_mocha"

function ApplyTheme(name)
    local theme = themes[name]

    hl.config({
        general = {
            col = {
                active_border = { colors =  {theme["border_1"], theme["border_2"]}, angle = 45 },
                inactive_border = theme["inactive_border"],
            },
        }
    })

    hl.exec_cmd("hyprctl hyprpaper wallpaper '," .. theme["wallpaper"] .. "'")
end

function ApplyDefaultTheme()
    ApplyTheme(default_theme)
end

function GetDefaultThemeOpts()
    local theme = themes[default_theme]

    return {
        active_border = { colors = { theme["border_1"], theme["border_2"] }, angle = 45 },
        inactive_border = theme["inactive_border"],
    }
end
