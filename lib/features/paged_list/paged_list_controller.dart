import 'package:flutter/foundation.dart';

import '../../data/api_exception.dart';

typedef PageLoader<T> = Future<List<T>> Function(int page);

class PagedListController<T> extends ChangeNotifier {
  PagedListController({required this.loadPage, this.pageSize = 20});

  final PageLoader<T> loadPage;
  final int pageSize;

  final List<T> items = [];
  bool isLoading = false;
  bool hasMore = true;
  String? errorMessage;
  int _nextPage = 0;

  bool get isFirstLoad => isLoading && items.isEmpty;

  Future<void> loadMore() async {
    if (isLoading || !hasMore) return;
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final List<T> page = await loadPage(_nextPage);
      items.addAll(page);
      _nextPage++;
      hasMore = page.length >= pageSize;
    } on ApiException catch (error) {
      errorMessage = error.userMessage;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    items.clear();
    _nextPage = 0;
    hasMore = true;
    errorMessage = null;
    await loadMore();
  }
}
