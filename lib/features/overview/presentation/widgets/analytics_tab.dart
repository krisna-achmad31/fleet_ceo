import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/exec_widgets.dart';
import '../../domain/entities/executive_entities.dart';
import '../bloc/exec_bloc.dart';

/// ============================================================
/// ANALYTICS TAB — Deep-dive into financial & operational metrics
/// ============================================================
class AnalyticsTab extends StatelessWidget {
  final ExecState state;
  final ExecBloc bloc;
  const AnalyticsTab({super.key, required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    final fin = state.financials!;
    final fuel = state.fuelAnalytics!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        SectionHeader(title: 'Revenue & profit trend', icon: Icons.trending_up,
            color: AppColors.success),
        GlowCard(
          padding: const EdgeInsets.fromLTRB(8, 14, 14, 8),
          child: SizedBox(
            height: 200,
            child: _RevenueChart(data: fin.monthlyTrend),
          ),
        ),
        const SizedBox(height: 16),

        // ─── FUEL ANALYTICS ────
        SectionHeader(title: 'Fuel intelligence', icon: Icons.local_gas_station,
            color: AppColors.warning),
        Row(
          children: [
            Expanded(child: ExecKpiCard(
              label: 'Avg economy', value: fuel.avgEconomy.toStringAsFixed(1), unit: 'km/L',
              trend: fuel.economyTrend, icon: Icons.eco, color: AppColors.success,
            )),
            const SizedBox(width: 10),
            Expanded(child: ExecKpiCard(
              label: 'Idle waste', value: NumberFormat('#,###').format(fuel.idleWasteLiters), unit: 'L',
              icon: Icons.hourglass_empty, color: AppColors.error,
            )),
          ],
        ),
        const SizedBox(height: 10),
        GlowCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Fuel by route', style: AppTypography.labelMedium.copyWith(fontSize: 11)),
              const SizedBox(height: 8),
              ...fuel.byRoute.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: Text(r.route,
                        style: AppTypography.bodySmall.copyWith(fontSize: 11),
                        overflow: TextOverflow.ellipsis)),
                    Expanded(flex: 2, child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: r.liters / fuel.totalLiters,
                        minHeight: 6,
                        backgroundColor: AppColors.surfaceBright,
                        valueColor: const AlwaysStoppedAnimation(AppColors.warning),
                      ),
                    )),
                    const SizedBox(width: 8),
                    SizedBox(width: 52,
                      child: Text('${r.economy} km/L',
                          style: AppTypography.sensorUnit.copyWith(
                              color: r.economy >= fuel.avgEconomy ? AppColors.success : AppColors.error,
                              fontSize: 10, fontWeight: FontWeight.w600),
                          textAlign: TextAlign.end)),
                  ],
                ),
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ─── DRIVER LEADERBOARD ────
        SectionHeader(title: 'Driver leaderboard', icon: Icons.emoji_events,
            color: AppColors.accent),
        ...state.driverRankings.asMap().entries.map((e) {
          final rank = e.key + 1;
          final d = e.value;
          final rankColor = rank == 1 ? const Color(0xFFFFD700)
              : rank == 2 ? const Color(0xFFC0C0C0)
              : rank == 3 ? const Color(0xFFCD7F32) : AppColors.textTertiary;

          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: rank <= 3
                  ? rankColor.withValues(alpha: 0.2) : AppColors.border),
            ),
            child: Row(
              children: [
                // Rank badge
                Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(
                    color: rankColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(child: Text('#$rank',
                      style: AppTypography.labelSmall.copyWith(
                          color: rankColor, fontSize: 10, fontWeight: FontWeight.w700))),
                ),
                const SizedBox(width: 10),
                // Name & truck
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.name, style: AppTypography.titleSmall.copyWith(fontSize: 12)),
                      Text('${d.truckPlate} · ${d.tripsCompleted} trips',
                          style: AppTypography.bodySmall.copyWith(fontSize: 9)),
                    ],
                  ),
                ),
                // Score breakdown
                _miniScore('🛡️', d.safetyScore),
                const SizedBox(width: 6),
                _miniScore('⛽', d.fuelScore),
                const SizedBox(width: 6),
                _miniScore('✓', d.complianceScore),
                const SizedBox(width: 10),
                // Overall
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _scoreColor(d.overallScore).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(d.overallScore.toStringAsFixed(1),
                      style: AppTypography.sensorUnit.copyWith(
                          color: _scoreColor(d.overallScore),
                          fontWeight: FontWeight.w700, fontSize: 12)),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 16),

        // ─── COMPLIANCE ────
        SectionHeader(title: 'Compliance overview', icon: Icons.security,
            color: AppColors.info),
        GlowCard(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Compliance score', style: AppTypography.bodySmall.copyWith(fontSize: 11)),
                  Row(
                    children: [
                      Text('${state.compliance!.complianceScore.toStringAsFixed(0)}',
                          style: AppTypography.sensorMedium.copyWith(
                              color: _compColor(state.compliance!.riskLevel), fontSize: 22)),
                      Text('/100', style: AppTypography.sensorUnit.copyWith(fontSize: 10)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              MetricRow(label: 'Hours violations', value: '${state.compliance!.hoursViolations}',
                  valueColor: state.compliance!.hoursViolations > 0 ? AppColors.error : null),
              MetricRow(label: 'Speed violations', value: '${state.compliance!.speedViolations}',
                  valueColor: state.compliance!.speedViolations > 0 ? AppColors.warning : null),
              MetricRow(label: 'Maintenance overdue', value: '${state.compliance!.maintenanceOverdue}',
                  valueColor: state.compliance!.maintenanceOverdue > 0 ? AppColors.error : null),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _compColor(state.compliance!.riskLevel).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shield, size: 12,
                        color: _compColor(state.compliance!.riskLevel)),
                    const SizedBox(width: 4),
                    Text('Risk level: ${state.compliance!.riskLevel.toUpperCase()}',
                        style: AppTypography.labelSmall.copyWith(
                            color: _compColor(state.compliance!.riskLevel),
                            fontSize: 9, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _miniScore(String emoji, double score) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(emoji, style: const TextStyle(fontSize: 10)),
      Text(score.toStringAsFixed(0),
          style: AppTypography.labelSmall.copyWith(fontSize: 8)),
    ],
  );

  Color _scoreColor(double s) => s >= 85 ? AppColors.success
      : s >= 70 ? AppColors.warning : AppColors.error;

  Color _compColor(String risk) => switch (risk) {
    'low' => AppColors.success,
    'moderate' => AppColors.warning,
    'high' => AppColors.error,
    'critical' => AppColors.error,
    _ => AppColors.textTertiary,
  };
}

// ──────────────────────────────────────────────
//  Revenue & Profit Bar Chart
// ──────────────────────────────────────────────
class _RevenueChart extends StatelessWidget {
  final List<MonthlyFinancial> data;
  const _RevenueChart({required this.data});

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        barTouchData: BarTouchData(enabled: true),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= data.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(data[value.toInt()].month,
                      style: AppTypography.labelSmall.copyWith(fontSize: 9)),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true, reservedSize: 36,
              getTitlesWidget: (value, meta) => Text('${value.toInt()}',
                  style: AppTypography.labelSmall.copyWith(fontSize: 8)),
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          show: true, drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
              color: AppColors.border, strokeWidth: 0.5),
        ),
        barGroups: data.asMap().entries.map((e) {
          return BarChartGroupData(x: e.key, barRods: [
            BarChartRodData(
              toY: e.value.revenue, width: 10,
              color: AppColors.primary, borderRadius: BorderRadius.circular(3)),
            BarChartRodData(
              toY: e.value.profit, width: 10,
              color: AppColors.success.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(3)),
          ]);
        }).toList(),
      ),
    );
  }
}
