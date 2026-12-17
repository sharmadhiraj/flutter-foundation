import 'package:material_ui/material_ui.dart';

import '../../app_theme.dart';
import '../../widgets/state_view.dart';

/// Shows a splash right away while [load] runs, then builds the app.
class StartupGate<T> extends StatefulWidget {
  const StartupGate({required this.load, required this.builder, super.key});

  final Future<T> Function() load;
  final Widget Function(T loaded) builder;

  @override
  State<StartupGate<T>> createState() => _StartupGateState<T>();
}

class _StartupGateState<T> extends State<StartupGate<T>> {
  late Future<T> _loading = widget.load();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _loading,
      builder: (context, snapshot) {
        if (snapshot.hasData) return widget.builder(snapshot.requireData);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          home: Scaffold(body: _buildSplash(snapshot)),
        );
      },
    );
  }

  Widget _buildSplash(AsyncSnapshot<T> snapshot) {
    if (snapshot.hasError) {
      return StateView.error(
        message: "Could not start the app.",
        onRetry: () => setState(() => _loading = widget.load()),
      );
    }
    return const StateView.loading();
  }
}
