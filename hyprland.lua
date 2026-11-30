-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

require("modules.monitors")
require("modules.binds")
require("modules.autostart")
require("modules.env")
require("modules.appearance")
require("modules.layout")
require("modules.misc")
require("modules.input")
require("modules.windowrules")

-- function getHostname()
--     local f = io.popen ("/bin/hostname")
--     local hostname = f:read("*a") or ""
--     f:close()
--     hostname =string.gsub(hostname, "\n$", "")
--     return hostname
-- end

-- local osName = getHostname()

-- hl.bind("SUPER + R", function()
--     hl.notification.create({text = osName, timeout = 2000})
-- end)