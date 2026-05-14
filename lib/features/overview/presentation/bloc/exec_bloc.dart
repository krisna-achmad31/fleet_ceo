import 'dart:async';
import '../../../overview/domain/entities/executive_entities.dart';
import '../../../overview/data/datasources/mock_executive_datasource.dart';

/// ============================================================
/// EXECUTIVE BLOC — State management for CEO/CTO dashboard
/// ============================================================

// ─── EVENTS ───────────────────────────────────
abstract class ExecEvent {}
class LoadExecDataEvent extends ExecEvent {}
class SwitchTabEvent extends ExecEvent {
  final int index;
  SwitchTabEvent(this.index);
}
class MarkInsightReadEvent extends ExecEvent {
  final String id;
  MarkInsightReadEvent(this.id);
}
class TogglePeriodEvent extends ExecEvent {
  final String period; // 'week', 'month', 'quarter', 'year'
  TogglePeriodEvent(this.period);
}

// ─── STATE ────────────────────────────────────
enum ExecLoadStatus { initial, loading, loaded, error }

class ExecState {
  final ExecLoadStatus loadStatus;
  final int currentTabIndex;
  final String selectedPeriod;
  final NorthStarKpis? kpis;
  final FinancialOverview? financials;
  final FleetStatusSummary? fleetStatus;
  final List<DriverRanking> driverRankings;
  final List<TruckAsset> truckAssets;
  final FuelAnalytics? fuelAnalytics;
  final ComplianceSummary? compliance;
  final List<AiInsight> aiInsights;

  const ExecState({
    this.loadStatus = ExecLoadStatus.initial,
    this.currentTabIndex = 0,
    this.selectedPeriod = 'month',
    this.kpis,
    this.financials,
    this.fleetStatus,
    this.driverRankings = const [],
    this.truckAssets = const [],
    this.fuelAnalytics,
    this.compliance,
    this.aiInsights = const [],
  });

  int get unreadInsights => aiInsights.where((i) => !i.isRead).length;
  double get totalPotentialSavings => aiInsights
      .where((i) => i.potentialSavings != null)
      .fold(0.0, (sum, i) => sum + i.potentialSavings!);

  ExecState copyWith({
    ExecLoadStatus? loadStatus, int? currentTabIndex, String? selectedPeriod,
    NorthStarKpis? kpis, FinancialOverview? financials,
    FleetStatusSummary? fleetStatus, List<DriverRanking>? driverRankings,
    List<TruckAsset>? truckAssets, FuelAnalytics? fuelAnalytics,
    ComplianceSummary? compliance, List<AiInsight>? aiInsights,
  }) => ExecState(
    loadStatus: loadStatus ?? this.loadStatus,
    currentTabIndex: currentTabIndex ?? this.currentTabIndex,
    selectedPeriod: selectedPeriod ?? this.selectedPeriod,
    kpis: kpis ?? this.kpis,
    financials: financials ?? this.financials,
    fleetStatus: fleetStatus ?? this.fleetStatus,
    driverRankings: driverRankings ?? this.driverRankings,
    truckAssets: truckAssets ?? this.truckAssets,
    fuelAnalytics: fuelAnalytics ?? this.fuelAnalytics,
    compliance: compliance ?? this.compliance,
    aiInsights: aiInsights ?? this.aiInsights,
  );
}

// ─── BLOC ─────────────────────────────────────
class ExecBloc {
  ExecState _state = const ExecState();
  final _controller = StreamController<ExecState>.broadcast();

  Stream<ExecState> get stream => _controller.stream;
  ExecState get state => _state;

  void _emit(ExecState s) { _state = s; _controller.add(s); }

  void add(ExecEvent event) {
    if (event is LoadExecDataEvent) _onLoad();
    if (event is SwitchTabEvent) _emit(_state.copyWith(currentTabIndex: event.index));
    if (event is MarkInsightReadEvent) _onMarkRead(event);
    if (event is TogglePeriodEvent) _emit(_state.copyWith(selectedPeriod: event.period));
  }

  void _onLoad() {
    _emit(_state.copyWith(loadStatus: ExecLoadStatus.loading));
    _emit(_state.copyWith(
      loadStatus: ExecLoadStatus.loaded,
      kpis: MockExecutiveDataSource.northStarKpis(),
      financials: MockExecutiveDataSource.financials(),
      fleetStatus: MockExecutiveDataSource.fleetStatus(),
      driverRankings: MockExecutiveDataSource.driverRankings(),
      truckAssets: MockExecutiveDataSource.truckAssets(),
      fuelAnalytics: MockExecutiveDataSource.fuelAnalytics(),
      compliance: MockExecutiveDataSource.compliance(),
      aiInsights: MockExecutiveDataSource.aiInsights(),
    ));
  }

  void _onMarkRead(MarkInsightReadEvent e) {
    final updated = _state.aiInsights.map((i) {
      if (i.id == e.id) {
        return AiInsight(
          id: i.id, category: i.category, impact: i.impact,
          title: i.title, summary: i.summary,
          recommendation: i.recommendation,
          potentialSavings: i.potentialSavings,
          timestamp: i.timestamp, isRead: true,
        );
      }
      return i;
    }).toList();
    _emit(_state.copyWith(aiInsights: updated));
  }

  void dispose() => _controller.close();
}
