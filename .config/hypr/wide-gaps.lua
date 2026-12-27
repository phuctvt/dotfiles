-- Wide outer gaps (gaps_out) on DP-2, by number of tiled windows. Toggled all
-- at once with Super + G or the waybar button; a config reload turns them back on.
local wide_gaps = {
    hl.workspace_rule({
        workspace = "m[DP-2] w[t1]",
        gaps_out = { top = 100, bottom = 100, left = 450, right = 450 },
    }),
    hl.workspace_rule({
        workspace = "m[DP-2] w[t2]",
        gaps_out = { top = 100, bottom = 100, left = 200, right = 200 },
    }),
    hl.workspace_rule({
        workspace = "m[DP-2] w[t3-99]",
        gaps_out = { top = 10, bottom = 10, left = 200, right = 200 },
    }),
}

local function refresh_wide_gaps_button()
    hl.exec_cmd("pkill -RTMIN+2 -x waybar")
end
-- A reload turns the gaps back on, so the button must update too
hl.on("config.reloaded", refresh_wide_gaps_button)

-- Global, so waybar can call it: hyprctl eval 'toggle_wide_gaps()'
function toggle_wide_gaps()
    local enable = not wide_gaps[1]:is_enabled()
    for _, rule in ipairs(wide_gaps) do
        rule:set_enabled(enable)
    end
    refresh_wide_gaps_button()
end

hl.bind("SUPER + G", toggle_wide_gaps)
