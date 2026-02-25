--[[
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

    🐺 LXR Core - Economic System
    Resource manifest for the Land of Wolves complete economic framework.
    Provides currency, banking, mining, trading, property, government,
    and 25 interconnected subsystems for a full frontier economy.

    ═══════════════════════════════════════════════════════════════════════════════
    SERVER INFORMATION
    ═══════════════════════════════════════════════════════════════════════════════

    Server:      The Land of Wolves 🐺
    Tagline:     Georgian RP 🇬🇪 | მგლების მიწა - რჩეულთა ადგილი!
    Description: ისტორია ცოცხლდება აქ! (History Lives Here!)
    Type:        Serious Hardcore Roleplay
    Access:      Discord & Whitelisted

    Developer:   iBoss21 / The Lux Empire
    Website:     https://www.wolves.land
    Discord:     https://discord.gg/CrKcWdfd3A
    GitHub:      https://github.com/iBoss21
    Store:       https://theluxempire.tebex.io

    ═══════════════════════════════════════════════════════════════════════════════

    Version: 1.0.0
    Performance Target: Optimized for minimal server overhead and client FPS impact

    Framework Support:
    - LXR Core (Primary)
    - RSG Core (Compatible)
    - VORP Core (Compatible)
    - RedEM:RP (Compatible)
    - QBR Core (Compatible)
    - QR Core (Compatible)
    - Standalone (Compatible)

    ═══════════════════════════════════════════════════════════════════════════════
    CREDITS
    ═══════════════════════════════════════════════════════════════════════════════

    Script Author: iBoss21 / The Lux Empire for The Land of Wolves

    © 2026 iBoss21 / The Lux Empire | wolves.land | All Rights Reserved
]]

fx_version 'cerulean'
rdr3_warning 'I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships.'
game 'rdr3'

name        'lxr-economy'
description '🐺 LXR Core - Complete Economic System | wolves.land'
author      'iBoss21 / The Lux Empire'
version     '1.0.0'
url         'https://www.wolves.land'

-- ─────────────────────────────────────────────────────────────
-- Shared scripts (loaded on both client and server)
-- ─────────────────────────────────────────────────────────────
shared_scripts {
    'shared/framework.lua',
    'shared/locale.lua',
    'config.lua',
}

-- ─────────────────────────────────────────────────────────────
-- Server scripts
-- ─────────────────────────────────────────────────────────────
server_scripts {
    'server/main.lua',
}

-- ─────────────────────────────────────────────────────────────
-- Client scripts
-- ─────────────────────────────────────────────────────────────
client_scripts {
    'client/main.lua',
}

-- ─────────────────────────────────────────────────────────────
-- Dependencies (optional — comment out unused frameworks)
-- ─────────────────────────────────────────────────────────────
-- dependency 'lxr-core'
-- dependency 'rsg-core'
-- dependency 'vorp_core'
-- dependency 'ox_lib'
-- dependency 'ox_target'
