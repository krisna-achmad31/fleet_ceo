import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

// ══════════════════════════════════════════════
//  EXECUTIVE KPI CARD — Large north-star metric
// ══════════════════════════════════════════════
class ExecKpiCard extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;
  final double? trend;
  final IconData icon;
  final Color? color;

  const ExecKpiCard({super.key, required this.label, required this.value,
      this.unit, this.trend, required this.icon, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: c.withValues(alpha: 0.7)),
              const SizedBox(width: 6),
              Expanded(child: Text(label,
                  style: AppTypography.labelSmall.copyWith(fontSize: 9),
                  overflow: TextOverflow.ellipsis)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: AppTypography.sensorMedium.copyWith(
                  color: c, fontSize: 22)),
              if (unit != null) ...[
                const SizedBox(width: 2),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(unit!, style: AppTypography.sensorUnit.copyWith(
                      color: c.withValues(alpha: 0.7), fontSize: 10)),
                ),
              ],
            ],
          ),
          if (trend != null) ...[
            const SizedBox(height: 6),
            TrendBadge(value: trend!),
          ],
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  TREND BADGE — Shows +/- change with arrow
// ══════════════════════════════════════════════
class TrendBadge extends StatelessWidget {
  final double value;
  final bool invertColors; // for metrics where down is good (e.g. costs)

  const TrendBadge({super.key, required this.value, this.invertColors = false});

  @override
  Widget build(BuildContext context) {
    final isPositive = value >= 0;
    final isGood = invertColors ? !isPositive : isPositive;
    final c = isGood ? AppColors.success : AppColors.error;
    final arrow = isPositive ? '↑' : '↓';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        '$arrow ${value.abs().toStringAsFixed(1)}%',
        style: AppTypography.labelSmall.copyWith(
            color: c, fontSize: 9, fontWeight: FontWeight.w700),
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  GLOW CARD — Consistent card wrapper
// ══════════════════════════════════════════════
class GlowCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  const GlowCard({super.key, required this.child, this.padding, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: child,
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  SECTION HEADER
// ══════════════════════════════════════════════
class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color? color;
  final Widget? trailing;

  const SectionHeader({super.key, required this.title, required this.icon,
      this.color, this.trailing});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.primary;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 6),
      child: Row(
        children: [
          Icon(icon, size: 14, color: c),
          const SizedBox(width: 6),
          Text(title.toUpperCase(), style: AppTypography.labelMedium.copyWith(
              color: c, letterSpacing: 1.5, fontSize: 10)),
          const SizedBox(width: 8),
          Expanded(child: Container(height: 1, color: AppColors.border)),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  METRIC ROW — Label + value pair
// ══════════════════════════════════════════════
class MetricRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const MetricRow({super.key, required this.label, required this.value,
      this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.bodySmall.copyWith(fontSize: 12)),
          Text(value, style: AppTypography.sensorUnit.copyWith(
              color: valueColor ?? AppColors.textPrimary,
              fontWeight: FontWeight.w600, fontSize: 12)),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════
//  PERIOD SELECTOR
// ══════════════════════════════════════════════
class PeriodSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  static const _periods = ['week', 'month', 'quarter', 'year'];

  const PeriodSelector({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _periods.map((p) => Padding(
        padding: const EdgeInsets.only(left: 4),
        child: GestureDetector(
          onTap: () => onChanged(p),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: selected == p ? AppColors.primary.withValues(alpha: 0.15) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: selected == p ? AppColors.primary.withValues(alpha: 0.3) : AppColors.border),
            ),
            child: Text(
              p[0].toUpperCase() + p.substring(1),
              style: AppTypography.labelSmall.copyWith(
                color: selected == p ? AppColors.primary : AppColors.textTertiary,
                fontSize: 9, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      )).toList(),
    );
  }
}
