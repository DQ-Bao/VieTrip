import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vietrip/data/local/db_helper.dart';
import 'package:vietrip/domain/model/trip.dart';
import 'package:vietrip/domain/repository/trip_repo.dart';

final tripRepoProvider = Provider<TripRepo>(
  (ref) => TripRepoImpl(helper: ref.read(dbHelperProvider)),
);

class TripRepoImpl implements TripRepo {
  final DatabaseHelper helper;
  static final _tableName = "trips";

  TripRepoImpl({required this.helper});

  @override
  Future<Trip?> createTrip(CreateTripOptions opts) async {
    final db = await helper.database;
    final createdAt = DateTime.now();
    final id = await db.insert(_tableName, opts.toMap(createdAt));
    return id == 0 ? null : opts.toTrip(id, createdAt);
  }

  @override
  Future<List<Trip>> findAllTrips() async {
    final db = await helper.database;
    final result = await db.query(_tableName, orderBy: "id desc");
    return result.map((m) => m.toTrip()).toList(growable: false);
  }

  @override
  Future<Trip?> findTripById(TripID id) async {
    final db = await helper.database;
    final result = await db.query(_tableName, where: "id = ?", whereArgs: [id]);
    if (result.isEmpty) return null;
    return result.first.toTrip();
  }

  @override
  Future<Trip> updateTrip(Trip trip, UpdateTripOptions opts) async {
    final db = await helper.database;
    final modifiedAt = DateTime.now();
    await db.update(
      _tableName,
      opts.toMap(modifiedAt),
      where: "id = ?",
      whereArgs: [trip.id],
    );
    return opts.toTrip(trip, modifiedAt);
  }

  @override
  Future<TripID> deleteTrip(TripID id) async {
    final db = await helper.database;
    await db.delete(_tableName, where: "id = ?", whereArgs: [id]);
    return id;
  }
}

extension CreateTripOptionsSerializer on CreateTripOptions {
  Map<String, dynamic> toMap(DateTime createdAt) => {
    "title": title,
    "summary": summary,
    "start_date": startDate.toIso8601String(),
    "end_date": endDate?.toIso8601String(),
    "thumbnail": thumbnail?.path,
    "visibility": visibility == TripVisibility.private ? "private" : "public",
    "created_at": createdAt.toIso8601String(),
  };

  Trip toTrip(TripID id, DateTime createdAt) => Trip(
    id: id,
    title: title,
    summary: summary,
    startDate: startDate,
    endDate: endDate,
    thumbnailUrl: thumbnail?.path,
    visibility: visibility,
    createdAt: createdAt,
  );
}

extension UpdateTripOptionsSerializer on UpdateTripOptions {
  Map<String, dynamic> toMap(DateTime modifiedAt) => {
    "title": title,
    "summary": summary,
    "start_date": startDate.toIso8601String(),
    "end_date": endDate?.toIso8601String(),
    "thumbnail": thumbnail?.path,
    "visibility": visibility == TripVisibility.private ? "private" : "public",
    "modified_at": modifiedAt.toIso8601String(),
  };

  Trip toTrip(Trip trip, DateTime modifiedAt) => trip.copyWith(
    title: title,
    summary: summary,
    startDate: startDate,
    endDate: endDate,
    thumbnailUrl: thumbnail?.path,
    visibility: visibility,
    modifiedAt: modifiedAt,
  );
}

extension TripDeserializer on Map<String, dynamic> {
  Trip toTrip() => Trip(
    id: this["id"] as TripID,
    title: this["title"] as String,
    summary: this["summary"] as String?,
    startDate: DateTime.parse(this["start_date"] as String),
    endDate: this["end_date"] != null
        ? DateTime.tryParse(this["end_date"] as String)
        : null,
    thumbnailUrl: this["thumbnail"] as String?,
    visibility: (this["visibility"] as String?) == "private"
        ? TripVisibility.private
        : TripVisibility.public,
    createdAt: DateTime.parse(this["created_at"] as String),
  );
}
