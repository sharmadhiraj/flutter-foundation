import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test("a feature folder imports no other feature", () {
    final Iterable<Directory> features = Directory(
      "lib/features",
    ).listSync().whereType<Directory>();
    final problems = <String>[];
    for (final feature in features) {
      final String name = feature.path.split(Platform.pathSeparator).last;
      for (final File file
          in feature.listSync(recursive: true).whereType<File>()) {
        for (final String line in file.readAsLinesSync()) {
          final RegExpMatch? match = RegExp(
            r"import '\.\./(?!\.\.)([a-z_]+)/",
          ).firstMatch(line);
          if (match != null && match.group(1) != name) {
            problems.add("${file.path}: $line");
          }
        }
      }
    }
    expect(problems, isEmpty);
  });
}
