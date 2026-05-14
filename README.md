# FleetCore Executive — CEO/CTO Fleet Intelligence Dashboard

> **App 2 of 3** in the FleetCore AIoT ecosystem.
> A mobile-first executive dashboard that transforms raw fleet telemetry into actionable business intelligence.

## 🎯 What This App Does

FleetCore Executive gives fleet owners, CEOs, and CTOs a single-scroll morning briefing that answers:
- **Are we making money?** → Revenue, margin, cost breakdown
- **Are our trucks working?** → Utilization, downtime, health scores
- **Where are we bleeding?** → AI-identified savings opportunities
- **Who's performing?** → Driver leaderboard with composite scoring

## 🏗 Architecture

```
Clean Architecture + BLoC (Pure Dart, no flutter_bloc)
├── lib/
│   ├── core/
│   │   ├── theme/          # Shared "Midnight Command Center" design system
│   │   │   ├── app_colors.dart      # Single source of truth across 3 apps
│   │   │   ├── app_typography.dart   # Exo 2 + IBM Plex Sans + Mono
│   │   │   └── app_theme.dart
│   │   └── widgets/
│   │       └── exec_widgets.dart     # ExecKpiCard, TrendBadge, GlowCard, etc.
│   ├── features/
│   │   └── overview/
│   │       ├── domain/entities/
│   │       │   └── executive_entities.dart  # 10 data classes
│   │       ├── data/datasources/
│   │       │   └── mock_executive_datasource.dart
│   │       └── presentation/
│   │           ├── bloc/exec_bloc.dart
│   │           ├── pages/exec_main_page.dart
│   │           └── widgets/
│   │               ├── overview_tab.dart      # North star KPIs + financial snapshot
│   │               ├── analytics_tab.dart     # Charts, fuel, driver rankings
│   │               ├── fleet_tab.dart         # Truck asset management
│   │               └── ai_insights_tab.dart   # AI recommendations
│   └── main.dart
```

## 📊 Four Tabs

### 1. Overview (Morning Briefing)
- **4 North Star KPIs**: Cost/km, fleet utilization, unplanned downtime, PM compliance
- Financial snapshot with revenue/cost/profit and cost breakdown bars
- Fleet status circles (moving/idle/maintenance/alert)
- Top AI insight card with savings badge

### 2. Analytics (Deep Dive)
- Revenue & profit bar chart (fl_chart)
- Fuel intelligence: avg economy, idle waste, fuel-by-route breakdown
- Driver leaderboard with composite scores (safety 🛡️ / fuel ⛽ / compliance ✓)
- Compliance overview with risk level indicator

### 3. Fleet (Asset Management)
- Fleet health overview with avg health and active rate
- Individual truck cards: health circle, cost/km, economy, service countdown
- Color-coded status (active/alert/maintenance)
- Overdue service alerts highlighted in red

### 4. AI Insights (Actionable Intelligence)
- Total potential savings header with gradient card
- Category filter chips (financial/operational/maintenance/safety/strategic)
- Detailed insight cards with:
  - Category + impact badges
  - Problem summary
  - Recommendation box with lightbulb icon
  - Potential savings badge

## 💡 Design Decisions

### KPI Hierarchy (Industry Best Practice 2026)
Following the "tiered dashboard" approach: 4 north star KPIs visible at a glance,
backed by drill-down tabs. This prevents "dashboard fatigue" where 40+ metrics
with equal visual weight cause managers to stop looking at reports entirely.

### Four Strategic Pillars
Every fleet KPI maps to one of: Financial, Operational, Maintenance, Safety.
A balanced dashboard covers all four — because they interact (poor maintenance
drives up fuel costs; low utilization masks high cost-per-mile).

### AI-First Insights
Not just threshold alerts but actionable recommendations with quantified savings.
Each insight includes what to do, not just what happened.

## 🔗 Connected to FleetCore Ecosystem

```
ESP32 + SIM800L (IoT Gateway)
    │ MQTT
    ▼
Firebase RTDB
    │
    ├── FleetCore NOC (Desktop) — Ops center
    ├── FleetCore Executive (Mobile) — THIS APP
    └── FleetCore Driver (Truck) — Driver companion
```

## 🚀 Getting Started

```bash
flutter pub get
flutter run
```

## 📦 Dependencies

- **fl_chart** — Revenue/profit bar charts
- **google_fonts** — Exo 2, IBM Plex Sans, IBM Plex Mono
- **intl** — Indonesian Rupiah formatting (id_ID locale)

## 📐 Mock Data Profile

- **Company**: PT Nusantara Logistik (12 trucks, trans-Java routes)
- **Revenue**: Rp 2.85B / period, 25% profit margin
- **Routes**: Surabaya↔Jakarta, Jakarta↔Semarang, Surabaya↔Bali, Jakarta↔Bandung
- **Trucks**: Volvo FH16, Volvo FH, Volvo FM, Scania R500, MAN TGX, DAF XF
- **Drivers**: 6 ranked drivers with composite safety/fuel/compliance scoring
- **AI Insights**: 5 pre-generated with Rp 311.8M total identified savings

---

**Built by [Krisna]** — Senior Mobile Engineer & Mobile Architect
Part of the FleetCore AIoT portfolio showcasing Clean Architecture, BLoC state management,
IoT/BLE integration, and AI-augmented fleet operations.
