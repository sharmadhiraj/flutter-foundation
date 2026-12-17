import 'package:material_ui/material_ui.dart';

import '../../widgets/state_view.dart';
import 'paged_list_controller.dart';

class PagedListView<T> extends StatefulWidget {
  const PagedListView({
    required this.controller,
    required this.itemBuilder,
    this.emptyMessage = "Nothing here yet.",
    super.key,
  });

  final PagedListController<T> controller;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String emptyMessage;

  @override
  State<PagedListView<T>> createState() => _PagedListViewState<T>();
}

class _PagedListViewState<T> extends State<PagedListView<T>> {
  PagedListController<T> get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    _controller.loadMore();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        if (_controller.isFirstLoad) return const StateView.loading();
        if (_controller.items.isEmpty) return _buildEmptyOrError();
        return RefreshIndicator(
          onRefresh: _controller.refresh,
          child: _buildList(),
        );
      },
    );
  }

  Widget _buildEmptyOrError() {
    final String? error = _controller.errorMessage;
    if (error != null) {
      return StateView.error(message: error, onRetry: _controller.loadMore);
    }
    return StateView.empty(message: widget.emptyMessage);
  }

  Widget _buildList() {
    final int count = _controller.items.length;
    return ListView.builder(
      itemCount: count + 1,
      itemBuilder: (context, index) {
        if (index < count) {
          return widget.itemBuilder(context, _controller.items[index]);
        }
        return _buildFooter();
      },
    );
  }

  Widget _buildFooter() {
    if (_controller.errorMessage != null) {
      return TextButton(
        onPressed: _controller.loadMore,
        child: Text("${_controller.errorMessage} Tap to retry."),
      );
    }
    if (!_controller.hasMore) return const SizedBox(height: 24);
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller.loadMore());
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}
