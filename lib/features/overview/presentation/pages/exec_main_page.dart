import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../main.dart';
import '../bloc/exec_bloc.dart';
import '../widgets/overview_tab.dart';
import '../widgets/analytics_tab.dart';
import '../widgets/fleet_tab.dart';
import '../widgets/ai_insights_tab.dart';

/// ============================================================
/// EXEC MAIN PAGE — Bottom tab navigation for CEO/CTO
/// ============================================================
class ExecMainPage extends StatelessWidget {
  const ExecMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = ExecBlocProvider.of(context);

    return StreamBuilder<ExecState>(
      stream: bloc.stream,
      initialData: bloc.state,
      builder: (context, snap) {
        final state = snap.data!;

        if (state.loadStatus != ExecLoadStatus.loaded) {
          return const _SplashScreen();
        }

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: IndexedStack(
              index: state.currentTabIndex,
              children: [
                OverviewTab(state: state, bloc: bloc),
                AnalyticsTab(state: state, bloc: bloc),
                FleetTab(state: state, bloc: bloc),
                AiInsightsTab(state: state, bloc: bloc),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: BottomNavigationBar(
              currentIndex: state.currentTabIndex,
              onTap: (i) => bloc.add(SwitchTabEvent(i)),
              type: BottomNavigationBarType.fixed,
              backgroundColor: AppColors.surface,
              selectedItemColor: AppColors.primary,
              unselectedItemColor: AppColors.textTertiary,
              selectedFontSize: 10, unselectedFontSize: 10, iconSize: 22,
              items: [
                const BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Overview'),
                const BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
                const BottomNavigationBarItem(icon: Icon(Icons.local_shipping), label: 'Fleet'),
                BottomNavigationBarItem(
                  icon: Badge(
                    isLabelVisible: state.unreadInsights > 0,
                    label: Text('${state.unreadInsights}',
                        style: const TextStyle(fontSize: 8)),
                    child: const Icon(Icons.auto_awesome),
                  ),
                  label: 'AI Insights',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation(AppColors.primary)),
            const SizedBox(height: 24),
            Text('FLEETCORE EXECUTIVE', style: AppTypography.displaySmall.copyWith(
                color: AppColors.primary, letterSpacing: 4)),
            const SizedBox(height: 8),
            Text('Loading fleet intelligence...', style: AppTypography.bodyMedium),
          ],
        ),
      ),
    );
  }
}
