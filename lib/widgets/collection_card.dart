import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/collection.dart';

class CollectionCard extends StatelessWidget {
  const CollectionCard({
    super.key,
    required this.collection,
    required this.isExpanded,
    required this.onTap,
    this.onLoadMore,
  });

  final CollectionModel collection;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final images = collection.images;

    // Logic for horizontal preview row [cite: 24]
    final previewImages = images.take(3).toList();
    final remainingCount = images.length > previewImages.length ? images.length - previewImages.length : 0;

    return Column(
      children: [
        GestureDetector(
          onTap: onTap, // Requirement: Tapping expands/collapses [cite: 30]
          child: Card(
            elevation: 4, // Requirement: Elevation [cite: 27]
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // Requirement: Rounded corners [cite: 27]
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          collection.title,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
        AnimatedCrossFade(
          crossFadeState: isExpanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: const Duration(milliseconds: 250), // Requirement: Smooth animation [cite: 34]
          firstChild: _ExpandedContent(
            images: images,
            onLoadMore: onLoadMore,
            hasMore: collection.hasMore,
          ),
          secondChild: const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _ExpandedContent extends StatelessWidget {
  const _ExpandedContent({
    required this.images,
    required this.hasMore,
    this.onLoadMore,
  });

  final List<String> images;
  final bool hasMore;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180, // Fixed height needed for horizontal list
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal, // Makes it scrollable row-wise
        itemCount: images.length + (hasMore ? 1 : 0),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          if (index == images.length) {
            return Center(
              child: TextButton.icon(
                onPressed: onLoadMore,
                icon: const Icon(Icons.expand_more),
                label: const Text('Load more'),
              ),
            );
          }

          return Container(
            width: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.grey.shade200,
            ),
            clipBehavior: Clip.antiAlias,
            child: CachedNetworkImage(
              imageUrl: images[index],
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => const Icon(Icons.broken_image),
            ),
          );
        },
      ),
    );
  }
}