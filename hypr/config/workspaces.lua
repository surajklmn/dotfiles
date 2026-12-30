-- Keep the gaming destination separate from normal startup workspaces.
hl.workspace_rule({ workspace = "name:gaming", monitor = PRIMARY_MONITOR })
for i = 1, NUM_WPM do
    hl.workspace_rule({
        workspace = tostring(i),
        monitor = MONITOR1,
        -- With automatic outputs let Hyprland assign a unique workspace per screen.
        default = i == 1 and MONITOR1 ~= "",
        persistent = true,
    })
end

-- Restore toggled workspace layouts if saved
local p = io.popen("ls " .. (os.getenv("HOME") or "") .. "/.local/state/hypr/workspace-layouts/*.lua 2>/dev/null")
if p then
    for f in p:lines() do
        dofile(f)
    end
    p:close()
end
