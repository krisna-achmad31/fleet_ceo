import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/exec_widgets.dart';
import '../../domain/entities/executive_entities.dart';
import '../bloc/exec_bloc.dart';

/// ============================================================
/// FLEET TAB — Asset management view for CEO/CTO
/// ============================================================
class FleetTab extends StatelessWidget {
  final ExecState state;
  final ExecBloc bloc;
  const FleetTab({super.key, required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    final rpFmt = NumberFormat('#,###', 'id_ID');
    final fleet = state.fleetStatus!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        // ─── FLEET HEALTH OVERVIEW ────
        SectionHeader(title: 'Fleet health overview', icon: Icons.monitor_heart,
            color: AppColors.primary),
        Row(
          children: [
            Expanded(child: ExecKpiCard(
              label: 'Avg health', value: '${fleet.avgHealthScore.toStringAsFixed(0)}', unit: '/100',
              icon: Icons.favorite, color: AppColors.primary,
            )),
            const SizedBox(width: 10),
            Expanded(child: ExecKpiCard(
              label: 'Active rate', value: '${(fleet.activeRate * 100).toStringAsFixed(0)}', unit: '%',
              icon: Icons.check_circle, color: AppColors.success,
            )),
          ],
        ),
        const SizedBox(height: 16),

        // ─── TRUCK ASSET LIST ────
        SectionHeader(title: 'Truck assets', icon: Icons.local_shipping,
            color: AppColors.secondary,
            trailing: Text('${state.truckAssets.length} trucks',
                style: AppTypography.labelSmall.copyWith(fontSize: 9))),

        ...state.truckAssets.map((truck) {
          final healthColor = truck.healthScore >= 70 ? AppColors.success
              : truck.healthScore >= 40 ? AppColors.warning : AppColors.error;

          final statusColor = switch (truck.status) {
            'active' => AppColors.success,
            'alert' => AppColors.warning,
            'maintenance' => AppColors.error,
            _ => AppColors.textTertiary,
          };

          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: truck.status == 'maintenance'
                    ? AppColors.error.withValues(alpha: 0.2)
                    : truck.status == 'alert'
                    ? AppColors.warning.withValues(alpha: 0.2)
                    : AppColors.border,
              ),
            ),
            child: Column(
              children: [
                // Header row: plate, model, status, health
                Row(
                  children: [
                    // Health score circle
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: healthColor.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                        border: Border.all(color: healthColor.withValues(alpha: 0.3), width: 2),
                      ),
                      child: Center(child: Text(
                        '${truck.healthScore.toStringAsFixed(0)}',
                        style: AppTypography.sensorMedium.copyWith(
                            color: healthColor, fontSize: 15),
                      )),
                    ),
                    const SizedBox(width: 12),
                    // Truck info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(truck.plate, style: AppTypography.titleSmall.copyWith(
                                  fontSize: 13, fontFamily: AppTypography.monoFont)),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: statusColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(truck.status.toUpperCase(),
                                    style: AppTypography.labelSmall.copyWith(
                                        color: statusColor, fontSize: 8,
                                        fontWeight: FontWeight.w700)),
                              ),
                            ],
                          ),
                          Text('${truck.model} · ${truck.year}',
                              style: AppTypography.bodySmall.copyWith(fontSize: 10)),
                        ],
                      ),
                    ),
                    // Service countdown
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          truck.daysUntilService >= 0
                              ? '${truck.daysUntilService}d'
                              : '${truck.daysUntilService.abs()}d overdue',
                          style: AppTypography.sensorUnit.copyWith(
                              color: truck.daysUntilService <= 0 ? AppColors.error
                                  : truck.daysUntilService <= 7 ? AppColors.warning
                                  : AppColors.textSecondary,
                              fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                        Text('to service', style: AppTypography.labelSmall.copyWith(fontSize: 8)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Metrics row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _metric('Cost/km', 'Rp ${rpFmt.format(truck.costPerKm)}',
                        truck.costPerKm > 5500 ? AppColors.error
                            : truck.costPerKm > 4500 ? AppColors.warning : AppColors.success),
                    _metric('Economy', '${truck.fuelEfficiency.toStringAsFixed(1)} km/L',
                        truck.fuelEfficiency < 2.5 ? AppColors.error : null),
                    _metric('Odometer', '${(truck.odometer / 1000).toStringAsFixed(0)}k km', null),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _metric(String label, String value, Color? color) => Column(
    children: [
      Text(value, style: AppTypography.sensorUnit.copyWith(
          color: color ?? AppColors.textPrimary,
          fontWeight: FontWeight.w600, fontSize: 12)),
      Text(label, style: AppTypography.labelSmall.copyWith(fontSize: 8)),
    ],
  );
}
