import 'package:flutter/material.dart';
import 'package:vietrip/domain/model/trip.dart';

// TODO: Wire this to i18n
extension TripVisibilityUI on TripVisibility {
  String label() {
    switch (this) {
      case TripVisibility.private:
        return "Private";
      case TripVisibility.public:
        return "Public";
    }
  }

  String description() {
    switch (this) {
      case TripVisibility.private:
        return "Only you and invited members can view this trip.";
      case TripVisibility.public:
        return "Anyone can view this trip.";
    }
  }
}

class SetTripVisibilityModal extends StatefulWidget {
  final TripVisibility initial;
  final ValueChanged<TripVisibility> onChanged;

  const SetTripVisibilityModal({
    super.key,
    required this.initial,
    required this.onChanged,
  });

  @override
  State<StatefulWidget> createState() => _SetTripVisibilityModalState();
}

class _SetTripVisibilityModalState extends State<SetTripVisibilityModal> {
  late TripVisibility _selected = widget.initial;

  void _select(TripVisibility value) {
    setState(() => _selected = value);
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 12),
        Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 16),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Trip visibility",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(height: 12),
        RadioListTile<TripVisibility>(
          value: TripVisibility.private,
          groupValue: _selected,
          onChanged: (v) => _select(v!),
          title: Text(
            TripVisibility.private.label(),
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(TripVisibility.private.description()),
          isThreeLine: true,
        ),
        RadioListTile<TripVisibility>(
          value: TripVisibility.public,
          groupValue: _selected,
          onChanged: (v) => _select(v!),
          title: Text(
            TripVisibility.public.label(),
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(TripVisibility.public.description()),
          isThreeLine: true,
        ),
        const SizedBox(height: 8),
      ],
    ),
  );
}
