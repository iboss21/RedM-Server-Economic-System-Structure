# 🐺 LXR Economy System — The Land of Wolves

```
    ██╗     ██╗  ██╗██████╗        ██████╗ ██████╗ ██████╗ ███████╗
    ██║     ╚██╗██╔╝██╔══██╗      ██╔════╝██╔═══██╗██╔══██╗██╔════╝
    ██║      ╚███╔╝ ██████╔╝█████╗██║     ██║   ██║██████╔╝█████╗
    ██║      ██╔██╗ ██╔══██╗╚════╝██║     ██║   ██║██╔══██╗██╔══╝
    ███████╗██╔╝ ██╗██║  ██║      ╚██████╗╚██████╔╝██║  ██║███████╗
    ╚══════╝╚═╝  ╚═╝╚═╝  ╚═╝       ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝
```

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Framework](https://img.shields.io/badge/framework-LXR--Core%20%7C%20RSG--Core%20%7C%20VORP-orange)
![Server](https://img.shields.io/badge/server-wolves.land-darkred)

> **🐺 The Land of Wolves** — Georgian RP 🇬🇪 | მგლების მიწა - რჩეულთა ადგილი!  
> *ისტორია ცოცხლდება აქ! (History Lives Here!)*

A production-grade, 25-component economic framework for RedM servers built to the **wolves.land / LXR codebase standard**.  
Covers USD currency, precious metals, banking, mining, trading, property, government, crafting, stock markets, insurance, and more — with full multi-framework support.

---

```
═══════════════════════════════════════════════════════════════════════════════
SERVER INFORMATION
═══════════════════════════════════════════════════════════════════════════════

Server:      The Land of Wolves 🐺
Tagline:     Georgian RP 🇬🇪 | მგლების მიწა - რჩეულთა ადგილი!
Type:        Serious Hardcore Roleplay
Access:      Discord & Whitelisted

Developer:   iBoss21 / The Lux Empire
Website:     https://www.wolves.land
Discord:     https://discord.gg/CrKcWdfd3A
GitHub:      https://github.com/iBoss21
Store:       https://theluxempire.tebex.io

═══════════════════════════════════════════════════════════════════════════════
```

## ✨ Features

### Framework Support (Multi-Framework)
| Framework | Status |
|-----------|--------|
| **LXR-Core** | ✅ Primary |
| **RSG-Core** | ✅ Primary |
| **VORP Core** | ✅ Supported |
| RedEM:RP | ⚡ Optional |
| QBR-Core | ⚡ Optional |
| QR-Core | ⚡ Optional |
| Standalone | 🔄 Fallback |

### Currency System
- USD as primary currency with denominations from cents to $100 bills
- Bank drafts for large transactions ($500+)
- Gold standard valuation with dynamic market pricing
- Silver, platinum, and gemstone alternative stores of value

### Mining System
- Prospecting with varied detection methods
- Multiple mining techniques (panning, surface mining, deep mining)
- Claim staking and registration
- Resource processing and refinement
- Equipment progression from basic tools to industrial rigs

### Banking
- Multiple account types (checking, savings, investment)
- Loans for personal, business, and property purposes
- Wire transfers and bank drafts for remote payments
- Robbery and security mechanics with insurance options

### Property & Business
- Land ownership with varied plot sizes and locations
- Business operations with startup costs, daily profits, and upgrades
- Real estate market with property value growth
- Regional specialization and economic advantages

### Government Structure
- Federal, regional, and local government levels
- Taxation system (income, property, luxury, import/export)
- Law enforcement and court systems
- Citizenship and business documentation

### Regional Economics
- Five distinct regions with specialized resources and industries:
  - New Hanover: Agriculture and timber
  - Lemoyne: Fishing, herbs, and trade
  - West Elizabeth: Cattle, wool, and metals
  - Ambarino: Mining and furs
  - New Austin: Minerals and desert resources
- Regional interdependence and trade networks
- Area-specific pricing and taxation

## 🧩 System Components

The system consists of 25 interconnected economic components:

1. Core Currency Structure
2. USD & Commodity Value System
3. Advanced Banking System
4. Regional Economic Specialization & Pricing
5. Mining & Resource Extraction System
6. Advanced Trading System
7. Property & Investment System
8. Government & Taxation System
9. Banking Security & Crime System
10. Currency & Commodity Flow Visualization
11. Gold & Silver Mining Process
12. Complete Mineral Resource System
13. Advanced Crafting & Manufacturing System
14. Business Operations & Revenue System
15. Economic Inflation & Deflation Control System
16. Complex Player Skill & Economic Progression System
17. Insurance & Risk Management System
18. Advanced Stock Market & Investment System
19. International Trade & Currency Exchange System
20. Legal & Contract System
21. Regional Economic Interdependence
22. Monetization & Premium Currency Integration
23. Commodity Value & Price Fluctuation System
24. Economic Influence of Player Actions
25. Complete Economic Data Flow & Server Integration

## 📋 Resource Structure

```
lxr-economy/
├── client/
│   └── main.lua            # Client-side interactions, HUD, menus
├── server/
│   └── main.lua            # Server-side handlers, price engine, persistence
├── shared/
│   ├── framework.lua       # Multi-framework auto-detection & bridge
│   └── locale.lua          # English & Georgian localisation strings
├── charts/                 # ASCII design charts for all 25 subsystems
├── config.lua              # Master configuration (all 25 systems)
├── fxmanifest.lua          # FiveM/RedM resource manifest
└── README.md               # This file
```

## 🔧 Installation

1. Clone this repository into your server resources directory and **rename the folder** to `lxr-economy`
```bash
git clone https://github.com/iboss21/RedM-Server-Economic-System-Structure.git lxr-economy
```

2. Open `config.lua` and set your framework (or leave as `'auto'` for auto-detection):
```lua
Config.Framework = 'auto' -- or 'lxr-core', 'rsg-core', 'vorp_core', etc.
```

3. Adjust starting cash, tax rates, commodity prices, and any other values in `config.lua`

4. Add the resource to your `server.cfg`
```
ensure lxr-economy
```

5. Start your server — the boot banner confirms successful load

## 📚 Documentation

Detailed documentation for each system component is available in the `docs/` directory:

- [Banking System](docs/banking.md)
- [Mining System](docs/mining.md)
- [Property System](docs/property.md)
- [Government System](docs/government.md)
- [Complete API Reference](docs/api.md)

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE.md) file for details.

## 📞 Contact

**iBoss21 / The Lux Empire**

| | |
|---|---|
| 🌐 Website | [wolves.land](https://www.wolves.land) |
| 💬 Discord | [discord.gg/CrKcWdfd3A](https://discord.gg/CrKcWdfd3A) |
| 🐙 GitHub | [@iboss21](https://github.com/iboss21) |
| 🛒 Store | [theluxempire.tebex.io](https://theluxempire.tebex.io) |

Project Link: [https://github.com/iboss21/RedM-Server-Economic-System-Structure](https://github.com/iboss21/RedM-Server-Economic-System-Structure)

---

<p align="center">
  🐺 <strong>wolves.land</strong> — The Land of Wolves<br>
  <em>© 2026 iBoss21 / The Lux Empire | All Rights Reserved</em>
</p>
