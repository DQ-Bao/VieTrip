import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vietrip/domain/model/trip.dart';
import 'package:vietrip/presentation/view/plan_trip/place_item.dart';
import 'package:vietrip/shared/ext.dart';

class PlanTripScreen extends StatefulWidget {
  final Trip trip;

  const PlanTripScreen({super.key, required this.trip});

  @override
  State<StatefulWidget> createState() => _PlanTripScreenState();
}

class _PlanTripScreenState extends State<PlanTripScreen> {
  final List<PlaceItemSegment> _segments = [];
  int _cnt = 0;

  void _addPlaceAt(int idx) {
    if (idx > _segments.length) return;
    setState(() {
      _segments.insert(
        idx,
        PlaceItemSegment(
          place: PlaceItem(
            image: "assets/default_trip.jpg",
            title: "New Place $_cnt",
            subtitle: "Thu 1$_cnt Aug – Sat 2$_cnt Aug",
            nights: _cnt,
          ),
          distanceFromPrev: "$_cnt km • 0${_cnt}h 12m",
        ),
      );
      _cnt++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: _buildAppBar(context, widget.trip.title),
      endDrawer: _buildDrawer(context),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.topLeft,
                child: Container(
                  margin: const EdgeInsets.only(left: 49),
                  width: 2,
                  color: Colors.grey,
                ),
              ),
            ),
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          Icons.home,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Trip started",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            DateFormat(
                              "E d MMM y",
                            ).format(widget.trip.startDate),
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                for (int i = 0; i < _segments.length; i++) ...[
                  if (i > 0) ...[
                    const SizedBox(height: 8),
                    AfterPlaceItemCard(
                      distanceFromPrev: _segments[i].distanceFromPrev,
                      onAdd: () => _addPlaceAt(i),
                    ),
                    const SizedBox(height: 8),
                  ],
                  PlaceItemCard(place: _segments[i].place),
                ],
                if (_segments.isNotEmpty) const SizedBox(height: 8),

                AfterPlaceItemCard(onAdd: () => _addPlaceAt(_segments.length)),
                const SizedBox(height: 24),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          Icons.flag,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Trip finishes",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            widget.trip.endDate == null
                                ? "Forever"
                                : DateFormat(
                                    "E d MMM y",
                                  ).format(widget.trip.endDate!),
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context, String title) => AppBar(
    backgroundColor: Theme.of(context).colorScheme.surface,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 2,
    shadowColor: Theme.of(context).colorScheme.shadow,
    title: Text(
      widget.trip.title,
      style: TextStyle(fontWeight: FontWeight.w600),
    ),
    leading: IconButton(
      onPressed: () => Navigator.of(context).pop(),
      icon: Icon(Icons.arrow_back),
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Builder(
          builder: (context) => EndDrawerButton(
            onPressed: () => Scaffold.of(context).openEndDrawer(),
          ),
        ),
      ),
    ],
  );

  Drawer _buildDrawer(BuildContext context) => Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: widget.trip.thumbnailImage,
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withAlpha(128),
                BlendMode.darken,
              ),
            ),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Text(
              widget.trip.title,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text("Home"),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.settings),
          title: const Text("Settings"),
          onTap: () {},
        ),
      ],
    ),
  );
}
