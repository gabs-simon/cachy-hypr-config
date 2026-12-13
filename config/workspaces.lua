-- Workspace rules wiki https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- Add your workspace rules here. Increment the workspace number as you go. Do not have duplicate workspaces.

local function set_notebook_mode_workspaces(WORKSPACES_PER_MONITOR)
  for i = 1, WORKSPACES_PER_MONITOR - 1 do
    hl.workspace_rule({ workspace = tostring(i), monitor = BUILTIN_MONITOR, persistent = true, default = i == 1 })
  end
  hl.workspace_rule({ workspace = "name:gaming", monitor = BUILTIN_MONITOR })
end

local function set_desktop_mode_workspaces(WORKSPACES_PER_MONITOR, MONITOR_LIST)
  for i, monitor in ipairs(MONITOR_LIST) do
    for j = 1, WORKSPACES_PER_MONITOR do
      local workspace_number = (i - 1) * WORKSPACES_PER_MONITOR + j
      hl.workspace_rule({ workspace = tostring(workspace_number), monitor = monitor, persistent = true, default = workspace_number == 1 })
    end
  end
  hl.workspace_rule({ workspace = "name:gaming", monitor = MONITOR2 })
end

function refresh_workspace()
  connected_monitors = get_connected_monitor_names()
  MONITOR1 = find_by_prefix(connected_monitors, "DP-", "DP-13")
  MONITOR2 = find_by_prefix(connected_monitors, "HDMI-A-", "HDMI-A-1")
  MONITOR3 = find_by_prefix(connected_monitors, "DVI-I-", "DVI-I-1")
  BUILTIN_MONITOR = find_by_prefix(connected_monitors, "eDP-", "eDP-2")

  MONITOR_LIST = { MONITOR1, MONITOR2, MONITOR3, BUILTIN_MONITOR }

  WORKSPACES_PER_MONITOR = 5

  if current_monitor_mode() == NOTEBOOK_MODE then
    set_notebook_mode_workspaces(WORKSPACES_PER_MONITOR)
  else  
    set_desktop_mode_workspaces(WORKSPACES_PER_MONITOR, MONITOR_LIST)
  end
end

refresh_workspace()

hl.on("monitor.added", function ()
    refresh_workspace()
    setup_binds()
end)

hl.on("monitor.removed", function ()
    refresh_workspace()
    setup_binds()
end)