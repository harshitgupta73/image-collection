import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/collection.dart';

class CollectionProvider extends ChangeNotifier {
  List<CollectionModel> _collections = [];

  int _expandedIndex = -1;

  bool _isLoadingInitial = false;

  final Set<int> _loadingCollectionIds = {};

  List<CollectionModel> get collections => _collections;
  int get expandedIndex => _expandedIndex;
  bool get isLoadingInitial => _isLoadingInitial;

  bool isLoadingFor(int collectionId) =>
      _loadingCollectionIds.contains(collectionId);

  Future<void> initCollections() async {
    if (_collections.isNotEmpty) return;

    _isLoadingInitial = true;
    notifyListeners();

    _collections = List.generate(
      10,
      (index) => CollectionModel(
        id: index,
        title: 'Collection ${index + 1}',
        images: const [],
        hasMore: true,
        currentPage: 0,
      ),
    );

    for (var i = 0; i < _collections.length; i++) {
      await loadNextPageFor(i);
    }

    _isLoadingInitial = false;
    notifyListeners();
  }

  Future<void> refreshAll() async {
    _expandedIndex = -1;
    _collections = [];
    await initCollections();
  }

  void toggleExpanded(int index) {
    if (_expandedIndex == index) {
      _expandedIndex = -1;
    } else {
      _expandedIndex = index;
    }
    notifyListeners();
  }

  Future<void> loadNextPageFor(int index) async {
    if (index < 0 || index >= _collections.length) return;

    final collection = _collections[index];
    if (!collection.hasMore || _loadingCollectionIds.contains(collection.id)) {
      return;
    }

    _loadingCollectionIds.add(collection.id);
    notifyListeners();

    try {
      final nextPage = collection.currentPage + 1;
      const perPage = 10;

      final uri = Uri.parse(
        'https://picsum.photos/v2/list?page=$nextPage&limit=$perPage',
      );
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
        final newImages = decoded
            .map(
              (e) => (e as Map<String, dynamic>)['download_url'] as String,
            )
            .toList();

        const maxPagesPerCollection = 5;
        final hasMore = nextPage < maxPagesPerCollection;

        final updated = collection.copyWith(
          images: [...collection.images, ...newImages],
          hasMore: hasMore,
          currentPage: nextPage,
        );

        _collections[index] = updated;
      }
    } finally {
      _loadingCollectionIds.remove(collection.id);
      notifyListeners();
    }
  }
}

