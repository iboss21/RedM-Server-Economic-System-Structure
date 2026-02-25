--[[
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

    🐺 LXR Core - Economic System | client/main.lua
    Client-side handlers: HUD updates, mining interactions, crafting UI,
    market access, notifications, and price display.

    ═══════════════════════════════════════════════════════════════════════════════
    © 2026 iBoss21 / The Lux Empire | wolves.land | All Rights Reserved
    ═══════════════════════════════════════════════════════════════════════════════
]]

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ CLIENT STATE ██████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local playerCash        = 0.00
local commodityPrices   = {}
local stockPrices       = {}
local isMining          = false
local miningCancelled   = false
local nearbyMineNodes   = {}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ HELPERS ███████████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local function DebugPrint(msg)
    if Config.Debug then
        print('[🐺 LXR-ECONOMY CLIENT] ' .. tostring(msg))
    end
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ NOTIFICATION HANDLER ██████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:client:notify', function(msg, notifType)
    LXREconomy.Notify(msg, notifType or 'inform')
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ HUD / CASH DISPLAY ████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:client:updateHud', function(cash)
    playerCash = tonumber(cash) or 0
    -- In a full UI implementation, send to NUI here:
    -- SendNUIMessage({ type = 'updateCash', cash = playerCash })
    DebugPrint(string.format('HUD updated — Cash: $%.2f', playerCash))
end)

RegisterNetEvent('lxr-economy:client:receiveCash', function(cash)
    playerCash = tonumber(cash) or 0
    DebugPrint(string.format('Cash sync received: $%.2f', playerCash))
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ INVENTORY STUB ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Receives an item grant from the server.
-- Route to your framework's inventory add-item function.
RegisterNetEvent('lxr-economy:client:receiveItem', function(itemId, qty)
    DebugPrint(string.format('receiveItem: %d x %s', qty, itemId))
    local settings = LXREconomy.GetFrameworkSettings()

    if settings.inventory == 'lxr-inventory' and GetResourceState('lxr-inventory') == 'started' then
        exports['lxr-inventory']:AddItem(itemId, qty)
    elseif settings.inventory == 'rsg-inventory' and GetResourceState('rsg-inventory') == 'started' then
        exports['rsg-inventory']:AddItem(itemId, qty)
    elseif settings.inventory == 'ox_inventory' and GetResourceState('ox_inventory') == 'started' then
        exports['ox_inventory']:AddItem(itemId, qty)
    else
        -- Fallback: chat notification only
        TriggerEvent('chat:addMessage', { args = { '🐺 Economy', string.format('+%d x %s', qty, itemId) } })
    end
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ PRICE UPDATES ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:client:priceUpdate', function(newCommodity, newStocks)
    commodityPrices = newCommodity or {}
    stockPrices     = newStocks    or {}
    DebugPrint('Prices updated from server.')
    -- In a full UI implementation, push to NUI here:
    -- SendNUIMessage({ type = 'priceUpdate', commodities = commodityPrices, stocks = stockPrices })
end)

-- Request prices on resource start
CreateThread(function()
    Wait(2000)
    TriggerServerEvent('lxr-economy:server:getPrices')
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ MINING INTERACTION ████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Register ox_target zones for known mining nodes (if ox_target is available).
-- This is a stub — extend with actual world coordinates per your server map.
local miningNodes = {
    { id = 'node_gold_1',   resourceId = 'gold_ore',    coords = vector3(0, 0, 0)   }, -- Replace with real coords
    { id = 'node_silver_1', resourceId = 'silver_ore',  coords = vector3(10, 0, 0)  },
    { id = 'node_copper_1', resourceId = 'copper_ore',  coords = vector3(20, 0, 0)  },
    { id = 'node_iron_1',   resourceId = 'iron_ore',    coords = vector3(30, 0, 0)  },
    { id = 'node_coal_1',   resourceId = 'coal',        coords = vector3(40, 0, 0)  },
}

local function RegisterMiningZones()
    if GetResourceState('ox_target') ~= 'started' then
        DebugPrint('ox_target not found — mining zones not registered.')
        return
    end
    for _, node in ipairs(miningNodes) do
        local nodeCapture = node -- capture for closure
        exports['ox_target']:addSphereZone({
            coords  = nodeCapture.coords,
            radius  = Config.Mining.prospecting.detectionRadius,
            options = {
                {
                    label  = '⛏ ' .. LXR_T('mining_started'),
                    icon   = 'fa-solid fa-pickaxe',
                    onSelect = function()
                        TriggerServerEvent('lxr-economy:server:mineResource', nodeCapture.id, nodeCapture.resourceId)
                    end,
                },
            },
        })
    end
    DebugPrint('Mining zones registered via ox_target.')
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ BANKING MENU (STUB) ████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Opens a simplified banking menu using ox_lib (if available).
function LXREconomy.OpenBankMenu()
    if GetResourceState('ox_lib') ~= 'started' then
        DebugPrint('ox_lib not available — bank menu fallback.')
        return
    end

    local accounts = { 'checking', 'savings', 'investment' }
    local options  = {}

    for _, acct in ipairs(accounts) do
        options[#options + 1] = {
            title   = '🏦 ' .. acct:gsub('^%l', string.upper),
            description = 'Deposit, withdraw, or view balance',
            onSelect = function()
                local input = exports['ox_lib']:inputDialog('Banking — ' .. acct, {
                    { type = 'select', label = 'Action',  options = { { value = 'deposit', label = 'Deposit' }, { value = 'withdraw', label = 'Withdraw' } } },
                    { type = 'number', label = 'Amount ($)', min = 1, max = 99999 },
                })
                if not input then return end
                local action = input[1]
                local amount = tonumber(input[2]) or 0
                if action == 'deposit' then
                    TriggerServerEvent('lxr-economy:server:bankDeposit', acct, amount)
                elseif action == 'withdraw' then
                    TriggerServerEvent('lxr-economy:server:bankWithdraw', acct, amount)
                end
            end,
        }
    end

    exports['ox_lib']:showContext({ id = 'lxr_bank_menu', title = '🐺 Land of Wolves Bank', options = options })
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ MARKET MENU (STUB) ████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

function LXREconomy.OpenMarketMenu()
    if GetResourceState('ox_lib') ~= 'started' then
        DebugPrint('ox_lib not available — market menu fallback.')
        return
    end

    local options = {
        {
            title       = '📈 View Commodity Prices',
            description = 'See live gold, silver, copper, and more',
            onSelect = function()
                local lines = { '🐺 Current Commodity Prices\n' }
                for id, price in pairs(commodityPrices) do
                    lines[#lines + 1] = string.format('  %s: $%.4f', id, price)
                end
                exports['ox_lib']:alertDialog({ header = 'Commodity Prices', content = table.concat(lines, '\n'), centered = true })
            end,
        },
        {
            title       = '📊 View Stock Prices',
            description = 'See current share prices',
            onSelect = function()
                local lines = { '🐺 Current Stock Prices\n' }
                for id, price in pairs(stockPrices) do
                    lines[#lines + 1] = string.format('  %s: $%.2f', id, price)
                end
                exports['ox_lib']:alertDialog({ header = 'Stock Prices', content = table.concat(lines, '\n'), centered = true })
            end,
        },
        {
            title       = '🛒 List Item for Sale',
            description = 'Post an item to the auction house',
            onSelect = function()
                local input = exports['ox_lib']:inputDialog('List Item', {
                    { type = 'input',  label = 'Item ID'       },
                    { type = 'number', label = 'Quantity', min = 1 },
                    { type = 'number', label = 'Price per unit ($)', min = 0.01 },
                })
                if not input then return end
                TriggerServerEvent('lxr-economy:server:marketList', input[1], tonumber(input[2]), tonumber(input[3]))
            end,
        },
    }

    exports['ox_lib']:showContext({ id = 'lxr_market_menu', title = '🐺 Frontier Market', options = options })
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ STOCK TRADING MENU (STUB) ██████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

function LXREconomy.OpenStockMenu()
    if GetResourceState('ox_lib') ~= 'started' then
        DebugPrint('ox_lib not available — stock menu fallback.')
        return
    end

    local options = {}
    for _, company in ipairs(Config.StockMarket.companies) do
        local comp = company -- capture
        options[#options + 1] = {
            title       = comp.label,
            description = string.format('$%.2f/share | Sector: %s', stockPrices[comp.id] or comp.priceMin, comp.sector),
            onSelect = function()
                local input = exports['ox_lib']:inputDialog('Trade ' .. comp.label, {
                    { type = 'select', label = 'Action', options = { { value = 'buy', label = 'Buy' }, { value = 'sell', label = 'Sell' } } },
                    { type = 'number', label = 'Shares', min = 1 },
                })
                if not input then return end
                if input[1] == 'buy' then
                    TriggerServerEvent('lxr-economy:server:buyStock', comp.id, tonumber(input[2]))
                else
                    TriggerServerEvent('lxr-economy:server:sellStock', comp.id, tonumber(input[2]))
                end
            end,
        }
    end

    exports['ox_lib']:showContext({ id = 'lxr_stock_menu', title = '🐺 Frontier Stock Exchange', options = options })
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ INITIALISATION ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

CreateThread(function()
    Wait(1000) -- Wait for framework detection (shared/framework.lua) to complete
    RegisterMiningZones()
    DebugPrint('Client initialised — framework: ' .. (LXREconomy.FrameworkName or 'unknown'))
end)
