import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vietrip/data/repository/trip_repo_impl.dart';
import 'package:vietrip/domain/model/trip.dart';
import 'package:vietrip/domain/repository/trip_repo.dart';

final tripsProvider = FutureProvider<List<Trip>>(
  (ref) => ref.read(tripRepoProvider).findAllTrips(),
);

final createTripNotifierProvider =
    AsyncNotifierProvider.autoDispose<CreateTripNotifier, Trip?>(
      () => CreateTripNotifier(),
    );

class CreateTripNotifier extends AutoDisposeAsyncNotifier<Trip?> {
  @override
  FutureOr<Trip?> build() => null;

  Future<void> createTrip(CreateTripOptions opts) async {
    final repo = ref.read(tripRepoProvider);
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => repo.createTrip(opts));
  }
}
