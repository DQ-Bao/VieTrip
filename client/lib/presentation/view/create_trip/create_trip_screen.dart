import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vietrip/domain/model/trip.dart';
import 'package:vietrip/domain/repository/trip_repo.dart';
import 'package:vietrip/domain/rules/trip_rules.dart';
import 'package:vietrip/presentation/notifier/trip_notifiers.dart';
import 'package:vietrip/presentation/view/create_trip/fake_trip_detail_screen.dart';
import 'package:vietrip/presentation/view/create_trip/set_trip_visibility_modal.dart';
import 'package:vietrip/presentation/view/create_trip/thumbnail_picker.dart';
import 'package:vietrip/presentation/view/create_trip/trip_dates_picker.dart';

class CreateTripScreen extends ConsumerStatefulWidget {
  const CreateTripScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CreateTripScreenState();
}

class _CreateTripScreenState extends ConsumerState<CreateTripScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _summaryController = TextEditingController();
  DateTime _startDate = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );
  DateTime? _endDate;
  File? _thumbnailImage;
  TripVisibility _visibility = TripVisibility.public;

  void _pickVisibility() {
    FocusManager.instance.primaryFocus?.unfocus();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SetTripVisibilityModal(
        initial: _visibility,
        onChanged: (value) => setState(() => _visibility = value),
      ),
    );
  }

  void _createTrip() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      ref
          .read(createTripNotifierProvider.notifier)
          .createTrip(
            CreateTripOptions(
              title: _titleController.text.trim(),
              summary: _summaryController.text.trim(),
              startDate: _startDate,
              endDate: _endDate,
              thumbnail: _thumbnailImage,
              visibility: _visibility,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(createTripNotifierProvider);
    ref.listen(createTripNotifierProvider, (prev, next) {
      if (!next.isLoading && next.hasError) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error.toString())));
      }

      final wasLoading = prev?.isLoading ?? false;
      final success = next is AsyncData<Trip?> && next.value != null;
      if (wasLoading && success) {
        final trip = next.value!;
        ref.invalidate(tripsProvider);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => FakeTripDetailScreen(trip: trip)),
        );
      }
    });
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Theme.of(context).colorScheme.surface,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "New trip",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ThumbnailPicker(
                  image: _thumbnailImage,
                  onPicked: (image) => setState(() => _thumbnailImage = image),
                ),
                const SizedBox(height: 20),

                TripDatesPicker(
                  startDate: _startDate,
                  endDate: _endDate,
                  onStartDateChanged: (value) =>
                      setState(() => _startDate = value),
                  onEndDateChanged: (value) => setState(() => _endDate = value),
                ),
                const SizedBox(height: 20),

                // Trip Title
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Text(
                          "Name your trip",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "*",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: TextFormField(
                      controller: _titleController,
                      decoration: InputDecoration(
                        hintText: "Enter your trip name",
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) =>
                          TripRules.validateTitle(value)?.message,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Trip Summary
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 6),
                    child: Text(
                      "Add a short summary",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _summaryController,
                          onChanged: (value) => setState(() {}),
                          maxLines: 3,
                          decoration: const InputDecoration(
                            hintText: "What will this trip be about?",
                            border: InputBorder.none,
                            isCollapsed: true,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: ValueListenableBuilder<TextEditingValue>(
                            valueListenable: _summaryController,
                            builder: (_, value, _) => Text(
                              "${value.text.length}",
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Trip Visibility
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: _pickVisibility,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          const Icon(Icons.visibility),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Visibility",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "${_visibility.label()} · ${_visibility.description()}",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.black87),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.fromLTRB(
          20,
          10,
          20,
          MediaQuery.of(context).viewInsets.bottom + 12,
        ),
        child: SizedBox(
          height: 50,
          child: FilledButton.icon(
            onPressed: state.isLoading ? null : _createTrip,
            icon: const Icon(Icons.check_circle_outline),
            label: const Text(
              "Create trip",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _summaryController.dispose();
    super.dispose();
  }
}
