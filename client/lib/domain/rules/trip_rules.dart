class TripRules {
  static TripValidationError? validateTitle(String? title) {
    if (title == null || title.trim().isEmpty) return TripTitleEmpty();
    return null;
  }

  static TripValidationError? validateStartDate(DateTime? startDate) {
    if (startDate == null || startDate.isBefore(DateTime.now())) {
      return TripStartDateNotFuture();
    }
    return null;
  }

  static TripValidationError? validateEndDate(
    DateTime? endDate,
    DateTime startDate,
  ) {
    if (endDate != null && endDate.isBefore(startDate)) {
      return TripEndDateBeforeStartDate();
    }
    return null;
  }
}

sealed class TripValidationError {
  const TripValidationError();
  String get message;
}

class TripTitleEmpty extends TripValidationError {
  @override
  String get message => "Trip title is required";
}

class TripStartDateNotFuture extends TripValidationError {
  @override
  String get message => "Start date must be in the future";
}

class TripEndDateBeforeStartDate extends TripValidationError {
  @override
  String get message => "End date can not be before start date";
}
