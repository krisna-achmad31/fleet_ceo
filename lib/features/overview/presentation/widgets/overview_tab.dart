import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/exec_widgets.dart';
import '../../domain/entities/executive_entities.dart';
import '../bloc/exec_bloc.dart';

/// ============================================================
/// OVERVIEW TAB — CEO's morning briefing in one scroll
/// ============================================================
class OverviewTab extends StatelessWidget {
  final ExecState state;
  final ExecBloc bloc;
  const OverviewTab({super.key, required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    final kpis = state.kpis!;
    final fin = state.financials!;
    final fleet = state.fleetStatus!;
    final rpFmt = NumberFormat('#,###', 'id_ID');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        // ─── HEADER ────
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.business, color: AppColors.textOnPrimary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good morning', style: AppTypography.bodySmall.copyWith(fontSize: 11)),
                  Text('PT Nusantara Logistik', style: AppTypography.headlineSmall),
                ],
              ),
            ),
            PeriodSelector(
              selected: state.selectedPeriod,
              onChanged: (p) => bloc.add(TogglePeriodEvent(p)),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // ─── NORTH STAR KPIs (4 pillars) ────
        SectionHeader(title: 'North star KPIs', icon: Icons.star),
        Row(
          children: [
            Expanded(child: ExecKpiCard(
              label: 'Cost/km', value: 'Rp ${rpFmt.format(kpis.costPerKm)}',
              trend: kpis.costPerKmTrend, icon: Icons.attach_money,
              color: AppColors.warning,
            )),
            const SizedBox(width: 10),
            Expanded(child: ExecKpiCard(
              label: 'Utilization', value: '${kpis.fleetUtilization.toStringAsFixed(1)}', unit: '%',
              trend: kpis.utilizationTrend, icon: Icons.speed,
              color: AppColors.primary,
            )),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: ExecKpiCard(
              label: 'Unplanned downtime', value: '${kpis.unplannedDowntime.toStringAsFixed(1)}', unit: '%',
              trend: kpis.downtimeTrend, icon: Icons.warning_amber,
              color: AppColors.error,
            )),
            const SizedBox(width: 10),
            Expanded(child: ExecKpiCard(
              label: 'PM compliance', value: '${kpis.pmCompliance.toStringAsFixed(1)}', unit: '%',
              trend: kpis.pmComplianceTrend, icon: Icons.build_circle,
              color: AppColors.success,
            )),
          ],
        ),
        const SizedBox(height: 16),

        // ─── FINANCIAL SNAPSHOT ────
        SectionHeader(title: 'Financial snapshot', icon: Icons.account_balance,
            color: AppColors.warning),
        GlowCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _finBox('Revenue', 'Rp ${(fin.totalRevenue / 1e9).toStringAsFixed(2)}B',
                      AppColors.primary),
                  _finBox('Cost', 'Rp ${(fin.totalCost / 1e9).toStringAsFixed(2)}B',
                      AppColors.error),
                  _finBox('Profit', 'Rp ${(fin.netProfit / 1e6).toStringAsFixed(0)}M',
                      AppColors.success),
                ],
              ),
              const SizedBox(height: 12),
              // Profit margin bar
              Row(
                children: [
                  Text('Margin', style: AppTypography.labelSmall.copyWith(fontSize: 9)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: fin.profitMargin / 100,
                        backgroundColor: AppColors.surfaceBright,
                        valueColor: const AlwaysStoppedAnimation(AppColors.success),
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${fin.profitMargin.toStringAsFixed(0)}%',
                      style: AppTypography.sensorUnit.copyWith(
                          color: AppColors.success, fontWeight: FontWeight.w700, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 12),
              // Cost breakdown
              _costBar('Fuel (40%)', fin.fuelSpend / fin.totalCost, AppColors.warning),
              const SizedBox(height: 4),
              _costBar('Driver (30%)', fin.driverCostSpend / fin.totalCost, AppColors.secondary),
              const SizedBox(height: 4),
              _costBar('Maintenance (20%)', fin.maintenanceSpend / fin.totalCost, AppColors.error),
              const SizedBox(height: 4),
              _costBar('Insurance (10%)', fin.insuranceSpend / fin.totalCost, AppColors.textTertiary),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ─── FLEET STATUS ────
        SectionHeader(title: 'Fleet status', icon: Icons.local_shipping,
            color: AppColors.secondary),
        GlowCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statusCircle('${fleet.totalTrucks}', 'Total', AppColors.textPrimary),
                  _statusCircle('${fleet.moving}', 'Moving', AppColors.truckMoving),
                  _statusCircle('${fleet.idle}', 'Idle', AppColors.truckIdle),
                  _statusCircle('${fleet.maintenance}', 'Maint', AppColors.truckMaintenance),
                  _statusCircle('${fleet.alert}', 'Alert', AppColors.truckAlert),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Avg health score', style: AppTypography.bodySmall.copyWith(fontSize: 11)),
                  Row(
                    children: [
                      Text('${fleet.avgHealthScore.toStringAsFixed(0)}',
                          style: AppTypography.sensorMedium.copyWith(
                              color: AppColors.primary, fontSize: 18)),
                      Text('/100', style: AppTypography.sensorUnit.copyWith(fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ─── TOP AI INSIGHT ────
        if (state.aiInsights.isNotEmpty) ...[
          SectionHeader(title: 'AI insight', icon: Icons.auto_awesome,
              color: AppColors.accent),
          _TopInsightCard(insight: state.aiInsights.first),
        ],
      ],
    );
  }

  Widget _finBox(String label, String value, Color color) => Column(
    children: [
      Text(value, style: AppTypography.sensorMedium.copyWith(
          color: color, fontSize: 16)),
      Text(label, style: AppTypography.labelSmall.copyWith(fontSize: 9)),
    ],
  );

  Widget _costBar(String label, double pct, Color color) => Row(
    children: [
      SizedBox(width: 110,
        child: Text(label, style: AppTypography.bodySmall.copyWith(fontSize: 10))),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(
            value: pct, minHeight: 5,
            backgroundColor: AppColors.surfaceBright,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ),
    ],
  );

  Widget _statusCircle(String count, String label, Color color) => Column(
    children: [
      Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Center(child: Text(count, style: AppTypography.sensorMedium.copyWith(
            color: color, fontSize: 16))),
      ),
      const SizedBox(height: 4),
      Text(label, style: AppTypography.labelSmall.copyWith(fontSize: 8)),
    ],
  );
}

class _TopInsightCard extends StatelessWidget {
  final AiInsight insight;
  const _TopInsightCard({required this.insight});

  @override
  Widget build(BuildContext context) {
    final impactColor = switch (insight.impact) {
      InsightImpact.high => AppColors.error,
      InsightImpact.medium => AppColors.warning,
      InsightImpact.low => AppColors.info,
    };
    final rpFmt = NumberFormat('#,###', 'id_ID');

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          AppColors.accentSurface, AppColors.secondarySurface]),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: AppColors.aiGradient, borderRadius: BorderRadius.circular(6)),
                child: const Icon(Icons.auto_awesome, size: 14, color: Colors.white),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(insight.title,
                  style: AppTypography.titleSmall.copyWith(fontSize: 12))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: impactColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(insight.impact.name.toUpperCase(),
                    style: AppTypography.labelSmall.copyWith(
                        color: impactColor, fontSize: 8, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(insight.summary,
              style: AppTypography.bodySmall.copyWith(fontSize: 11, height: 1.4)),
          const SizedBox(height: 6),
          Text(insight.recommendation,
              style: AppTypography.bodySmall.copyWith(
                  fontSize: 10, color: AppColors.accent, height: 1.4)),
          if (insight.potentialSavings != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                'Potential savings: Rp ${rpFmt.format(insight.potentialSavings)}',
                style: AppTypography.labelSmall.copyWith(
                    color: AppColors.success, fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
