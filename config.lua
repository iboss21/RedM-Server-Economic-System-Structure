--[[
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

    🐺 LXR Core - Economic System
    Complete 25-component economic framework for The Land of Wolves.
    Covers USD currency, precious metals, mining, banking, trade,
    property, government, crafting, stock markets, and more.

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
    Server:      https://servers.redm.net/servers/detail/8gj7eb

    ═══════════════════════════════════════════════════════════════════════════════

    Version: 1.0.0
    Performance Target: Optimized for minimal server overhead and client FPS impact

    Tags: RedM, Georgian, SeriousRP, Whitelist, Economy, Banking, Mining, Trade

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

-- ═══════════════════════════════════════════════════════════════════════════════
-- 🐺 RESOURCE NAME PROTECTION - RUNTIME CHECK
-- ═══════════════════════════════════════════════════════════════════════════════

local REQUIRED_RESOURCE_NAME = 'lxr-economy'
local currentResourceName = GetCurrentResourceName()

if currentResourceName ~= REQUIRED_RESOURCE_NAME then
    error(string.format([[

        ═══════════════════════════════════════════════════════════════════════════════
        ❌ CRITICAL ERROR: RESOURCE NAME MISMATCH ❌
        ═══════════════════════════════════════════════════════════════════════════════

        Expected: %s
        Got: %s

        This resource is branded and must maintain the correct name.
        Rename the folder to "%s" to continue.

        🐺 wolves.land - The Land of Wolves

        ═══════════════════════════════════════════════════════════════════════════════

    ]], REQUIRED_RESOURCE_NAME, currentResourceName, REQUIRED_RESOURCE_NAME))
end

Config = {}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SERVER BRANDING & INFO ████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.ServerInfo = {
    name        = 'The Land of Wolves 🐺',
    tagline     = 'Georgian RP 🇬🇪 | მგლების მიწა - რჩეულთა ადგილი!',
    description = 'ისტორია ცოცხლდება აქ!', -- History Lives Here!
    type        = 'Serious Hardcore Roleplay',
    access      = 'Discord & Whitelisted',

    -- Contact & Links
    website       = 'https://www.wolves.land',
    discord       = 'https://discord.gg/CrKcWdfd3A',
    github        = 'https://github.com/iBoss21',
    store         = 'https://theluxempire.tebex.io',
    serverListing = 'https://servers.redm.net/servers/detail/8gj7eb',

    -- Developer Info
    developer = 'iBoss21 / The Lux Empire',

    -- Tags
    tags = { 'RedM', 'Georgian', 'SeriousRP', 'Whitelist', 'Economy', 'Banking', 'Mining', 'Trade' },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ FRAMEWORK CONFIGURATION ███████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

--[[
    Framework Priority (in order):
    1. LXR-Core (Primary)
    2. RSG-Core (Primary)
    3. VORP Core (Supported)
    4. RedEM:RP (Optional - if detected)
    5. QBR-Core (Optional - if detected)
    6. QR-Core (Optional - if detected)
    7. Standalone (Fallback)
]]

Config.Framework = 'auto' -- 'auto' or manual: 'lxr-core', 'rsg-core', 'vorp_core', 'redem_roleplay', 'qbr-core', 'qr-core', 'standalone'

Config.FrameworkSettings = {
    ['lxr-core'] = {
        resource     = 'lxr-core',
        notifications = 'ox_lib',
        inventory    = 'lxr-inventory',
        target       = 'ox_target',
        events = {
            server   = 'lxr-core:server:%s',
            client   = 'lxr-core:client:%s',
            callback = 'lxr-core:callback:%s',
        },
    },
    ['rsg-core'] = {
        resource      = 'rsg-core',
        notifications = 'ox_lib',
        inventory     = 'rsg-inventory',
        target        = 'ox_target',
        events = {
            server   = 'RSGCore:Server:%s',
            client   = 'RSGCore:Client:%s',
            callback = 'RSGCore:Callback:%s',
        },
    },
    ['vorp_core'] = {
        resource      = 'vorp_core',
        notifications = 'vorp',
        inventory     = 'vorp_inventory',
        target        = 'vorp_core',
        events = {
            server = 'vorp:server:%s',
            client = 'vorp:client:%s',
        },
    },
    ['redem_roleplay'] = {
        resource      = 'redem_roleplay',
        notifications = 'redem',
        inventory     = 'redem_inventory',
        target        = 'redem_target',
        events = {
            server = 'redem:%s:server',
            client = 'redem:%s:client',
        },
    },
    ['qbr-core'] = {
        resource      = 'qbr-core',
        notifications = 'ox_lib',
        inventory     = 'qbr-inventory',
        target        = 'ox_target',
        events = {
            server = 'QBR:Server:%s',
            client = 'QBR:Client:%s',
        },
    },
    ['qr-core'] = {
        resource      = 'qr-core',
        notifications = 'ox_lib',
        inventory     = 'qr-inventory',
        target        = 'ox_target',
        events = {
            server = 'QR:Server:%s',
            client = 'QR:Client:%s',
        },
    },
    ['standalone'] = {
        notifications = 'print',
        inventory     = 'none',
        target        = 'none',
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ LANGUAGE CONFIGURATION ████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Lang = 'en' -- Language for notifications (en, ge)

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 01 — CORE CURRENCY STRUCTURE ███████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Currency = {
    -- Primary currency
    name        = 'USD',
    symbol      = '$',
    startingCash = 50.00,  -- Starting cash for new players

    -- Physical denominations
    denominations = {
        { name = 'penny',        value = 0.01,  item = 'penny'        },
        { name = 'nickel',       value = 0.05,  item = 'nickel'       },
        { name = 'dime',         value = 0.10,  item = 'dime'         },
        { name = 'quarter',      value = 0.25,  item = 'quarter'      },
        { name = 'dollar_bill',  value = 1.00,  item = 'dollar_bill'  },
        { name = 'five_bill',    value = 5.00,  item = 'five_bill'    },
        { name = 'ten_bill',     value = 10.00, item = 'ten_bill'     },
        { name = 'twenty_bill',  value = 20.00, item = 'twenty_bill'  },
        { name = 'fifty_bill',   value = 50.00, item = 'fifty_bill'   },
        { name = 'hundred_bill', value = 100.00, item = 'hundred_bill' },
    },

    -- Bank drafts (for large transactions)
    bankDrafts = {
        enabled       = true,
        minimumAmount = 500.00,  -- Minimum amount for a bank draft
        fee           = 10.00,   -- Fee to issue a bank draft
    },

    -- Gold standard valuation
    goldStandard = {
        enabled         = true,
        usdPerGoldOunce = 20.67, -- Historical ~1890s gold price
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 02 — USD & COMMODITY VALUES ████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.CommodityValues = {
    -- Precious metals (USD per gram)
    metals = {
        gold     = { basePrice = 0.665, item = 'gold_nugget',    unit = 'gram'  },
        silver   = { basePrice = 0.013, item = 'silver_nugget',  unit = 'gram'  },
        platinum = { basePrice = 1.200, item = 'platinum_nugget', unit = 'gram' },
    },

    -- Mineral resources (USD per unit)
    minerals = {
        copper   = { basePrice = 0.05,  item = 'copper_ore',    unit = 'unit'  },
        iron     = { basePrice = 0.08,  item = 'iron_ore',      unit = 'unit'  },
        coal     = { basePrice = 0.03,  item = 'coal',          unit = 'unit'  },
        salt     = { basePrice = 0.02,  item = 'salt',          unit = 'unit'  },
        gemstone = { basePrice = 15.00, item = 'gemstone',      unit = 'carat' },
    },

    -- Price fluctuation (percentage)
    fluctuation = {
        enabled     = true,
        minChange   = -15,  -- Max daily drop (%)
        maxChange   = 15,   -- Max daily rise (%)
        interval    = 86400, -- Recalculate every 24 hours (seconds)
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 03 — ADVANCED BANKING SYSTEM ███████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Banking = {
    -- Account types
    accounts = {
        checking = {
            interestRate      = 0.00,
            withdrawalLimit   = -1,     -- Unlimited
            minimumBalance    = 5.00,
            transactionLimit  = -1,
        },
        savings = {
            interestRate      = 0.02,   -- 2% per week
            interestInterval  = 604800, -- 1 week in seconds
            freeWithdrawals   = 3,      -- Per week
            minimumBalance    = 50.00,
        },
        investment = {
            interestRate      = 0.05,   -- 5% per week
            interestInterval  = 604800,
            holdPeriod        = 604800, -- 7-day hold
            minimumBalance    = 500.00,
        },
    },

    -- Bank services
    services = {
        wireTransfer = { fee = 5.00,  deliveryTime = 86400 }, -- 1 day
        bankDraft    = { fee = 10.00 },
        currencyExchange = { fee = 0.05 }, -- 5%
    },

    -- Loan system
    loans = {
        personal = {
            maxAmount    = 5000.00,
            interestRate = 0.08,
            termDays     = 30,
        },
        business = {
            maxAmount    = 20000.00,
            interestRate = 0.06,
            termDays     = 60,
        },
        property = {
            maxLtv       = 0.80,       -- Max 80% of property value
            interestRate = 0.05,
            termDays     = 90,
        },
    },

    -- Security
    security = {
        passwordProtection = true,
        transactionLogDays = 30,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 04 — REGIONAL ECONOMIC SPECIALIZATION ██████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Regions = {
    ['new_hanover'] = {
        label        = 'New Hanover',
        specialties  = { 'agriculture', 'timber' },
        priceModifier = 1.0,
        taxRate      = 0.05,
        resources    = { 'lumber', 'wheat', 'corn', 'cattle' },
    },
    ['lemoyne'] = {
        label        = 'Lemoyne',
        specialties  = { 'fishing', 'herbs', 'trade' },
        priceModifier = 1.10,
        taxRate      = 0.06,
        resources    = { 'fish', 'herbs', 'tobacco', 'sugarcane' },
    },
    ['west_elizabeth'] = {
        label        = 'West Elizabeth',
        specialties  = { 'cattle', 'wool', 'metals' },
        priceModifier = 1.05,
        taxRate      = 0.05,
        resources    = { 'cattle', 'wool', 'iron_ore', 'copper_ore' },
    },
    ['ambarino'] = {
        label        = 'Ambarino',
        specialties  = { 'mining', 'furs' },
        priceModifier = 0.95,
        taxRate      = 0.04,
        resources    = { 'gold_nugget', 'silver_nugget', 'furs', 'coal' },
    },
    ['new_austin'] = {
        label        = 'New Austin',
        specialties  = { 'minerals', 'desert_resources' },
        priceModifier = 0.90,
        taxRate      = 0.03,
        resources    = { 'copper_ore', 'salt', 'gemstone', 'cactus_fruit' },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 05 — MINING & RESOURCE EXTRACTION ██████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Mining = {
    -- Prospecting
    prospecting = {
        enabled          = true,
        detectionRadius  = 10.0, -- Metres
        detectionMethods = { 'gold_pan', 'divining_rod', 'geological_survey' },
    },

    -- Mining techniques
    techniques = {
        panning     = { skill = 0,  yieldMultiplier = 1.0,  equipment = 'gold_pan'       },
        surface     = { skill = 10, yieldMultiplier = 1.5,  equipment = 'pickaxe'        },
        deep        = { skill = 25, yieldMultiplier = 2.5,  equipment = 'mining_drill'   },
        industrial  = { skill = 50, yieldMultiplier = 5.0,  equipment = 'industrial_rig' },
    },

    -- Claim staking
    claims = {
        enabled      = true,
        maxPerPlayer = 3,
        costPerClaim = 25.00,
        durationDays = 30,
    },

    -- Yield rates (units per mining action)
    yields = {
        gold_ore    = { min = 1, max = 3  },
        silver_ore  = { min = 2, max = 6  },
        copper_ore  = { min = 3, max = 8  },
        iron_ore    = { min = 4, max = 10 },
        coal        = { min = 5, max = 15 },
        gemstone    = { min = 1, max = 1  },
    },

    -- Processing / refinement
    refinery = {
        enabled          = true,
        goldSmeltRatio   = 0.90, -- 90% yield from ore to refined
        silverSmeltRatio = 0.85,
        copperSmeltRatio = 0.80,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 06 — ADVANCED TRADING SYSTEM ███████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Trading = {
    -- Market types
    markets = {
        local_market     = { priceStability = 0.95, goodsType = 'basic'     },
        regional_exchange = { priceStability = 0.85, goodsType = 'specialized' },
        auction_house    = { listingFee = 0.10, duration = 172800 },  -- 48 hrs
    },

    -- Transport capacities (lbs)
    transport = {
        horse  = { capacity = 50,  costPerLb = 0.10 },
        cart   = { capacity = 200, costPerLb = 0.25 },
        wagon  = { capacity = 500, costPerLb = 0.50 },
    },

    -- Delivery times (seconds)
    deliveryTimes = {
        local_delivery    = 3600,   -- 1 hour
        regional_delivery = 10800,  -- 3 hours
        cross_map         = 28800,  -- 8 hours
    },

    -- Trade risks
    risks = {
        banditAttackMin  = 0.05,  -- 5%  chance
        banditAttackMax  = 0.25,  -- 25% chance on dangerous routes
        weatherImpact    = true,
        marketCrashChance = 0.02, -- 2% chance per week
    },

    -- Commodity exchange fees
    exchangeFees = {
        preciousMetals = 0.05, -- 5% buy/sell spread
        industrialMats = 0.03,
        gemJewelry     = 0.08, -- 8% luxury tax
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 07 — PROPERTY & INVESTMENT SYSTEM ██████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Property = {
    -- Plot sizes and base prices
    plots = {
        small   = { acres = 5,   basePrice = 500.00,  monthlyTax = 5.00  },
        medium  = { acres = 20,  basePrice = 1500.00, monthlyTax = 15.00 },
        large   = { acres = 50,  basePrice = 4000.00, monthlyTax = 35.00 },
        ranch   = { acres = 200, basePrice = 15000.00, monthlyTax = 125.00 },
    },

    -- Real estate market
    market = {
        appreciation    = 0.01,  -- 1% monthly value growth
        maxListingDays  = 30,
        agentFee        = 0.05,  -- 5% of sale price
    },

    -- Business properties
    businessTypes = {
        general_store  = { startupCost = 1500.00,  dailyProfit = { min = 75,  max = 150  }, employees = { min = 1, max = 2 } },
        saloon         = { startupCost = 2000.00,  dailyProfit = { min = 100, max = 200  }, employees = { min = 2, max = 4 } },
        gunsmith       = { startupCost = 2000.00,  dailyProfit = { min = 80,  max = 160  }, employees = { min = 1, max = 2 } },
        hotel          = { startupCost = 3000.00,  dailyProfit = { min = 150, max = 300  }, employees = { min = 3, max = 6 } },
        blacksmith     = { startupCost = 1200.00,  dailyProfit = { min = 60,  max = 120  }, employees = { min = 1, max = 2 } },
        doctor         = { startupCost = 1800.00,  dailyProfit = { min = 90,  max = 180  }, employees = { min = 1, max = 3 } },
        clothing_store = { startupCost = 1200.00,  dailyProfit = { min = 60,  max = 120  }, employees = { min = 1, max = 2 } },
        mining_op      = { startupCost = 3000.00,  dailyProfit = { min = 200, max = 500  }, employees = { min = 3, max = 6 } },
        factory        = { startupCost = 4000.00,  dailyProfit = { min = 300, max = 600  }, employees = { min = 5, max = 10 } },
        small_bank     = { startupCost = 5000.00,  dailyProfit = { min = 100, max = 200  }, employees = { min = 2, max = 3 } },
        regional_bank  = { startupCost = 10000.00, dailyProfit = { min = 250, max = 500  }, employees = { min = 4, max = 8 } },
        investment_firm = { startupCost = 8000.00, dailyProfit = { min = 300, max = 1000 }, employees = { min = 2, max = 4 } },
    },

    -- Upgrade levels
    upgrades = {
        maxLevel        = 5,
        costPerLevel    = 1000.00,  -- Base upgrade cost (scales with business type)
        profitIncrease  = 0.20,     -- +20% daily profit per upgrade level
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 08 — GOVERNMENT & TAXATION SYSTEM ██████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Government = {
    -- Government tiers
    tiers = {
        federal  = { name = 'Federal Government',  taxPriority = 1 },
        regional = { name = 'Regional Government', taxPriority = 2 },
        local_gov = { name = 'Local Government',   taxPriority = 3 },
    },

    -- Tax types (rates as decimal)
    taxes = {
        income   = { rate = 0.05, enabled = true  },
        property = { rate = 0.01, enabled = true  },
        luxury   = { rate = 0.08, enabled = true  },
        import   = { rate = 0.10, enabled = true  },
        export   = { rate = 0.05, enabled = true  },
        sales    = { rate = 0.03, enabled = true  },
    },

    -- Law enforcement
    lawEnforcement = {
        enabled        = true,
        bountySystem   = true,
        wantedLevels   = 5,
        jailTime       = { min = 5, max = 120 }, -- Minutes
    },

    -- Court system
    courts = {
        enabled        = true,
        fineMultiplier = 1.5,  -- Fine is 150% of damages
        appealAllowed  = true,
    },

    -- Documentation
    citizenDocuments = {
        citizenshipCost = 10.00,
        businessLicense = 50.00,
        tradeLicense    = 75.00,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 09 — BANKING SECURITY & CRIME ██████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.BankSecurity = {
    -- Security levels
    levels = {
        basic    = { towns = 'small',  successChance = 0.40 },
        standard = { towns = 'medium', successChance = 0.25 },
        advanced = { towns = 'city',   successChance = 0.15 },
    },

    -- Bank robbery
    robbery = {
        enabled          = true,
        minPlayers       = 2,
        bountyMin        = 500.00,
        bountyMax        = 5000.00,
        jailTimeMin      = 30,   -- Minutes
        jailTimeMax      = 120,
        reputationLoss   = 25,
    },

    -- Insurance
    insurance = {
        enabled    = true,
        premium    = 0.05,       -- 5% of account value per period
        coverage   = 0.80,       -- Covers 80% of losses
    },

    -- Counterfeiting
    counterfeiting = {
        enabled         = true,
        detectionChance = 0.30,  -- 30% chance per transaction
        fine            = 5.00,  -- 500% multiplier of fake amount
        jailTime        = 60,    -- Minutes
    },

    -- Money laundering detection
    laundering = {
        largeDepositThreshold = 500.00,
        patternAnalysis       = true,
        assetSeizure          = true,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 10 — CURRENCY & COMMODITY FLOW █████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.CommodityFlow = {
    -- Flow tracking
    tracking = {
        enabled          = true,
        logTransactions  = true,
        reportInterval   = 3600, -- Server report every hour (seconds)
    },

    -- Supply and demand
    supplyDemand = {
        enabled         = true,
        priceElasticity = 0.10,  -- 10% price change per supply unit swing
        demandDecayRate = 0.01,  -- Demand decreases 1% per interval without trade
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 11 — GOLD & SILVER MINING PROCESS ██████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.PreciousMetalMining = {
    -- Deposit types
    deposits = {
        surface_flakes = { difficulty = 1, goldYield = { min = 1,  max = 3  }, tool = 'gold_pan'    },
        quartz_vein    = { difficulty = 2, goldYield = { min = 3,  max = 8  }, tool = 'pickaxe'     },
        deep_seam      = { difficulty = 4, goldYield = { min = 8,  max = 20 }, tool = 'mining_drill' },
    },

    -- Processing stages
    processing = {
        crushing    = { timeMs = 5000,  coalCost = 2  },
        smelting    = { timeMs = 10000, coalCost = 5  },
        assaying    = { timeMs = 3000,  cost     = 2.50 },
        hallmarking = { timeMs = 2000,  cost     = 1.00 },
    },

    -- Silver vs Gold spawn ratio
    spawnRatio = {
        gold   = 0.30, -- 30% of precious-metal nodes yield gold
        silver = 0.70,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 12 — COMPLETE MINERAL RESOURCE SYSTEM ██████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.MineralResources = {
    -- Full mineral catalogue
    resources = {
        { id = 'gold_ore',    label = 'Gold Ore',      tier = 3, weight = 0.50, refineInto = 'gold_bar'      },
        { id = 'silver_ore',  label = 'Silver Ore',    tier = 3, weight = 0.45, refineInto = 'silver_bar'    },
        { id = 'platinum_ore', label = 'Platinum Ore', tier = 4, weight = 0.60, refineInto = 'platinum_bar'  },
        { id = 'copper_ore',  label = 'Copper Ore',    tier = 1, weight = 0.40, refineInto = 'copper_ingot'  },
        { id = 'iron_ore',    label = 'Iron Ore',      tier = 1, weight = 0.60, refineInto = 'iron_ingot'    },
        { id = 'coal',        label = 'Coal',          tier = 1, weight = 0.30, refineInto = nil             },
        { id = 'salt',        label = 'Salt',          tier = 1, weight = 0.20, refineInto = nil             },
        { id = 'gemstone',    label = 'Gemstone',      tier = 4, weight = 0.05, refineInto = 'cut_gemstone'  },
    },

    -- Node respawn times (seconds)
    respawn = {
        tier1 = 1800,   -- 30 minutes
        tier2 = 3600,   -- 1 hour
        tier3 = 7200,   -- 2 hours
        tier4 = 14400,  -- 4 hours
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 13 — ADVANCED CRAFTING & MANUFACTURING █████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Crafting = {
    -- Crafting stations
    stations = {
        forge        = { label = 'Forge/Blacksmith',   skill = 'blacksmithing' },
        gunbench     = { label = 'Gunsmith Bench',     skill = 'gunsmithing'   },
        jeweler_bench = { label = 'Jeweler Bench',     skill = 'jewelry'       },
        workshop     = { label = 'Workshop',           skill = 'woodworking'   },
        tailoring    = { label = 'Tailoring Station',  skill = 'tailoring'     },
    },

    -- Recipes (sample set — extend as needed)
    recipes = {
        -- Blacksmithing
        { id = 'basic_tool',    station = 'forge',    ingredients = { { item = 'iron_ingot', qty = 5 }, { item = 'coal', qty = 2 } },     output = { item = 'basic_tool',    qty = 1 }, value = 25.00  },
        { id = 'advanced_tool', station = 'forge',    ingredients = { { item = 'iron_ingot', qty = 10 }, { item = 'steel_ingot', qty = 2 } }, output = { item = 'advanced_tool', qty = 1 }, value = 50.00  },
        { id = 'light_armor',   station = 'forge',    ingredients = { { item = 'iron_ingot', qty = 12 }, { item = 'leather', qty = 5 } },  output = { item = 'light_armor',   qty = 1 }, value = 75.00  },
        { id = 'heavy_armor',   station = 'forge',    ingredients = { { item = 'steel_ingot', qty = 20 }, { item = 'leather', qty = 10 } }, output = { item = 'heavy_armor',  qty = 1 }, value = 200.00 },
        -- Gunsmithing
        { id = 'basic_parts',   station = 'gunbench', ingredients = { { item = 'iron_ingot', qty = 3 }, { item = 'lumber', qty = 2 } },    output = { item = 'gun_parts_basic', qty = 1 }, value = 20.00 },
        { id = 'adv_parts',     station = 'gunbench', ingredients = { { item = 'iron_ingot', qty = 5 }, { item = 'steel_ingot', qty = 1 } }, output = { item = 'gun_parts_adv', qty = 1 }, value = 40.00 },
        -- Jewelry
        { id = 'silver_ring',   station = 'jeweler_bench', ingredients = { { item = 'silver_bar', qty = 5 } },                             output = { item = 'silver_ring',   qty = 1 }, value = 15.00  },
        { id = 'gold_pendant',  station = 'jeweler_bench', ingredients = { { item = 'gold_bar', qty = 2 } },                               output = { item = 'gold_pendant',  qty = 1 }, value = 50.00  },
        { id = 'diamond_ring',  station = 'jeweler_bench', ingredients = { { item = 'gold_bar', qty = 5 }, { item = 'cut_gemstone', qty = 1 } }, output = { item = 'diamond_ring', qty = 1 }, value = 200.00 },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 14 — BUSINESS OPERATIONS & REVENUE ██████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.BusinessOperations = {
    -- Payroll cycle
    payroll = {
        interval    = 86400,    -- Daily payout (seconds)
        wageTiers   = {
            apprentice = 5.00,
            worker     = 10.00,
            senior     = 18.00,
            manager    = 30.00,
        },
    },

    -- Stock / inventory replenishment
    restocking = {
        interval    = 43200,    -- Every 12 hours
        costFactor  = 0.60,     -- Restock costs 60% of retail price
    },

    -- Business licenses
    licensing = {
        retail     = { cost = 50.00,  renewalDays = 30 },
        service    = { cost = 75.00,  renewalDays = 30 },
        production = { cost = 100.00, renewalDays = 30 },
        banking    = { cost = 500.00, renewalDays = 30 },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 15 — ECONOMIC INFLATION & DEFLATION ████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.InflationControl = {
    enabled = true,

    -- Triggers
    inflationTriggers = {
        goldRushEvent    = { priceIncrease = 0.15, duration = 3600  },
        harverstBonanza  = { priceIncrease = 0.10, duration = 7200  },
        bankRobbery      = { priceIncrease = 0.05, duration = 1800  },
    },
    deflationTriggers = {
        mineCollapse     = { priceDecrease = 0.20, duration = 3600  },
        oversupply       = { priceDecrease = 0.10, duration = 10800 },
        recession        = { priceDecrease = 0.30, duration = 21600 },
    },

    -- Stabilisation
    stabilisation = {
        enabled         = true,
        targetInflation = 0.02, -- 2% annual target
        govIntervention = true, -- Government buys/sells reserves to stabilise
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 16 — PLAYER SKILL & ECONOMIC PROGRESSION ███████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Skills = {
    -- Skill categories
    categories = {
        mining       = { maxLevel = 100, xpPerAction = 10  },
        blacksmithing = { maxLevel = 100, xpPerAction = 15  },
        gunsmithing  = { maxLevel = 100, xpPerAction = 15  },
        jewelry      = { maxLevel = 100, xpPerAction = 20  },
        trading      = { maxLevel = 100, xpPerAction = 5   },
        farming      = { maxLevel = 100, xpPerAction = 8   },
        banking      = { maxLevel = 100, xpPerAction = 3   },
        tailoring    = { maxLevel = 100, xpPerAction = 12  },
        woodworking  = { maxLevel = 100, xpPerAction = 10  },
    },

    -- Skill bonuses (per 10 levels)
    bonusPerTier = {
        yieldBonus   = 0.05,  -- +5% resource yield per tier
        priceBonus   = 0.03,  -- +3% sell price per tier
        speedBonus   = 0.05,  -- +5% action speed per tier
    },

    -- Prestige system
    prestige = {
        enabled     = true,
        resetLevel  = 100,
        rewardMultiplier = 1.10, -- 10% bonus on prestige
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 17 — INSURANCE & RISK MANAGEMENT ████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Insurance = {
    -- Policy types
    policies = {
        basic   = { premium = 0.02, coverage = 0.50, deductible = 50.00  },
        standard = { premium = 0.04, coverage = 0.75, deductible = 25.00  },
        premium = { premium = 0.06, coverage = 0.95, deductible = 10.00  },
    },

    -- Insurable asset types
    assetTypes = { 'business', 'property', 'vehicle', 'cargo', 'bank_account' },

    -- Claim processing
    claims = {
        processingTime = 86400, -- 24 hours (seconds)
        maxClaimsPerMonth = 3,
    },

    -- Risk factors (multipliers on premium)
    riskFactors = {
        highCrimeRegion  = 1.50,
        naturalDisaster  = 1.25,
        warZone          = 2.00,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 18 — ADVANCED STOCK MARKET & INVESTMENT █████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.StockMarket = {
    -- Listed companies
    companies = {
        { id = 'gold_rush_inc',    label = 'Gold Rush Inc.',     sector = 'mining',    priceMin = 10.00,  priceMax = 50.00  },
        { id = 'silver_baron_ltd', label = 'Silver Baron Ltd.',  sector = 'mining',    priceMin = 5.00,   priceMax = 25.00  },
        { id = 'frontier_express', label = 'Frontier Express',   sector = 'transport', priceMin = 8.00,   priceMax = 40.00  },
        { id = 'railway_ventures', label = 'Railway Ventures',   sector = 'transport', priceMin = 15.00,  priceMax = 75.00  },
        { id = 'frontier_national', label = 'Frontier National', sector = 'banking',   priceMin = 20.00,  priceMax = 100.00 },
        { id = 'merchants_trust',  label = "Merchant's Trust",   sector = 'banking',   priceMin = 15.00,  priceMax = 75.00  },
        { id = 'steel_iron_works', label = 'Steel & Iron Works', sector = 'industrial', priceMin = 12.00, priceMax = 60.00  },
        { id = 'frontier_arsenal', label = 'Frontier Arsenal',   sector = 'industrial', priceMin = 18.00, priceMax = 90.00  },
    },

    -- Market dynamics
    dynamics = {
        dailyFluctuation   = { min = -0.15, max = 0.15 },
        eventBasedMovement = { min = -0.30, max = 0.30 },
        crashProbability   = 0.01,    -- 1% chance per week
        crashSeverity      = { min = -0.50, max = -0.70 },
    },

    -- Trading mechanics
    trading = {
        marketHoursStart = 9,   -- 9am in-game time
        marketHoursEnd   = 17,  -- 5pm in-game time
        afterHoursCommission = 0.10,
        basicCommission  = 0.05,
        advancedCommission = 0.03,
        shortSelling     = false, -- Premium feature
    },

    -- Investment vehicles
    vehicles = {
        mutualFund     = { managementFee = 0.02, riskLevel = 'low'    },
        corporateBond  = { returnRate = { min = 0.03, max = 0.08 }, riskLevel = 'medium' },
        highRiskVenture = { returnRate = { min = -1.00, max = 5.00 }, riskLevel = 'high' },
        reit           = { rentalIncome = true, appreciation = true, riskLevel = 'medium' },
    },

    -- Insider trading
    insiderTrading = {
        illegal            = true,
        detectionChance    = 0.25,
        fine               = 5000.00,
        reputationPenalty  = 50,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 19 — INTERNATIONAL TRADE & CURRENCY EXCHANGE ████
-- ████████████████████████████████████████████████████████████████████████████████

Config.InternationalTrade = {
    -- Currency pairs (USD base)
    currencyPairs = {
        { from = 'USD', to = 'GOLD',   rate = 0.048,  fee = 0.05 },
        { from = 'USD', to = 'SILVER', rate = 0.77,   fee = 0.05 },
        { from = 'GOLD', to = 'USD',   rate = 20.67,  fee = 0.05 },
        { from = 'SILVER', to = 'USD', rate = 1.29,   fee = 0.05 },
    },

    -- Import / export
    importExport = {
        importTax  = 0.10,
        exportTax  = 0.05,
        customsDelay = 3600, -- 1 hour customs processing
    },

    -- Trade routes
    routes = {
        { from = 'new_hanover', to = 'lemoyne',       distance = 'medium', risk = 0.10 },
        { from = 'lemoyne',     to = 'west_elizabeth', distance = 'short',  risk = 0.05 },
        { from = 'ambarino',    to = 'new_hanover',   distance = 'short',  risk = 0.15 },
        { from = 'new_austin',  to = 'west_elizabeth', distance = 'long',   risk = 0.20 },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 20 — LEGAL & CONTRACT SYSTEM ███████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.LegalSystem = {
    -- Contract types
    contracts = {
        employment  = { maxDurationDays = 90, breakPenalty = 0.20 },
        trade       = { maxDurationDays = 30, breakPenalty = 0.50 },
        property    = { maxDurationDays = 365, notarizationFee = 20.00 },
        partnership = { maxDurationDays = 180, dissolutionFee = 50.00 },
    },

    -- Legal fees
    fees = {
        lawyerHourly       = 15.00,
        courtFiling        = 10.00,
        notarization       = 5.00,
        arbitrationDeposit = 50.00,
    },

    -- Dispute resolution
    disputes = {
        arbitrationEnabled = true,
        courtEnabled       = true,
        maxClaimAmount     = 50000.00,
        statute_of_limitations_days = 90,
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 21 — REGIONAL ECONOMIC INTERDEPENDENCE ██████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.RegionalInterdependence = {
    -- Inter-region trade bonuses
    tradeBonuses = {
        complementaryRegions = {
            { regions = { 'ambarino', 'west_elizabeth' }, bonus = 0.10 },
            { regions = { 'new_hanover', 'lemoyne' },     bonus = 0.08 },
            { regions = { 'new_austin', 'west_elizabeth' }, bonus = 0.12 },
        },
    },

    -- Regional monopoly bonuses
    monopoly = {
        enabled      = true,
        bonusRate    = 0.20,  -- 20% price premium for monopoly goods
        breakupThreshold = 0.80, -- Gov intervenes if one entity controls >80%
    },

    -- Resource sharing
    resourceSharing = {
        enabled      = true,
        transportFee = 0.05, -- 5% fee for cross-region resource transfer
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 22 — MONETIZATION & PREMIUM CURRENCY ████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Monetization = {
    -- Premium currency (cosmetic / convenience only — no pay-to-win)
    premiumCurrency = {
        name    = 'Gold Chips',
        symbol  = '₢',
        enabled = false, -- Disabled by default — enable via server owner decision
    },

    -- VIP perks (non-economic advantage)
    vipPerks = {
        extraStorageSlots = 10,
        reducedCooldowns  = 0.10, -- 10% cooldown reduction
        exclusiveSkins    = true,
    },

    -- Donation rewards
    donationTiers = {
        bronze = { usdDonation = 5.00,  label = 'Frontiersman' },
        silver = { usdDonation = 15.00, label = 'Rancher'      },
        gold   = { usdDonation = 30.00, label = 'Cattle Baron' },
        vip    = { usdDonation = 50.00, label = 'Tycoon'       },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 23 — COMMODITY VALUE & PRICE FLUCTUATION ████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.PriceFluctuation = {
    enabled = true,

    -- Recalculation schedule
    schedule = {
        interval       = 3600,   -- Recalculate prices every hour (seconds)
        volatilityBase = 0.05,   -- Base volatility (5%)
        trendDuration  = 86400,  -- Trend lasts up to 24 hours
    },

    -- Event-driven price shocks
    shocks = {
        gold_discovery  = { commodity = 'gold_ore',   change = 0.25, probability = 0.02 },
        mine_collapse   = { commodity = 'coal',       change = -0.20, probability = 0.01 },
        crop_failure    = { commodity = 'wheat',      change = 0.30, probability = 0.02 },
        cattle_plague   = { commodity = 'cattle',     change = -0.40, probability = 0.01 },
        silver_strike   = { commodity = 'silver_ore', change = 0.20, probability = 0.02 },
    },

    -- Seasonal modifiers
    seasons = {
        spring = { farming = 1.20, furs = 0.80  },
        summer = { farming = 1.10, mining = 1.10 },
        autumn = { farming = 1.30, trade  = 1.15 },
        winter = { furs = 1.50,    fuel   = 1.40 },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 24 — ECONOMIC INFLUENCE OF PLAYER ACTIONS ███████
-- ████████████████████████████████████████████████████████████████████████████████

Config.PlayerEconomicImpact = {
    enabled = true,

    -- Large transactions affect market prices
    largeTransactionImpact = {
        threshold        = 1000.00,  -- Transactions over $1,000 affect prices
        priceImpactRate  = 0.001,    -- 0.1% price move per $1,000 traded
    },

    -- Mass mining depletes nodes faster
    resourceDepletion = {
        enabled          = true,
        depletionRate    = 0.01,     -- 1% depletion per mining action
        regenerationRate = 0.001,    -- 0.1% regeneration per minute
    },

    -- Player-driven events
    playerEvents = {
        bankRobbery     = { economicShock = true, inflationImpact = 0.05 },
        massHarvest     = { priceDepression = 0.10, duration = 3600     },
        tradeCaravan    = { marketStimulus = 0.05, duration = 7200       },
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ SYSTEM 25 — COMPLETE ECONOMIC DATA FLOW ████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.DataFlow = {
    -- Database settings
    database = {
        saveInterval       = 300,    -- Save economic data every 5 minutes
        backupInterval     = 86400,  -- Daily backup
        retentionDays      = 90,     -- Keep logs for 90 days
    },

    -- Server events for economic triggers
    serverEvents = {
        onPlayerJoin       = true,
        onPlayerLeave      = true,
        onTransactionComplete = true,
        onMarketUpdate     = true,
        onPriceShock       = true,
    },

    -- Analytics
    analytics = {
        enabled         = true,
        gdpTracking     = true,   -- Track server-wide GDP
        giniCoefficient = true,   -- Track wealth inequality
        inflationIndex  = true,   -- Track price index
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ PERFORMANCE & DEBUG ███████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Performance = {
    updateInterval   = 1000,   -- Client update loop interval (ms)
    cacheEnabled     = true,   -- Cache price lookups
    cacheExpiry      = 60,     -- Cache TTL in seconds
    cleanupInterval  = 300000, -- Cleanup old data every 5 minutes (ms)
    maxDbQueriesPerTick = 5,   -- Rate-limit database queries
}

Config.Debug = false -- Enable verbose debug output

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ END OF CONFIGURATION ██████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Startup banner (server + client)
CreateThread(function()
    Wait(1000)
    print([[

        ═══════════════════════════════════════════════════════════════════════════════

            ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
            ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
            ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
            ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
            ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
            ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

            ███████╗ ██████╗ ██████╗ ███╗   ██╗ ██████╗ ███╗   ███╗██╗   ██╗
            ██╔════╝██╔════╝██╔═══██╗████╗  ██║██╔═══██╗████╗ ████║╚██╗ ██╔╝
            █████╗  ██║     ██║   ██║██╔██╗ ██║██║   ██║██╔████╔██║ ╚████╔╝
            ██╔══╝  ██║     ██║   ██║██║╚██╗██║██║   ██║██║╚██╔╝██║  ╚██╔╝
            ███████╗╚██████╗╚██████╔╝██║ ╚████║╚██████╔╝██║ ╚═╝ ██║   ██║
            ╚══════╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝ ╚═════╝ ╚═╝     ╚═╝   ╚═╝

        ═══════════════════════════════════════════════════════════════════════════════
        🐺 LXR ECONOMY SYSTEM — SUCCESSFULLY LOADED
        ═══════════════════════════════════════════════════════════════════════════════

        Version:     1.0.0
        Server:      The Land of Wolves 🐺
        Framework:   Auto-detect enabled
        Systems:     25 economic subsystems active

        ═══════════════════════════════════════════════════════════════════════════════

        Developer:   iBoss21 / The Lux Empire
        Website:     https://www.wolves.land
        Discord:     https://discord.gg/CrKcWdfd3A

        ═══════════════════════════════════════════════════════════════════════════════

    ]])
end)
