include("keysym.h.lua")
local widget = widget ---@type Widget
function widget:GetInfo()
    return {
        name    = "Line-Build Hotkey Ignore",
        desc    = "Ignores keypresses when building lines",
        author  = "[teh]Teddy (patched for keybinds)",
        date    = "Oct 2025",
        layer   = 0,
        enabled = true
    }
end
-- static constants: always allowed
local allowedKeys = {
    [KEYSYMS.UP]    = true,
    [KEYSYMS.DOWN]  = true,
    [KEYSYMS.LEFT]  = true,
    [KEYSYMS.RIGHT] = true,
}
-- helper to rebuild whitelist from current keybinds
local function RefreshAllowedKeys()
    local boxbuildKeys = Spring.GetActionHotKeys("boxbuild") or {}
    for _, sym in ipairs(boxbuildKeys) do
        -- strip modifiers and lowercase the base key
        local base = sym:match("[^+]+$"):lower()  -- "Any+F14" → "f14"
        local keycode = Spring.GetKeyCode(base)
        if keycode and keycode > 0 then
            allowedKeys[keycode] = true
        end
    end
end
function widget:Initialize()
    local boxbuildKeys = Spring.GetActionHotKeys("boxbuild") or {}
    for _, sym in ipairs(boxbuildKeys) do
        local keycode = Spring.GetKeyCode(sym)
    end
    RefreshAllowedKeys()
end
function widget:KeyPress(key, mods, isRepeat)
    if not mods.alt and mods.shift then
        if not allowedKeys[key] then
            local _, _, leftPressed = Spring.GetMouseState()
            if leftPressed then
                local _, cmd_id = Spring.GetActiveCommand()
                if cmd_id and cmd_id < 0 then
                    return true -- swallow key
                end
            end
        end
    end
end
