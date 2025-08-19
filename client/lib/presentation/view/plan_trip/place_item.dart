import 'package:flutter/material.dart';

class PlaceItemCard extends StatelessWidget {
  final PlaceItem place;

  const PlaceItemCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(13),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.horizontal(
            left: Radius.circular(16),
          ),
          child: Image.asset(
            place.image,
            width: 80,
            height: 80,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                place.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(place.subtitle, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text("${place.nights} nights"),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ],
    ),
  );
}

class AfterPlaceItemCard extends StatelessWidget {
  final String? distanceFromPrev;
  final VoidCallback onAdd;

  const AfterPlaceItemCard({
    super.key,
    this.distanceFromPrev,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (distanceFromPrev != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildButton(theme),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              distanceFromPrev!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      );
    } else {
      return Align(alignment: Alignment.centerLeft, child: _buildButton(theme));
    }
  }

  Widget _buildButton(ThemeData theme) => FilledButton(
    onPressed: onAdd,
    style: OutlinedButton.styleFrom(
      shape: const CircleBorder(),
      side: BorderSide(color: theme.colorScheme.primary),
      backgroundColor: theme.colorScheme.surface,
      foregroundColor: theme.colorScheme.primary,
    ),
    child: const Icon(Icons.add, size: 20),
  );
}

class PlaceItem {
  final String image;
  final String title;
  final String subtitle;
  final int nights;

  PlaceItem({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.nights,
  });
}

class PlaceItemSegment {
  final PlaceItem place;
  final String? distanceFromPrev;

  PlaceItemSegment({required this.place, required this.distanceFromPrev});
}
