import 'package:material_ui/material_ui.dart';

import '../../data/api_client.dart';
import '../../widgets/centered_content.dart';
import 'paged_list_controller.dart';
import 'paged_list_view.dart';
import 'product.dart';

class PagedListScreen extends StatefulWidget {
  const PagedListScreen({required this.api, super.key});

  final ApiClient api;

  @override
  State<PagedListScreen> createState() => _PagedListScreenState();
}

class _PagedListScreenState extends State<PagedListScreen> {
  static const _pageSize = 20;

  late final PagedListController<Product> _controller = PagedListController(
    loadPage: _loadPage,
  );

  Future<List<Product>> _loadPage(int page) async {
    final dynamic json = await widget.api.getJson(
      "/products",
      query: {
        "limit": "$_pageSize",
        "skip": "${page * _pageSize}",
        "select": "title,category,price",
      },
      useCache: page == 0,
    );
    return Product.parseList((json as Map<String, dynamic>)["products"]);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Paged list")),
      body: CenteredContent(
        child: PagedListView<Product>(
          controller: _controller,
          itemBuilder: (context, product) => ListTile(
            title: Text(product.title),
            subtitle: Text(product.category),
            trailing: Text("\$${product.price.toStringAsFixed(2)}"),
          ),
        ),
      ),
    );
  }
}
