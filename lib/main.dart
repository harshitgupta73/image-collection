import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/collection_provider.dart';
import 'widgets/collection_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CollectionProvider()..initCollections(),
        ),
      ],
      child: MaterialApp(
        title: 'Collections Assignment',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
          cardTheme: CardThemeData(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        ),
        home: const CollectionsScreen(),
      ),
    );
  }
}

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CollectionProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Collections'),
        centerTitle: true,
      ),
      body: provider.isLoadingInitial
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => provider.refreshAll(),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: provider.collections.length,
                itemBuilder: (context, index) {
                  final collection = provider.collections[index];
                  final isExpanded = provider.expandedIndex == index;
                  return CollectionCard(
                    collection: collection,
                    isExpanded: isExpanded,
                    onTap: () => provider.toggleExpanded(index),
                    onLoadMore: isExpanded
                        ? () => provider.loadNextPageFor(index)
                        : null,
                  );
                },
              ),
            ),
    );
  }
}
