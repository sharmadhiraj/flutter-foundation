import 'package:material_ui/material_ui.dart';

import '../../widgets/centered_content.dart';
import 'sticky_header.dart';

class TabsHeadersScreen extends StatelessWidget {
  const TabsHeadersScreen({super.key});

  static const _fruits = [
    "Apple",
    "Apricot",
    "Avocado",
    "Banana",
    "Blueberry",
    "Cherry",
    "Coconut",
    "Date",
    "Fig",
    "Grape",
    "Kiwi",
    "Lemon",
    "Mango",
    "Melon",
    "Orange",
    "Papaya",
    "Peach",
    "Pear",
    "Plum",
    "Strawberry",
  ];
  static const _vegetables = [
    "Beetroot",
    "Broccoli",
    "Cabbage",
    "Carrot",
    "Celery",
    "Corn",
    "Cucumber",
    "Garlic",
    "Kale",
    "Leek",
    "Lettuce",
    "Onion",
    "Pea",
    "Potato",
    "Spinach",
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Tabs and sticky headers"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Fruits"),
              Tab(text: "Vegetables"),
            ],
          ),
        ),
        body: CenteredContent(
          child: TabBarView(
            children: [
              _buildGroupedList(_fruits),
              _buildGroupedList(_vegetables),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGroupedList(List<String> names) {
    final groups = <String, List<String>>{};
    for (final name in names) {
      groups.putIfAbsent(name[0], () => []).add(name);
    }
    return CustomScrollView(
      slivers: [
        for (final entry in groups.entries) ...[
          StickyHeader(title: entry.key),
          SliverList.builder(
            itemCount: entry.value.length,
            itemBuilder: (context, index) =>
                ListTile(title: Text(entry.value[index])),
          ),
        ],
      ],
    );
  }
}
