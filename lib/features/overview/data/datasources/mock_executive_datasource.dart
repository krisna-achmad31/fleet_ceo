import '../../domain/entities/executive_entities.dart';

/// ============================================================
/// MOCK EXECUTIVE DATA — Realistic Indonesian fleet company
/// ============================================================
/// Company: "PT Nusantara Logistik" — 12 trucks, trans-Java routes
class MockExecutiveDataSource {
  static NorthStarKpis northStarKpis() => const NorthStarKpis(
    costPerKm: 4850,          // Rp 4,850/km
    costPerKmTrend: -3.2,     // improving 3.2% vs last month
    fleetUtilization: 78.5,   // 78.5%
    utilizationTrend: 2.1,    // up 2.1%
    unplannedDowntime: 6.8,   // 6.8%
    downtimeTrend: -1.5,      // improving
    pmCompliance: 91.3,       // 91.3%
    pmComplianceTrend: 4.2,   // up 4.2%
  );

  static FinancialOverview financials() => const FinancialOverview(
    totalRevenue: 2850000000,     // Rp 2.85B
    totalCost: 2137500000,        // Rp 2.14B
    netProfit: 712500000,         // Rp 712.5M
    profitMargin: 25.0,
    fuelSpend: 855000000,         // 40% of cost
    maintenanceSpend: 427500000,  // 20%
    insuranceSpend: 213750000,    // 10%
    driverCostSpend: 641250000,   // 30%
    monthlyTrend: [
      MonthlyFinancial(month: 'Jan', revenue: 420, cost: 340, profit: 80),
      MonthlyFinancial(month: 'Feb', revenue: 445, cost: 335, profit: 110),
      MonthlyFinancial(month: 'Mar', revenue: 480, cost: 350, profit: 130),
      MonthlyFinancial(month: 'Apr', revenue: 465, cost: 360, profit: 105),
      MonthlyFinancial(month: 'Mei', revenue: 510, cost: 345, profit: 165),
      MonthlyFinancial(month: 'Jun', revenue: 530, cost: 355, profit: 175),
    ],
  );

  static FleetStatusSummary fleetStatus() => const FleetStatusSummary(
    totalTrucks: 12,
    moving: 6,
    idle: 2,
    maintenance: 2,
    alert: 1,
    offline: 1,
    avgHealthScore: 82.0,
  );

  static List<DriverRanking> driverRankings() => const [
    DriverRanking(id: 'D01', name: 'Ahmad Supardi', truckPlate: 'AG 1234 XY',
        safetyScore: 92, fuelScore: 88, complianceScore: 95, overallScore: 91.7,
        tripsCompleted: 48, totalKm: 37440),
    DriverRanking(id: 'D02', name: 'Dedi Kurniawan', truckPlate: 'W 3456 EF',
        safetyScore: 89, fuelScore: 91, complianceScore: 88, overallScore: 89.3,
        tripsCompleted: 45, totalKm: 35100),
    DriverRanking(id: 'D03', name: 'Fajar Nugroho', truckPlate: 'L 2345 LI',
        safetyScore: 85, fuelScore: 82, complianceScore: 92, overallScore: 86.3,
        tripsCompleted: 42, totalKm: 32760),
    DriverRanking(id: 'D04', name: 'Budi Hartono', truckPlate: 'L 5678 AB',
        safetyScore: 88, fuelScore: 78, complianceScore: 90, overallScore: 85.3,
        tripsCompleted: 38, totalKm: 29640),
    DriverRanking(id: 'D05', name: 'Gunawan Setiawan', truckPlate: 'S 6789 KL',
        safetyScore: 82, fuelScore: 85, complianceScore: 82, overallScore: 83.0,
        tripsCompleted: 44, totalKm: 34320),
    DriverRanking(id: 'D06', name: 'Eko Prasetyo', truckPlate: 'AG 7890 GH',
        safetyScore: 78, fuelScore: 75, complianceScore: 80, overallScore: 77.7,
        tripsCompleted: 35, totalKm: 27300),
  ];

  static List<TruckAsset> truckAssets() => const [
    TruckAsset(plate: 'AG 1234 XY', model: 'Volvo FH16', year: 2023,
        healthScore: 82, costPerKm: 4200, fuelEfficiency: 3.1,
        odometer: 234560, daysUntilService: 12, status: 'active'),
    TruckAsset(plate: 'L 5678 AB', model: 'Volvo FM', year: 2022,
        healthScore: 65, costPerKm: 5100, fuelEfficiency: 2.8,
        odometer: 312400, daysUntilService: 3, status: 'alert'),
    TruckAsset(plate: 'N 9012 CD', model: 'Scania R500', year: 2021,
        healthScore: 45, costPerKm: 6200, fuelEfficiency: 2.5,
        odometer: 456780, daysUntilService: -5, status: 'maintenance'),
    TruckAsset(plate: 'W 3456 EF', model: 'Volvo FH', year: 2023,
        healthScore: 88, costPerKm: 3900, fuelEfficiency: 3.3,
        odometer: 189300, daysUntilService: 28, status: 'active'),
    TruckAsset(plate: 'S 6789 KL', model: 'MAN TGX', year: 2022,
        healthScore: 72, costPerKm: 4800, fuelEfficiency: 2.9,
        odometer: 278900, daysUntilService: 8, status: 'active'),
    TruckAsset(plate: 'AG 0123 MN', model: 'DAF XF', year: 2020,
        healthScore: 38, costPerKm: 7100, fuelEfficiency: 2.3,
        odometer: 521300, daysUntilService: -12, status: 'maintenance'),
  ];

  static FuelAnalytics fuelAnalytics() => const FuelAnalytics(
    totalLiters: 68500,
    totalCostRp: 855000000,
    avgEconomy: 2.95,
    economyTrend: 2.8,
    idleWasteLiters: 3425,
    byRoute: [
      FuelByRoute(route: 'Surabaya → Jakarta', liters: 28500, economy: 3.1),
      FuelByRoute(route: 'Jakarta → Semarang', liters: 15200, economy: 3.0),
      FuelByRoute(route: 'Surabaya → Bali', liters: 12800, economy: 2.7),
      FuelByRoute(route: 'Jakarta → Bandung', liters: 6500, economy: 3.4),
      FuelByRoute(route: 'Other routes', liters: 5500, economy: 2.6),
    ],
  );

  static ComplianceSummary compliance() => const ComplianceSummary(
    totalViolations: 8,
    hoursViolations: 3,
    speedViolations: 4,
    maintenanceOverdue: 1,
    complianceScore: 87.5,
    riskLevel: 'moderate',
  );

  static List<AiInsight> aiInsights() => [
    AiInsight(
      id: 'INS_001', category: InsightCategory.financial,
      impact: InsightImpact.high,
      title: 'AG 0123 MN replacement recommended',
      summary: 'DAF XF (2020) cost per km Rp 7,100 — 46% above fleet average. '
          'MTBF declining. 3 unplanned breakdowns in 60 days.',
      recommendation: 'Replace within Q3. TCO analysis shows break-even at month 8 '
          'with a new Volvo FM. Estimated annual savings: Rp 156M.',
      potentialSavings: 156000000,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    AiInsight(
      id: 'INS_002', category: InsightCategory.operational,
      impact: InsightImpact.high,
      title: 'Idle waste costing Rp 42.8M/month',
      summary: 'Fleet-wide idle time 12.3% of operating hours. '
          '3,425 liters wasted. Top offenders: L 5678 AB (18%), N 9012 CD (16%).',
      recommendation: 'Implement idle-shutdown policy after 5 min. '
          'Driver coaching for top 3 offenders. Target: 5% idle rate.',
      potentialSavings: 42800000,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    AiInsight(
      id: 'INS_003', category: InsightCategory.maintenance,
      impact: InsightImpact.medium,
      title: 'PM compliance up 4.2% — continue momentum',
      summary: 'Preventive maintenance compliance improved from 87.1% to 91.3% '
          'this month. Correlates with 18% reduction in unplanned downtime.',
      recommendation: 'Target 95% by Q4. Schedule AG 0123 MN and N 9012 CD '
          'overdue services immediately to prevent CSA score impact.',
      potentialSavings: 28000000,
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    AiInsight(
      id: 'INS_004', category: InsightCategory.strategic,
      impact: InsightImpact.medium,
      title: 'Jakarta→Bandung route shows best margin',
      summary: 'Economy 3.4 km/L, shortest turnaround, highest per-km revenue. '
          'Current capacity: 1 truck. Market demand supports 2.',
      recommendation: 'Allocate additional truck to JKT→BDG route. '
          'Projected revenue uplift: Rp 85M/quarter.',
      potentialSavings: 85000000,
      timestamp: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    AiInsight(
      id: 'INS_005', category: InsightCategory.safety,
      impact: InsightImpact.low,
      title: 'Driver Eko Prasetyo needs coaching',
      summary: 'Safety score 78 (fleet avg 85.7). 4 harsh braking events, '
          '2 speeding incidents in 30 days. Compliance score declining.',
      recommendation: 'Schedule 1-on-1 coaching session. Consider pairing '
          'with Ahmad Supardi (score 92) for ride-along training.',
      potentialSavings: null,
      timestamp: DateTime.now().subtract(const Duration(hours: 18)),
    ),
  ];
}
