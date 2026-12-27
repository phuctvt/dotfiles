-- Wide outer gaps (gaps_out) on DP-2, by number of tiled windows. Each workspace has
-- its own on/off state; Super + G or the waybar button toggles the one shown on DP-2.
-- The special workspace (magic) has one too. A config reload turns them all back on.
local monitor = "DP-2"

local gaps_by_windows = {
    ["w[t1]"]    = { top = 100, bottom = 100, left = 450, right = 450 },
    ["w[t2]"]    = { top = 100, bottom = 100, left = 200, right = 200 },
    ["w[t3-99]"] = { top = 10, bottom = 10, left = 200, right = 200 },
}

local function add_rules(selector)
    local rules = {}
    for windows, gaps in pairs(gaps_by_windows) do
        table.insert(rules, hl.workspace_rule({
            -- wide-gaps.sh looks for this exact text
            workspace = ("m[%s] %s %s"):format(monitor, selector, windows),
            gaps_out = gaps,
        }))
    end
    return rules
end

-- Workspace id -> its rules. 1 to 10 are the ones with a keybinding
local wide_gaps = {}
for id = 1, 10 do
    wide_gaps[id] = add_rules(("r[%d-%d]"):format(id, id))
end
local special_wide_gaps = add_rules("s[true]")

local function refresh_wide_gaps_button()
    hl.exec_cmd("pkill -RTMIN+2 -x waybar")
end
-- A reload turns the gaps back on, and each workspace has its own state, so the
-- button must update too
hl.on("config.reloaded", refresh_wide_gaps_button)
hl.on("workspace.active", refresh_wide_gaps_button)
hl.on("workspace.special_active", refresh_wide_gaps_button)
hl.on("workspace.move_to_monitor", refresh_wide_gaps_button)

-- Global, so waybar can call it: hyprctl eval 'toggle_wide_gaps()'
function toggle_wide_gaps()
    local rules
    if hl.get_active_special_workspace(monitor) then
        rules = special_wide_gaps -- shown on top of the normal workspace
    else
        local workspace = hl.get_active_workspace(monitor)
        rules = workspace and wide_gaps[workspace.id]
    end
    if not rules then
        return
    end
    local enable = not rules[1]:is_enabled()
    for _, rule in ipairs(rules) do
        rule:set_enabled(enable)
    end
    refresh_wide_gaps_button()
end

hl.bind("SUPER + G", toggle_wide_gaps)
