typedef TripID = int;

enum TripVisibility { private, public }

class Trip {
  final TripID id;
  final String title;
  final String? summary;
  final DateTime startDate;
  final DateTime? endDate;
  final String? thumbnailUrl;
  final TripVisibility visibility;
  final DateTime createdAt;
  final DateTime? modifiedAt;

  const Trip({
    required this.id,
    required this.title,
    this.summary,
    required this.startDate,
    this.endDate,
    this.thumbnailUrl,
    required this.visibility,
    required this.createdAt,
    this.modifiedAt,
  });

  Trip copyWith({
    TripID? id,
    String? title,
    String? summary,
    DateTime? startDate,
    DateTime? endDate,
    String? thumbnailUrl,
    TripVisibility? visibility,
    DateTime? createdAt,
    DateTime? modifiedAt,
  }) => Trip(
    id: id ?? this.id,
    title: title ?? this.title,
    summary: summary ?? this.summary,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
    visibility: visibility ?? this.visibility,
    createdAt: createdAt ?? this.createdAt,
    modifiedAt: modifiedAt ?? this.modifiedAt,
  );
}
