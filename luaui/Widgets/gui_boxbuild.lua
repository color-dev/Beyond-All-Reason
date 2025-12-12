local widget = widget ---@type Widget
function widget:GetInfo()
    return {
        name    = "BoxBuild",
        desc    = "Adds 'boxbuild' action that clicks mouse and toggles build_state box",
        author  = "Color",
        version = "v1.0",
        date    = "Oct 29, 2025",
        license = "GPLv2 or later",
        layer   = 0,
        enabled = true,
    }
end
local spSendCommands        = Spring.SendCommands
local spGetMouseState       = Spring.GetMouseState
local spEmulateMousePress   = Spring.EmulateMousePress
local spEmulateMouseRelease = Spring.EmulateMouseRelease
-- Tracks whether we’ve synthesized a mouse press
local emuMouseDown = false
local function handleBoxBuild(_, _, _, data)
    --Spring.Echo("BoxBuild handler called. Data:", data and data[1], "emuMouseDown:", emuMouseDown)
    local actionPressed = data and data[1]
    local mx, my, lmb = spGetMouseState()
    if actionPressed then
        --Spring.Echo("BoxBuild: PRESS")
        spSendCommands({"build_state box"})
        if not lmb then
            Spring.Echo("Synth press at", mx, my)
            spEmulateMousePress(mx, my, 1)
            emuMouseDown = true
        end
    else
        --Spring.Echo("BoxBuild: RELEASE")
        if emuMouseDown then
            spEmulateMouseRelease(mx, my, 1)
            emuMouseDown = false
        end
        spSendCommands({"build_state box r"})
    end
end

function widget:Initialize()
    widgetHandler:AddAction("boxbuild", handleBoxBuild, { true }, "p")
    widgetHandler:AddAction("boxbuild", handleBoxBuild, { false }, "r")
end
function widget:Shutdown()
    widgetHandler:RemoveAction("boxbuild")
end
