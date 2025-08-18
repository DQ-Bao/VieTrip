import 'dart:io';

import 'package:flutter/material.dart';
import 'package:vietrip/domain/model/trip.dart';

class FakeTripDetailScreen extends StatelessWidget {
  final Trip trip;

  const FakeTripDetailScreen({super.key, required this.trip});

  String _formatDate(DateTime date) =>
      "${date.year}-${date.month}-${date.day}-${date.hour}:${date.minute}:${date.second}";

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      surfaceTintColor: Colors.transparent,
      backgroundColor: Theme.of(context).colorScheme.surface,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text(
        "Trip Detail",
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail
          if (trip.thumbnailUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(
                File(trip.thumbnailUrl!),
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            )
          else
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/default_trip.jpg",
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: 20),

          // Title
          Text(
            trip.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          // Summary
          if (trip.summary != null && trip.summary!.isNotEmpty)
            Text(trip.summary!, style: Theme.of(context).textTheme.bodyMedium),
          if (trip.summary != null) const SizedBox(height: 16),

          // Dates
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 18),
              const SizedBox(width: 8),
              Text(
                _formatDate(trip.startDate),
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              if (trip.endDate != null) ...[
                const SizedBox(width: 6),
                const Text("–"),
                const SizedBox(width: 6),
                Text(
                  _formatDate(trip.endDate!),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),

          // Visibility
          Row(
            children: [
              Icon(
                trip.visibility == TripVisibility.public
                    ? Icons.public
                    : Icons.lock,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                trip.visibility.name.toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Metadata
          Text(
            "Created: ${_formatDate(trip.createdAt)}",
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (trip.modifiedAt != null)
            Text(
              "Last modified: ${_formatDate(trip.modifiedAt!)}",
              style: Theme.of(context).textTheme.bodySmall,
            ),
        ],
      ),
    ),
  );
}
