-- Initial workspace of each monitor: 1, 2, 3 in this order. Missing monitors
-- are skipped, so the remaining ones always start from 1.
local monitors = { "HDMI-A-1", "DP-2", "eDP-1" }

-- Read from the kernel, because Hyprland has no monitors yet when it loads the
-- config at startup. The card number can change between boots, so try them all.
local function is_connected(monitor)
    for card = 0, 9 do
        local file = io.open("/sys/class/drm/card" .. card .. "-" .. monitor .. "/status")
        if file then
            local status = file:read("l")
            file:close()
            if status == "connected" then
                return true
            end
        end
    end
    return false
end

local workspace = 1
for _, monitor in ipairs(monitors) do
    if is_connected(monitor) then
        hl.workspace_rule({
            workspace = tostring(workspace),
            monitor = monitor,
            default = true,
        })
        workspace = workspace + 1
    end
end
