import 'dart:io';

import 'package:flutter/material.dart';
import 'package:vietrip/domain/model/trip.dart';

extension TripUIExt on Trip {
  ImageProvider get thumbnailImage {
    if (thumbnailUrl == null) {
      return const AssetImage("assets/default_trip.jpg");
    } else if (thumbnailUrl!.startsWith("http")) {
      return NetworkImage(thumbnailUrl!);
    } else {
      return FileImage(File(thumbnailUrl!));
    }
  }
}
