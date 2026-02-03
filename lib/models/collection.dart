class CollectionModel {
  CollectionModel({
    required this.id,
    required this.title,
    required this.images,
    required this.hasMore,
    required this.currentPage,
  });

  final int id;
  final String title;
  final List<String> images;
  final bool hasMore;
  final int currentPage;

  CollectionModel copyWith({
    List<String>? images,
    bool? hasMore,
    int? currentPage,
  }) {
    return CollectionModel(
      id: id,
      title: title,
      images: images ?? this.images,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

