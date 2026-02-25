--[[
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

    🐺 LXR Core - Economic System | server/main.lua
    Server-side handlers for the complete 25-component economic framework.
    Covers currency, banking, mining, trading, property, government,
    crafting, stock market, insurance, skills, and data persistence.

    ═══════════════════════════════════════════════════════════════════════════════
    © 2026 iBoss21 / The Lux Empire | wolves.land | All Rights Reserved
    ═══════════════════════════════════════════════════════════════════════════════
]]

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SERVER STATE ██████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local playerData       = {}  -- { [source] = { cash, bank, skills, ... } }
local commodityPrices  = {}  -- Current live commodity prices
local stockPrices      = {}  -- Current stock prices
local miningCooldowns  = {}  -- { [nodeId] = timestamp }
local taxCollected     = 0   -- Session tax pool

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ HELPERS ███████████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local function DebugPrint(msg)
    if Config.Debug then
        print('[🐺 LXR-ECONOMY SERVER] ' .. tostring(msg))
    end
end

local function RoundMoney(amount)
    return math.floor(amount * 100 + 0.5) / 100
end

local function GetPlayerData(source)
    if not playerData[source] then
        playerData[source] = {
            cash        = Config.Currency.startingCash,
            bankAccounts = {
                checking   = 0.00,
                savings    = 0.00,
                investment = 0.00,
            },
            loans       = {},
            skills      = {},
            reputation  = 100,
            wantedLevel = 0,
        }
    end
    return playerData[source]
end

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ CURRENCY EVENTS ███████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:server:giveCash', function(target, amount)
    local src    = source
    local pData  = GetPlayerData(tonumber(target))
    amount       = RoundMoney(tonumber(amount) or 0)
    if amount <= 0 then return end
    pData.cash   = pData.cash + amount
    TriggerClientEvent('lxr-economy:client:updateHud', tonumber(target), pData.cash)
    DebugPrint(string.format('giveCash: player %s received $%.2f', target, amount))
end)

RegisterNetEvent('lxr-economy:server:removeCash', function(target, amount)
    local pData  = GetPlayerData(tonumber(target))
    amount       = RoundMoney(tonumber(amount) or 0)
    if amount <= 0 then return end
    if pData.cash < amount then
        TriggerClientEvent('lxr-economy:client:notify', tonumber(target), LXR_T('insufficient_funds', amount), 'error')
        return
    end
    pData.cash = pData.cash - amount
    TriggerClientEvent('lxr-economy:client:updateHud', tonumber(target), pData.cash)
end)

RegisterNetEvent('lxr-economy:server:getCash', function()
    local src   = source
    local pData = GetPlayerData(src)
    TriggerClientEvent('lxr-economy:client:receiveCash', src, pData.cash)
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ BANKING EVENTS ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:server:bankDeposit', function(accountType, amount)
    local src   = source
    local pData = GetPlayerData(src)
    amount      = RoundMoney(tonumber(amount) or 0)
    local acct  = Config.Banking.accounts[accountType]
    if not acct then return end

    if pData.cash < amount then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', amount), 'error')
        return
    end

    pData.cash = pData.cash - amount
    pData.bankAccounts[accountType] = pData.bankAccounts[accountType] + amount
    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('bank_deposit', amount, accountType), 'success')
    TriggerClientEvent('lxr-economy:client:updateHud', src, pData.cash)
    DebugPrint(string.format('bankDeposit: player %s deposited $%.2f into %s', src, amount, accountType))
end)

RegisterNetEvent('lxr-economy:server:bankWithdraw', function(accountType, amount)
    local src   = source
    local pData = GetPlayerData(src)
    amount      = RoundMoney(tonumber(amount) or 0)

    if pData.bankAccounts[accountType] == nil then return end
    if pData.bankAccounts[accountType] < amount then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', amount), 'error')
        return
    end

    pData.bankAccounts[accountType] = pData.bankAccounts[accountType] - amount
    pData.cash = pData.cash + amount
    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('bank_withdraw', amount, accountType), 'success')
    TriggerClientEvent('lxr-economy:client:updateHud', src, pData.cash)
end)

RegisterNetEvent('lxr-economy:server:bankTransfer', function(targetId, accountType, amount)
    local src      = source
    local pData    = GetPlayerData(src)
    local tData    = GetPlayerData(tonumber(targetId))
    amount         = RoundMoney(tonumber(amount) or 0)
    local fee      = RoundMoney(Config.Banking.services.wireTransfer.fee)
    local total    = amount + fee

    if pData.bankAccounts[accountType] < total then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', total), 'error')
        return
    end

    pData.bankAccounts[accountType] = pData.bankAccounts[accountType] - total
    tData.bankAccounts['checking']  = tData.bankAccounts['checking']  + amount
    TriggerClientEvent('lxr-economy:client:notify', src,           LXR_T('bank_transfer', amount, targetId, fee), 'success')
    TriggerClientEvent('lxr-economy:client:notify', tonumber(targetId), LXR_T('currency_received', amount),        'inform')
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ MINING EVENTS █████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:server:mineResource', function(nodeId, resourceId)
    local src      = source
    local pData    = GetPlayerData(src)
    local now      = os.time()
    local cooldown = miningCooldowns[nodeId]

    -- Determine tier for respawn time
    local tierRespawn = Config.MineralResources.respawn.tier1
    for _, res in ipairs(Config.MineralResources.resources) do
        if res.id == resourceId then
            tierRespawn = Config.MineralResources.respawn['tier' .. res.tier] or tierRespawn
            break
        end
    end

    if cooldown and (now - cooldown) < tierRespawn then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('mining_cooldown'), 'error')
        return
    end

    local yield = Config.Mining.yields[resourceId]
    if not yield then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('mining_failed'), 'inform')
        return
    end

    -- Apply skill bonus
    local skillLevel = (pData.skills['mining'] or 0)
    local tier       = math.floor(skillLevel / 10)
    local bonus      = 1.0 + (tier * Config.Skills.bonusPerTier.yieldBonus)
    local qty        = math.random(yield.min, yield.max)
    qty              = math.floor(qty * bonus)

    miningCooldowns[nodeId] = now

    -- Award XP
    pData.skills['mining'] = math.min((pData.skills['mining'] or 0) + Config.Skills.categories.mining.xpPerAction, Config.Skills.categories.mining.maxLevel)

    TriggerClientEvent('lxr-economy:client:receiveItem', src, resourceId, qty)
    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('mining_success', qty, resourceId), 'success')
    DebugPrint(string.format('mineResource: player %s mined %d x %s', src, qty, resourceId))
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ TRADING EVENTS ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local marketListings = {}  -- { [listingId] = { seller, item, qty, price } }
local listingCounter = 0

RegisterNetEvent('lxr-economy:server:marketList', function(item, qty, price)
    local src   = source
    qty         = math.floor(tonumber(qty)   or 0)
    price       = RoundMoney(tonumber(price) or 0)
    if qty <= 0 or price <= 0 then return end

    listingCounter = listingCounter + 1
    local fee = RoundMoney(price * qty * Config.Trading.markets.auction_house.listingFee)
    local pData = GetPlayerData(src)
    if pData.cash < fee then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', fee), 'error')
        return
    end
    pData.cash = pData.cash - fee
    marketListings[listingCounter] = { seller = src, item = item, qty = qty, price = price }
    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('trade_listed', qty, item, price), 'success')
    TriggerClientEvent('lxr-economy:client:updateHud', src, pData.cash)
end)

RegisterNetEvent('lxr-economy:server:marketBuy', function(listingId)
    local src     = source
    local listing = marketListings[listingId]
    if not listing then return end

    local total   = RoundMoney(listing.price * listing.qty)
    local pData   = GetPlayerData(src)
    local sPData  = GetPlayerData(listing.seller)

    if pData.cash < total then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', total), 'error')
        return
    end

    pData.cash  = pData.cash  - total
    sPData.cash = sPData.cash + total
    marketListings[listingId] = nil

    TriggerClientEvent('lxr-economy:client:receiveItem', src, listing.item, listing.qty)
    TriggerClientEvent('lxr-economy:client:notify',      src,           LXR_T('trade_purchased', listing.qty, listing.item, total), 'success')
    TriggerClientEvent('lxr-economy:client:notify',      listing.seller, LXR_T('trade_sold', total, 0), 'success')
    TriggerClientEvent('lxr-economy:client:updateHud',   src, pData.cash)
    TriggerClientEvent('lxr-economy:client:updateHud',   listing.seller, sPData.cash)
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ CRAFTING EVENTS ███████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:server:craftItem', function(recipeId)
    local src    = source
    local recipe = nil
    for _, r in ipairs(Config.Crafting.recipes) do
        if r.id == recipeId then recipe = r; break end
    end
    if not recipe then return end

    -- In a full implementation, inventory checks would happen here.
    -- We trust client validation for demonstration; production should re-validate.

    local pData    = GetPlayerData(src)
    local skillKey = Config.Crafting.stations[recipe.station] and Config.Crafting.stations[recipe.station].skill or nil
    if skillKey then
        pData.skills[skillKey] = math.min(
            (pData.skills[skillKey] or 0) + (Config.Skills.categories[skillKey] and Config.Skills.categories[skillKey].xpPerAction or 10),
            100
        )
    end

    TriggerClientEvent('lxr-economy:client:receiveItem', src, recipe.output.item, recipe.output.qty)
    TriggerClientEvent('lxr-economy:client:notify',      src, LXR_T('craft_success', recipe.output.qty, recipe.output.item, recipe.value), 'success')
    DebugPrint(string.format('craftItem: player %s crafted %s', src, recipeId))
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ TAX COLLECTION ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

RegisterNetEvent('lxr-economy:server:payTax', function(taxType, amount)
    local src    = source
    local pData  = GetPlayerData(src)
    amount       = RoundMoney(tonumber(amount) or 0)
    local rate   = Config.Government.taxes[taxType] and Config.Government.taxes[taxType].rate or 0
    local taxDue = RoundMoney(amount * rate)

    if pData.cash < taxDue then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', taxDue), 'error')
        return
    end

    pData.cash  = pData.cash - taxDue
    taxCollected = taxCollected + taxDue
    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('tax_collected', taxDue, taxType), 'inform')
    TriggerClientEvent('lxr-economy:client:updateHud', src, pData.cash)
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ COMMODITY PRICE ENGINE ████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local function InitialisePrices()
    for id, data in pairs(Config.CommodityValues.metals) do
        commodityPrices[id] = data.basePrice
    end
    for id, data in pairs(Config.CommodityValues.minerals) do
        commodityPrices[id] = data.basePrice
    end
    for _, company in ipairs(Config.StockMarket.companies) do
        stockPrices[company.id] = math.random(
            math.floor(company.priceMin * 100),
            math.floor(company.priceMax * 100)
        ) / 100
    end
    DebugPrint('Prices initialised.')
end

local function FluctuatePrices()
    if not Config.CommodityValues.fluctuation.enabled then return end
    for id, _ in pairs(commodityPrices) do
        local change = (math.random() * 2 - 1) * (Config.CommodityValues.fluctuation.maxChange / 100)
        commodityPrices[id] = RoundMoney(math.max(0.01, commodityPrices[id] * (1 + change)))
    end
    for _, company in ipairs(Config.StockMarket.companies) do
        local d    = Config.StockMarket.dynamics
        local chg  = (math.random() * 2 - 1) * math.abs(d.dailyFluctuation.max)
        stockPrices[company.id] = RoundMoney(math.max(company.priceMin, math.min(company.priceMax,
            stockPrices[company.id] * (1 + chg)
        )))
    end
    TriggerClientEvent('lxr-economy:client:priceUpdate', -1, commodityPrices, stockPrices)
    DebugPrint('Prices fluctuated and broadcast to all clients.')
end

RegisterNetEvent('lxr-economy:server:getPrices', function()
    local src = source
    TriggerClientEvent('lxr-economy:client:priceUpdate', src, commodityPrices, stockPrices)
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ STOCK MARKET EVENTS ███████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

local playerStocks = {}  -- { [source] = { [companyId] = qty } }

RegisterNetEvent('lxr-economy:server:buyStock', function(companyId, qty)
    local src    = source
    local pData  = GetPlayerData(src)
    qty          = math.floor(tonumber(qty) or 0)
    local price  = stockPrices[companyId]
    if not price or qty <= 0 then return end

    local total  = RoundMoney(price * qty * (1 + Config.StockMarket.trading.basicCommission))
    if pData.cash < total then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('insufficient_funds', total), 'error')
        return
    end

    pData.cash = pData.cash - total
    playerStocks[src] = playerStocks[src] or {}
    playerStocks[src][companyId] = (playerStocks[src][companyId] or 0) + qty

    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('stock_bought', qty, companyId, price), 'success')
    TriggerClientEvent('lxr-economy:client:updateHud', src, pData.cash)
end)

RegisterNetEvent('lxr-economy:server:sellStock', function(companyId, qty)
    local src   = source
    local pData = GetPlayerData(src)
    qty         = math.floor(tonumber(qty) or 0)
    local held  = (playerStocks[src] and playerStocks[src][companyId]) or 0
    if qty > held then
        TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('action_failed'), 'error')
        return
    end
    local price  = stockPrices[companyId]
    local total  = RoundMoney(price * qty * (1 - Config.StockMarket.trading.basicCommission))

    playerStocks[src][companyId] = held - qty
    pData.cash = pData.cash + total

    TriggerClientEvent('lxr-economy:client:notify', src, LXR_T('stock_sold', qty, companyId, price), 'success')
    TriggerClientEvent('lxr-economy:client:updateHud', src, pData.cash)
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ PLAYER CONNECT / DISCONNECT ███████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

AddEventHandler('playerConnecting', function()
    local src = source
    GetPlayerData(src) -- Initialise default data
    DebugPrint('Player ' .. src .. ' connected — economy data initialised.')
end)

AddEventHandler('playerDropped', function(reason)
    local src = source
    -- In production: persist playerData[src] to database here
    playerData[src]  = nil
    playerStocks[src] = nil
    DebugPrint('Player ' .. src .. ' dropped (' .. tostring(reason) .. ') — data cleared from cache.')
end)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ PERIODIC THREADS ██████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Price fluctuation thread
CreateThread(function()
    InitialisePrices()
    while true do
        Wait(Config.CommodityValues.fluctuation.interval * 1000)
        FluctuatePrices()
    end
end)

-- Bank interest thread
CreateThread(function()
    while true do
        Wait(Config.Banking.accounts.savings.interestInterval * 1000)
        for src, pData in pairs(playerData) do
            -- Savings interest
            local savingsBalance = pData.bankAccounts.savings or 0
            if savingsBalance > 0 then
                local interest = RoundMoney(savingsBalance * Config.Banking.accounts.savings.interestRate)
                pData.bankAccounts.savings = savingsBalance + interest
                TriggerClientEvent('lxr-economy:client:notify', src,
                    LXR_T('currency_received', interest) .. ' (savings interest)', 'inform')
            end
            -- Investment interest
            local investBalance = pData.bankAccounts.investment or 0
            if investBalance > 0 then
                local interest = RoundMoney(investBalance * Config.Banking.accounts.investment.interestRate)
                pData.bankAccounts.investment = investBalance + interest
            end
        end
        DebugPrint('Weekly interest applied to all accounts.')
    end
end)

-- Data persistence thread (stub — wire to your DB driver)
CreateThread(function()
    while true do
        Wait(Config.DataFlow.database.saveInterval * 1000)
        -- In production: iterate playerData and upsert to database
        DebugPrint('Economy data save checkpoint reached.')
    end
end)
