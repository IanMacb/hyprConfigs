--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- hl.window_rule({
--     name  = "move-hyprland-run",
--     match = { class = "hyprland-run" },

--     move  = "20 monitor_h-120",
--     float = true,
-- })

-- on fullscreen, move app to next empty workspace WIP
-- hl.on("window.fullscreen", function()
--     hl.dsp.window.move({ workspace = "emptyn"})
-- end)
-- hl.window_rule({match = {fullscreen_state_client = 2},  workspace = "emptyn"})

--make windows default float
hl.window_rule({match = {class = "org.pulseaudio.pavucontrol"},     float = true, pin = true, size = {650, 450}, move = {"(monitor_w-670)", "(50)"}, })
hl.window_rule({match = {class = "com.saivert.pwvucontrol"},        float = true, pin = true, size = {650, 450}, move = {"(monitor_w-670)", "(50)"}, })
hl.window_rule({match = {class = "com.network.manager"},            float = true, pin = true, size = {650, 450}, move = {"(monitor_w-670)", "(50)"}, })
hl.window_rule({match = {class = "blueman-manager"},                float = true, pin = true, size = {650, 450}, move = {"(monitor_w-670)", "(50)"}, })

-- keep steam and dsicord where they should be
hl.window_rule({match = {class = "steam"}, workspace = "5" })
hl.window_rule({match = {class = "discord"}, workspace = "11" })

-- TODO dynamic window size on scratchpad if 1 or >1 windows
-- 
-- local windowSize = hl.window_rule({match = {workspace = "special:scratchpad"}, pseudo = true, size = {"monitor_h","monitor_h"}})
-- windowSize:set_enabled(false)

-- local function checkScratchWindows(w)
--     -- for x in hl.get_workspace_windows(w) do
--     --     hl.notification.create( {text = x.name, timeout = 2000, icon = "ok" })
--     -- end
--     if w.name == "special:scratchpad" and #hl.get_workspace_windows(w) == 1 then
--         hl.notification.create({ text = "SETTING ENABLED", timeout = 2000, icon = "ok" })
--         windowSize:set_enabled(true)
--         hl.dispatch(hl.dsp.window.pseudo({ action = "set" }))
--     elseif w.name == "special:scratchpad" and #hl.get_workspace_windows(w) > 1 then
--         hl.notification.create({ text = "SETTING OFF", timeout = 2000, icon = "ok" })
--         windowSize:set_enabled(false)
--         hl.dispatch(hl.dsp.window.pseudo({ action = "unset" }))
--     end
-- end
-- hl.on("window.open", function ()
--     checkScratchWindows(hl.get_active_special_workspace())
-- end)
-- hl.on("window.close", function ()
--     checkScratchWindows(hl.get_active_special_workspace())
-- end)

-- When creating a new scrathpad workspace, open a kitty window
hl.on("workspace.special_active", function(w)
    if w then
        if w.name == "special:scratchpad" and w.is_empty then
            -- windowSize:set_enabled(true)
            hl.exec_cmd("kitty")
        end
    end
end)

-- Assign workspaces to each monitor
hl.workspace_rule({workspace = "r[1-10]", monitor = "DP-1"})
hl.workspace_rule({workspace = "r[11-14]", monitor = "DP-2"})
hl.workspace_rule({workspace = "1", monitor = "DP-1", default = true})
hl.workspace_rule({workspace = "11", monitor = "DP-2", default = true})
