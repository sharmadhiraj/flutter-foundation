import 'package:flutter_foundation/data/api_exception.dart';
import 'package:flutter_foundation/features/paged_list/paged_list_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("loads pages until a short page, then stops", () async {
    final controller = PagedListController<int>(
      pageSize: 2,
      loadPage: (page) async => page == 0 ? [1, 2] : [3],
    );
    await controller.loadMore();
    await controller.loadMore();
    await controller.loadMore();
    expect(controller.items, [1, 2, 3]);
    expect(controller.hasMore, isFalse);
  });

  test("keeps items and reports the error, then recovers", () async {
    var fail = true;
    final controller = PagedListController<int>(
      pageSize: 1,
      loadPage: (page) async {
        if (page == 1 && fail) {
          throw const ApiException(message: "x", isNetworkError: true);
        }
        return [page];
      },
    );
    await controller.loadMore();
    await controller.loadMore();
    expect(controller.items, [0]);
    expect(controller.errorMessage, isNotNull);
    fail = false;
    await controller.loadMore();
    expect(controller.items, [0, 1]);
    expect(controller.errorMessage, isNull);
  });

  test("refresh starts over", () async {
    final controller = PagedListController<int>(
      pageSize: 1,
      loadPage: (page) async => [page],
    );
    await controller.loadMore();
    await controller.loadMore();
    await controller.refresh();
    expect(controller.items, [0]);
  });
}
