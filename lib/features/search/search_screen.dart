import 'package:material_ui/material_ui.dart';

import '../../data/api_client.dart';
import '../../data/api_exception.dart';
import '../../widgets/centered_content.dart';
import '../../widgets/state_view.dart';
import 'debouncer.dart';
import 'search_result.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({required this.api, super.key});

  final ApiClient api;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final Debouncer _debouncer = Debouncer(const Duration(milliseconds: 400));
  Future<List<SearchResult>>? _results;

  Future<List<SearchResult>> _search(String query) async {
    final dynamic json = await widget.api.getJson(
      "/products/search",
      query: {"q": query, "limit": "20", "select": "title,category"},
    );
    return SearchResult.parseList((json as Map<String, dynamic>)["products"]);
  }

  void _onChanged(String text) {
    final String query = text.trim();
    _debouncer.run(() {
      setState(() => _results = query.isEmpty ? null : _search(query));
    });
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: CenteredContent(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: _onChanged,
                decoration: const InputDecoration(
                  labelText: "Search products",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Expanded(child: _buildResults()),
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    final Future<List<SearchResult>>? results = _results;
    if (results == null) {
      return const StateView.empty(
        message: "Type to search. Requests wait until you pause.",
      );
    }
    return FutureBuilder<List<SearchResult>>(
      future: results,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return StateView.error(
            message: userMessageFor(snapshot.error!),
            onRetry: () => setState(() => _results = results),
          );
        }
        if (!snapshot.hasData) return const StateView.loading();
        final List<SearchResult> items = snapshot.requireData;
        if (items.isEmpty) return const StateView.empty(message: "No results");
        return ListView(
          children: [
            for (final item in items)
              ListTile(title: Text(item.title), subtitle: Text(item.category)),
          ],
        );
      },
    );
  }
}
