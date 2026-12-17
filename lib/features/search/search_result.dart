class SearchResult {
  const SearchResult({required this.title, required this.category});

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return SearchResult(
      title: json["title"] as String,
      category: json["category"] as String,
    );
  }

  static List<SearchResult> parseList(dynamic list) {
    return [
      for (final json in list as List<dynamic>)
        SearchResult.fromJson(json as Map<String, dynamic>),
    ];
  }

  final String title;
  final String category;
}
