import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/overview/presentation/bloc/exec_bloc.dart';
import 'features/overview/presentation/pages/exec_main_page.dart';

void main() => runApp(const FleetCoreExecApp());

class FleetCoreExecApp extends StatefulWidget {
  const FleetCoreExecApp({super.key});
  @override
  State<FleetCoreExecApp> createState() => _FleetCoreExecAppState();
}

class _FleetCoreExecAppState extends State<FleetCoreExecApp> {
  late final ExecBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = ExecBloc()..add(LoadExecDataEvent());
  }

  @override
  void dispose() { _bloc.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return ExecBlocProvider(
      bloc: _bloc,
      child: MaterialApp(
        title: 'FleetCore Executive',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const ExecMainPage(),
      ),
    );
  }
}

class ExecBlocProvider extends InheritedWidget {
  final ExecBloc bloc;
  const ExecBlocProvider({super.key, required this.bloc, required super.child});
  static ExecBloc of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ExecBlocProvider>()!.bloc;
  @override
  bool updateShouldNotify(ExecBlocProvider old) => bloc != old.bloc;
}
