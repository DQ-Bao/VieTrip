import 'dart:io';

import 'package:vietrip/domain/model/trip.dart';

abstract class TripRepo {
  Future<Trip?> createTrip(CreateTripOptions opts);
  Future<List<Trip>> findAllTrips();
  Future<Trip?> findTripById(TripID id);
  Future<Trip> updateTrip(Trip trip, UpdateTripOptions opts);
  Future<TripID> deleteTrip(TripID id);
}

class CreateTripOptions {
  final String title;
  final String? summary;
  final DateTime startDate;
  final DateTime? endDate;
  final File? thumbnail;
  final TripVisibility visibility;

  CreateTripOptions({
    required this.title,
    this.summary,
    required this.startDate,
    this.endDate,
    this.thumbnail,
    this.visibility = TripVisibility.public,
  });
}

class UpdateTripOptions {
  final String title;
  final String? summary;
  final DateTime startDate;
  final DateTime? endDate;
  final File? thumbnail;
  final TripVisibility visibility;

  UpdateTripOptions({
    required this.title,
    this.summary,
    required this.startDate,
    this.endDate,
    this.thumbnail,
    this.visibility = TripVisibility.public,
  });
}
