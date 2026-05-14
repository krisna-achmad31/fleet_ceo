import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/exec_widgets.dart';
import '../../domain/entities/executive_entities.dart';
import '../bloc/exec_bloc.dart';

/// ============================================================
/// AI INSIGHTS TAB — Actionable intelligence from sensor fusion
/// ============================================================
class AiInsightsTab extends StatelessWidget {
  final ExecState state;
  final ExecBloc bloc;
  const AiInsightsTab({super.key, required this.state, required this.bloc});

  @override
  Widget build(BuildContext context) {
    final rpFmt = NumberFormat('#,###', 'id_ID');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        // ─── SAVINGS SUMMARY ────
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              AppColors.accentSurface, AppColors.secondarySurface]),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: AppColors.aiGradient, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.auto_awesome, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AI-identified savings',
                        style: AppTypography.labelMedium.copyWith(
                            color: AppColors.accent, fontSize: 10)),
                    const SizedBox(height: 4),
                    Text('Rp ${rpFmt.format(state.totalPotentialSavings)}',
                        style: AppTypography.sensorMedium.copyWith(
                            color: AppColors.textPrimary, fontSize: 22)),
                    Text('from ${state.aiInsights.where((i) => i.potentialSavings != null).length} actionable insights',
                        style: AppTypography.bodySmall.copyWith(fontSize: 10)),
                  ],
                ),
              ),
              Column(
                children: [
                  Text('${state.aiInsights.length}',
                      style: AppTypography.sensorMedium.copyWith(
                          color: AppColors.accent, fontSize: 28)),
                  Text('insights', style: AppTypography.labelSmall.copyWith(fontSize: 9)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // ─── CATEGORY FILTER (visual only) ────
        Row(
          children: [
            _catChip('All', null, true),
            _catChip('Financial', InsightCategory.financial, false),
            _catChip('Operational', InsightCategory.operational, false),
            _catChip('Maintenance', InsightCategory.maintenance, false),
          ],
        ),
        const SizedBox(height: 12),

        // ─── INSIGHT CARDS ────
        ...state.aiInsights.map((insight) => _InsightCard(
          insight: insight,
          onTap: () => bloc.add(MarkInsightReadEvent(insight.id)),
        )),
      ],
    );
  }

  Widget _catChip(String label, InsightCategory? cat, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary.withValues(alpha: 0.15) : AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? AppColors.primary.withValues(alpha: 0.3) : AppColors.border),
      ),
      child: Text(label, style: AppTypography.labelSmall.copyWith(
          color: selected ? AppColors.primary : AppColors.textTertiary,
          fontSize: 9, fontWeight: FontWeight.w600)),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final AiInsight insight;
  final VoidCallback onTap;
  const _InsightCard({required this.insight, required this.onTap});

  Color get _catColor => switch (insight.category) {
    InsightCategory.financial => AppColors.warning,
    InsightCategory.operational => AppColors.secondary,
    InsightCategory.maintenance => AppColors.primary,
    InsightCategory.safety => AppColors.error,
    InsightCategory.strategic => AppColors.accent,
  };

  IconData get _catIcon => switch (insight.category) {
    InsightCategory.financial => Icons.attach_money,
    InsightCategory.operational => Icons.speed,
    InsightCategory.maintenance => Icons.build,
    InsightCategory.safety => Icons.shield,
    InsightCategory.strategic => Icons.lightbulb,
  };

  Color get _impactColor => switch (insight.impact) {
    InsightImpact.high => AppColors.error,
    InsightImpact.medium => AppColors.warning,
    InsightImpact.low => AppColors.info,
  };

  @override
  Widget build(BuildContext context) {
    final rpFmt = NumberFormat('#,###', 'id_ID');
    final timeFmt = DateFormat('HH:mm');

    return GestureDetector(
      onTap: insight.isRead ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: insight.isRead
              ? AppColors.cardBackground
              : _catColor.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: insight.isRead ? AppColors.border
                : _catColor.withValues(alpha: 0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: category + impact + time
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: _catColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(_catIcon, size: 12, color: _catColor),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: _catColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(insight.category.name.toUpperCase(),
                      style: AppTypography.labelSmall.copyWith(
                          color: _catColor, fontSize: 7, fontWeight: FontWeight.w700,
                          letterSpacing: 0.8)),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                  decoration: BoxDecoration(
                    color: _impactColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(insight.impact.name.toUpperCase(),
                      style: AppTypography.labelSmall.copyWith(
                          color: _impactColor, fontSize: 7, fontWeight: FontWeight.w700)),
                ),
                const Spacer(),
                Text(timeFmt.format(insight.timestamp),
                    style: AppTypography.labelSmall.copyWith(
                        color: AppColors.textTertiary, fontSize: 9)),
                if (!insight.isRead) ...[
                  const SizedBox(width: 6),
                  Container(width: 6, height: 6, decoration: BoxDecoration(
                      color: _catColor, shape: BoxShape.circle)),
                ],
              ],
            ),
            const SizedBox(height: 10),

            // Title
            Text(insight.title,
                style: AppTypography.titleSmall.copyWith(fontSize: 13)),
            const SizedBox(height: 6),

            // Summary
            Text(insight.summary,
                style: AppTypography.bodySmall.copyWith(fontSize: 11, height: 1.5)),
            const SizedBox(height: 8),

            // Recommendation
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline, size: 14, color: AppColors.accent),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(insight.recommendation,
                        style: AppTypography.bodySmall.copyWith(
                            fontSize: 10, height: 1.4, color: AppColors.textSecondary)),
                  ),
                ],
              ),
            ),

            // Savings badge
            if (insight.potentialSavings != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.savings, size: 12, color: AppColors.success),
                    const SizedBox(width: 4),
                    Text('Potential savings: Rp ${rpFmt.format(insight.potentialSavings)}',
                        style: AppTypography.labelSmall.copyWith(
                            color: AppColors.success, fontSize: 10,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
