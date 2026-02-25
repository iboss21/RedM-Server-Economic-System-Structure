--[[
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝

    🐺 LXR Core - Economic System | shared/locale.lua
    Localisation strings for all in-game economy notifications.

    ═══════════════════════════════════════════════════════════════════════════════
    © 2026 iBoss21 / The Lux Empire | wolves.land | All Rights Reserved
    ═══════════════════════════════════════════════════════════════════════════════
]]

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ LOCALE STRINGS ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

Config.Locale = {

    -- ─── English ───────────────────────────────────────────────────────────────
    en = {
        -- General
        no_permission        = 'You do not have permission to do that.',
        action_failed        = 'Action failed. Please try again.',
        action_success       = 'Action completed successfully.',
        distance_too_far     = 'You are too far away.',

        -- Currency
        currency_received    = 'You received $%s.',
        currency_lost        = 'You lost $%s.',
        insufficient_funds   = 'Insufficient funds. You need $%s.',
        balance              = 'Your balance: $%s',

        -- Banking
        bank_deposit         = 'Deposited $%s into your %s account.',
        bank_withdraw        = 'Withdrew $%s from your %s account.',
        bank_transfer        = 'Transferred $%s to %s (Fee: $%s).',
        bank_draft_issued    = 'Bank draft issued for $%s (Fee: $%s).',
        loan_approved        = 'Loan approved: $%s at %s%% interest.',
        loan_denied          = 'Loan denied: insufficient credit history.',
        loan_repaid          = 'Loan of $%s fully repaid.',

        -- Mining
        mining_started       = 'You begin mining...',
        mining_success       = 'You extracted %s x %s.',
        mining_failed        = 'You found nothing this time.',
        mining_cooldown      = 'This deposit is exhausted. Come back later.',
        claim_staked         = 'Mining claim staked for $%s.',
        claim_expired        = 'Your mining claim has expired.',

        -- Trading
        trade_listed         = 'Listed %s x %s for $%s.',
        trade_sold           = 'Your listing sold for $%s (Fee: $%s).',
        trade_purchased      = 'You purchased %s x %s for $%s.',
        market_closed        = 'The market is currently closed.',

        -- Property
        property_purchased   = 'You purchased %s for $%s.',
        property_sold        = 'You sold %s for $%s.',
        business_opened      = '%s opened. Daily profit expected: $%s–$%s.',
        business_upgraded    = '%s upgraded to level %s.',
        business_closed      = '%s has been closed.',

        -- Government / taxes
        tax_collected        = 'Tax collected: $%s (%s tax).',
        fine_issued          = 'You were fined $%s for: %s.',
        license_purchased    = '%s license purchased for $%s.',
        license_expired      = 'Your %s license has expired.',
        wanted_issued        = 'You are now wanted. Bounty: $%s.',
        arrested             = 'You have been arrested. Jail time: %s minutes.',

        -- Crafting
        craft_started        = 'Crafting %s...',
        craft_success        = 'You crafted %s x %s (Value: $%s).',
        craft_failed         = 'Crafting failed. Check your materials.',
        craft_no_materials   = 'You are missing: %s.',

        -- Stock Market
        stock_bought         = 'Bought %s shares of %s at $%s each.',
        stock_sold           = 'Sold %s shares of %s at $%s each.',
        stock_market_closed  = 'The stock market is closed right now.',
        stock_crash          = '⚠️ Market crash! Prices have dropped significantly.',

        -- Insurance
        insurance_purchased  = '%s insurance purchased. Premium: $%s/month.',
        insurance_claim      = 'Insurance claim filed. Processing time: 24 hours.',
        insurance_paid       = 'Insurance payout of $%s received.',

        -- Skills
        skill_levelup        = '🎯 %s skill increased to level %s!',
        skill_prestige       = '⭐ %s skill prestige unlocked! Bonus: +10%%.',
    },

    -- ─── Georgian / ქართული ────────────────────────────────────────────────────
    ge = {
        -- General
        no_permission        = 'თქვენ არ გაქვთ ამის ნებართვა.',
        action_failed        = 'მოქმედება ვერ შესრულდა. სცადეთ ხელახლა.',
        action_success       = 'მოქმედება წარმატებით შესრულდა.',
        distance_too_far     = 'ძალიან შორს ხართ.',

        -- Currency
        currency_received    = 'მიღებულია $%s.',
        currency_lost        = 'დაკარგეთ $%s.',
        insufficient_funds   = 'არასაკმარისი თანხა. გჭირდება $%s.',
        balance              = 'თქვენი ბალანსი: $%s',

        -- Banking
        bank_deposit         = 'შეტანილია $%s %s ანგარიშზე.',
        bank_withdraw        = 'გამოტანილია $%s %s ანგარიშიდან.',
        bank_transfer        = 'გადარიცხულია $%s %s-ს (საკომისიო: $%s).',
        bank_draft_issued    = 'ბანკის ორდერი გაიცა $%s-ზე (საკომისიო: $%s).',
        loan_approved        = 'სესხი დამტკიცებულია: $%s, %s%% განაკვეთით.',
        loan_denied          = 'სესხი უარყოფილია: კრედიტის ისტორია არასაკმარისია.',
        loan_repaid          = '$%s-ის სესხი სრულად დაფარულია.',

        -- Mining
        mining_started       = 'დაიწყეთ მოპოვება...',
        mining_success       = 'მოიპოვეთ %s x %s.',
        mining_failed        = 'ამჯერად ვერაფერი ვერ იპოვეთ.',
        mining_cooldown      = 'საბადო ამოწურულია. მოგვიანებით დაბრუნდით.',
        claim_staked         = 'სამთო კონცესია $%s-ად დარეგისტრირდა.',
        claim_expired        = 'თქვენი სამთო კონცესია ვადაგასულია.',

        -- Trading
        trade_listed         = 'განთავსებულია %s x %s, $%s-ად.',
        trade_sold           = 'თქვენი განცხადება გაიყიდა $%s-ად (საკომისიო: $%s).',
        trade_purchased      = 'შეიძინეთ %s x %s $%s-ად.',
        market_closed        = 'ბაზარი ამჟამად დახურულია.',

        -- Property
        property_purchased   = 'შეიძინეთ %s $%s-ად.',
        property_sold        = 'გაყიდეთ %s $%s-ად.',
        business_opened      = '%s გაიხსნა. მოსალოდნელი დღიური მოგება: $%s–$%s.',
        business_upgraded    = '%s განახლდა %s დონეზე.',
        business_closed      = '%s დაიხურა.',

        -- Government / taxes
        tax_collected        = 'გადახდილია გადასახადი: $%s (%s).',
        fine_issued          = 'დაჯარიმდით $%s-ად: %s.',
        license_purchased    = '%s ლიცენზია შეიძინა $%s-ად.',
        license_expired      = 'თქვენი %s ლიცენზიის ვადა გასულია.',
        wanted_issued        = 'ძებნაში ხართ. ჯილდო: $%s.',
        arrested             = 'დაპატიმრებულხართ. პატიმრობა: %s წუთი.',

        -- Crafting
        craft_started        = 'ამზადებთ %s-ს...',
        craft_success        = 'დაამზადეთ %s x %s (ღირებულება: $%s).',
        craft_failed         = 'დამზადება ვერ მოხერხდა. შეამოწმეთ მასალები.',
        craft_no_materials   = 'გჭირდება: %s.',

        -- Stock Market
        stock_bought         = 'შეიძინეთ %s აქცია %s-ის, $%s-ად თითოეული.',
        stock_sold           = 'გაყიდეთ %s აქცია %s-ის, $%s-ად თითოეული.',
        stock_market_closed  = 'საფონდო ბირჟა ახლა დახურულია.',
        stock_crash          = '⚠️ ბაზარი დაეცა! ფასები მნიშვნელოვნად შემცირდა.',

        -- Insurance
        insurance_purchased  = '%s დაზღვევა შეიძინა. პრემია: $%s/თვე.',
        insurance_claim      = 'სადაზღვევო განაცხადი შეტანილია. დამუშავება: 24 საათი.',
        insurance_paid       = 'მიღებულია სადაზღვევო გადახდა $%s.',

        -- Skills
        skill_levelup        = '🎯 %s უნარი ამაღლდა %s დონემდე!',
        skill_prestige       = '⭐ %s უნარის პრესტიჟი განბლოკილია! ბონუსი: +10%%.',
    },
}

-- ████████████████████████████████████████████████████████████████████████████████
-- ████████████████████████ LOCALE HELPER ████████████████████████████████████████
-- ████████████████████████████████████████████████████████████████████████████████

-- Returns a formatted locale string for the configured language.
-- Falls back to English if the key does not exist in the selected language.
function LXR_T(key, ...)
    local lang    = Config.Lang or 'en'
    local strings = Config.Locale[lang] or Config.Locale['en']
    local str     = strings[key] or Config.Locale['en'][key] or key
    if select('#', ...) > 0 then
        return string.format(str, ...)
    end
    return str
end
