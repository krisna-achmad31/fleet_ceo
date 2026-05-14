/// ============================================================
/// DOMAIN ENTITIES — FleetCore Executive (CEO/CTO Dashboard)
/// ============================================================
/// Business intelligence entities for executive decision-making.
/// Four strategic pillars: Financial, Operational, Maintenance, Safety.

// ══════════════════════════════════════════════
//  NORTH STAR KPIs (Top-level executive metrics)
// ══════════════════════════════════════════════
class NorthStarKpis {
  final double costPerKm;         // Rp/km — primary financial health indicator
  final double costPerKmTrend;    // % change vs last month
  final double fleetUtilization;  // % of active operating hours
  final double utilizationTrend;
  final double unplannedDowntime; // % of total time
  final double downtimeTrend;
  final double pmCompliance;      // % of scheduled PM completed on time
  final double pmComplianceTrend;

  const NorthStarKpis({
    this.costPerKm = 0, this.costPerKmTrend = 0,
    this.fleetUtilization = 0, this.utilizationTrend = 0,
    this.unplannedDowntime = 0, this.downtimeTrend = 0,
    this.pmCompliance = 0, this.pmComplianceTrend = 0,
  });
}

// ══════════════════════════════════════════════
//  FINANCIAL OVERVIEW
// ══════════════════════════════════════════════
class FinancialOverview {
  final double totalRevenue;
  final double totalCost;
  final double netProfit;
  final double profitMargin;
  final double fuelSpend;
  final double maintenanceSpend;
  final double insuranceSpend;
  final double driverCostSpend;
  final List<MonthlyFinancial> monthlyTrend;

  const FinancialOverview({
    this.totalRevenue = 0, this.totalCost = 0,
    this.netProfit = 0, this.profitMargin = 0,
    this.fuelSpend = 0, this.maintenanceSpend = 0,
    this.insuranceSpend = 0, this.driverCostSpend = 0,
    this.monthlyTrend = const [],
  });
}

class MonthlyFinancial {
  final String month;
  final double revenue;
  final double cost;
  final double profit;

  const MonthlyFinancial({
    required this.month,
    this.revenue = 0, this.cost = 0, this.profit = 0,
  });
}

// ══════════════════════════════════════════════
//  FLEET STATUS SUMMARY
// ══════════════════════════════════════════════
class FleetStatusSummary {
  final int totalTrucks;
  final int moving;
  final int idle;
  final int maintenance;
  final int alert;
  final int offline;
  final double avgHealthScore;

  const FleetStatusSummary({
    this.totalTrucks = 0, this.moving = 0, this.idle = 0,
    this.maintenance = 0, this.alert = 0, this.offline = 0,
    this.avgHealthScore = 0,
  });

  int get active => moving + idle;
  double get activeRate => totalTrucks > 0 ? active / totalTrucks : 0;
}

// ══════════════════════════════════════════════
//  DRIVER RANKING
// ══════════════════════════════════════════════
class DriverRanking {
  final String id;
  final String name;
  final String truckPlate;
  final double safetyScore;
  final double fuelScore;
  final double complianceScore;
  final double overallScore;
  final int tripsCompleted;
  final double totalKm;

  const DriverRanking({
    required this.id, required this.name, required this.truckPlate,
    this.safetyScore = 0, this.fuelScore = 0,
    this.complianceScore = 0, this.overallScore = 0,
    this.tripsCompleted = 0, this.totalKm = 0,
  });
}

// ══════════════════════════════════════════════
//  TRUCK ASSET
// ══════════════════════════════════════════════
class TruckAsset {
  final String plate;
  final String model;
  final int year;
  final double healthScore;
  final double costPerKm;
  final double fuelEfficiency; // km/L
  final double odometer;
  final int daysUntilService;
  final String status; // active, maintenance, alert

  const TruckAsset({
    required this.plate, required this.model, this.year = 2022,
    this.healthScore = 0, this.costPerKm = 0,
    this.fuelEfficiency = 0, this.odometer = 0,
    this.daysUntilService = 0, this.status = 'active',
  });
}

// ══════════════════════════════════════════════
//  AI INSIGHT (Executive-level)
// ══════════════════════════════════════════════
enum InsightCategory { financial, operational, maintenance, safety, strategic }
enum InsightImpact { high, medium, low }

class AiInsight {
  final String id;
  final InsightCategory category;
  final InsightImpact impact;
  final String title;
  final String summary;
  final String recommendation;
  final double? potentialSavings; // Rp
  final DateTime timestamp;
  final bool isRead;

  const AiInsight({
    required this.id, required this.category, required this.impact,
    required this.title, required this.summary,
    required this.recommendation, this.potentialSavings,
    required this.timestamp, this.isRead = false,
  });
}

// ══════════════════════════════════════════════
//  FUEL ANALYTICS
// ══════════════════════════════════════════════
class FuelAnalytics {
  final double totalLiters;
  final double totalCostRp;
  final double avgEconomy; // km/L
  final double economyTrend; // % vs last period
  final double idleWasteLiters;
  final List<FuelByRoute> byRoute;

  const FuelAnalytics({
    this.totalLiters = 0, this.totalCostRp = 0,
    this.avgEconomy = 0, this.economyTrend = 0,
    this.idleWasteLiters = 0, this.byRoute = const [],
  });
}

class FuelByRoute {
  final String route;
  final double liters;
  final double economy;

  const FuelByRoute({required this.route, this.liters = 0, this.economy = 0});
}

// ══════════════════════════════════════════════
//  COMPLIANCE SUMMARY
// ══════════════════════════════════════════════
class ComplianceSummary {
  final int totalViolations;
  final int hoursViolations;
  final int speedViolations;
  final int maintenanceOverdue;
  final double complianceScore; // 0-100
  final String riskLevel; // low, moderate, high, critical

  const ComplianceSummary({
    this.totalViolations = 0, this.hoursViolations = 0,
    this.speedViolations = 0, this.maintenanceOverdue = 0,
    this.complianceScore = 0, this.riskLevel = 'low',
  });
}
