--[[
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

    🐺 LXR Core - Economic System | shared/framework.lua
    Multi-framework auto-detection and compatibility layer.
    Supports LXR-Core, RSG-Core, VORP Core, RedEM:RP, QBR-Core,
    QR-Core, and Standalone fallback.

    ═══════════════════════════════════════════════════════════════════════════════
    © 2026 iBoss21 / The Lux Empire | wolves.land | All Rights Reserved
    ═══════════════════════════════════════════════════════════════════════════════
]]

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ FRAMEWORK DETECTION ███████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

LXREconomy = LXREconomy or {}
LXREconomy.Framework = nil
LXREconomy.FrameworkName = 'standalone'

local function DetectFramework()
    -- Priority 1: LXR-Core
    if GetResourceState('lxr-core') == 'started' then
        LXREconomy.FrameworkName = 'lxr-core'
        if IsDuplicityVersion() then
            LXREconomy.Framework = exports['lxr-core']:GetCoreObject()
        end
        if Config.Debug then
            print('[🐺 LXR-ECONOMY] Framework detected: LXR-Core (Primary)')
        end
        return
    end

    -- Priority 2: RSG-Core
    if GetResourceState('rsg-core') == 'started' then
        LXREconomy.FrameworkName = 'rsg-core'
        if IsDuplicityVersion() then
            LXREconomy.Framework = exports['rsg-core']:GetCoreObject()
        end
        if Config.Debug then
            print('[🐺 LXR-ECONOMY] Framework detected: RSG-Core (Primary)')
        end
        return
    end

    -- Priority 3: VORP Core
    if GetResourceState('vorp_core') == 'started' then
        LXREconomy.FrameworkName = 'vorp_core'
        if IsDuplicityVersion() then
            LXREconomy.Framework = exports['vorp_core']:GetCoreObject()
        end
        if Config.Debug then
            print('[🐺 LXR-ECONOMY] Framework detected: VORP Core (Supported)')
        end
        return
    end

    -- Priority 4: RedEM:RP
    if GetResourceState('redem_roleplay') == 'started' then
        LXREconomy.FrameworkName = 'redem_roleplay'
        if Config.Debug then
            print('[🐺 LXR-ECONOMY] Framework detected: RedEM:RP (Optional)')
        end
        return
    end

    -- Priority 5: QBR-Core
    if GetResourceState('qbr-core') == 'started' then
        LXREconomy.FrameworkName = 'qbr-core'
        if IsDuplicityVersion() then
            LXREconomy.Framework = exports['qbr-core']:GetCoreObject()
        end
        if Config.Debug then
            print('[🐺 LXR-ECONOMY] Framework detected: QBR-Core (Optional)')
        end
        return
    end

    -- Priority 6: QR-Core
    if GetResourceState('qr-core') == 'started' then
        LXREconomy.FrameworkName = 'qr-core'
        if IsDuplicityVersion() then
            LXREconomy.Framework = exports['qr-core']:GetCoreObject()
        end
        if Config.Debug then
            print('[🐺 LXR-ECONOMY] Framework detected: QR-Core (Optional)')
        end
        return
    end

    -- Fallback: Standalone
    LXREconomy.FrameworkName = 'standalone'
    if Config.Debug then
        print('[🐺 LXR-ECONOMY] Framework: Standalone (Fallback)')
    end
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ FRAMEWORK BRIDGE FUNCTIONS ████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Returns the effective framework settings table
function LXREconomy.GetFrameworkSettings()
    local name = Config.Framework == 'auto' and LXREconomy.FrameworkName or Config.Framework
    return Config.FrameworkSettings[name] or Config.FrameworkSettings['standalone']
end

-- Formats a framework event name with an action suffix
function LXREconomy.GetServerEvent(action)
    local settings = LXREconomy.GetFrameworkSettings()
    if settings.events and settings.events.server then
        return string.format(settings.events.server, action)
    end
    return 'lxr-economy:server:' .. action
end

function LXREconomy.GetClientEvent(action)
    local settings = LXREconomy.GetFrameworkSettings()
    if settings.events and settings.events.client then
        return string.format(settings.events.client, action)
    end
    return 'lxr-economy:client:' .. action
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ NOTIFICATION BRIDGE ███████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Client-side notification (call only from client context)
function LXREconomy.Notify(msg, notifType, duration)
    notifType = notifType or 'inform'
    duration  = duration  or 5000
    local settings = LXREconomy.GetFrameworkSettings()

    if settings.notifications == 'ox_lib' and GetResourceState('ox_lib') == 'started' then
        exports['ox_lib']:notify({ title = '🐺 Economy', description = msg, type = notifType, duration = duration })
    elseif settings.notifications == 'vorp' then
        TriggerEvent('vorp:showAdvancedNotification', '🐺 Economy', msg, '', '', 5)
    else
        -- Fallback: chat message
        TriggerEvent('chat:addMessage', { args = { '🐺 Economy', msg } })
    end
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ INITIALISATION ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

if Config.Framework == 'auto' then
    DetectFramework()
else
    LXREconomy.FrameworkName = Config.Framework
    if Config.Debug then
        print('[🐺 LXR-ECONOMY] Framework manually set to: ' .. Config.Framework)
    end
end
