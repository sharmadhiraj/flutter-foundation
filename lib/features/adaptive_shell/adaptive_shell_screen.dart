import 'package:material_ui/material_ui.dart';

class AdaptiveShellScreen extends StatefulWidget {
  const AdaptiveShellScreen({super.key});

  @override
  State<AdaptiveShellScreen> createState() => _AdaptiveShellScreenState();
}

class _AdaptiveShellScreenState extends State<AdaptiveShellScreen> {
  static const double _railBreakpoint = 600;
  static const _destinations = [
    (label: "Home", icon: Icons.home_outlined),
    (label: "Search", icon: Icons.search),
    (label: "Profile", icon: Icons.person_outline),
  ];

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool useRail = constraints.maxWidth >= _railBreakpoint;
        return Scaffold(
          appBar: AppBar(title: const Text("Adaptive shell")),
          body: Row(
            children: [
              if (useRail) _buildRail(),
              Expanded(child: _buildPage()),
            ],
          ),
          bottomNavigationBar: useRail ? null : _buildBar(),
        );
      },
    );
  }

  Widget _buildRail() {
    return NavigationRail(
      selectedIndex: _index,
      onDestinationSelected: (index) => setState(() => _index = index),
      labelType: NavigationRailLabelType.all,
      destinations: [
        for (final destination in _destinations)
          NavigationRailDestination(
            icon: Icon(destination.icon),
            label: Text(destination.label),
          ),
      ],
    );
  }

  Widget _buildBar() {
    return NavigationBar(
      selectedIndex: _index,
      onDestinationSelected: (index) => setState(() => _index = index),
      destinations: [
        for (final destination in _destinations)
          NavigationDestination(
            icon: Icon(destination.icon),
            label: destination.label,
          ),
      ],
    );
  }

  Widget _buildPage() {
    return Center(
      child: Text(
        "${_destinations[_index].label} page\nResize the window: the bar becomes a rail.",
        textAlign: TextAlign.center,
      ),
    );
  }
}
