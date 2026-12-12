import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';

class RouteDetailsScreen extends StatefulWidget {
  final ShuttleRoute route;
  final ScheduleSlot? selectedSlot;
  final String? pickupLocation;
  final String? destination;
  final ValueChanged<BookingRecord>? onBookingCreated;

  const RouteDetailsScreen({
    super.key,
    required this.route,
    this.selectedSlot,
    this.pickupLocation,
    this.destination,
    this.onBookingCreated,
  });

  @override
  State<RouteDetailsScreen> createState() => _RouteDetailsScreenState();
}

class _RouteDetailsScreenState extends State<RouteDetailsScreen> {
  final MapController _mapController = MapController();

  static const List<LatLng> _routePoints = [
    LatLng(14.6019, 120.9717), // KP Tower - Divisoria
    LatLng(14.6034, 120.9822), // Recto Ave.
    LatLng(14.5997, 120.9905), // Mendiola St.
    LatLng(14.5985, 120.9936), // NTC Main (J. Nepomuceno St.)
  ];

  static const List<_StopItem> _stops = [
    _StopItem(
      title: 'KP Tower - Divisoria',
      subtitle: 'Recto Ave, San Nicolas, Manila, 1010 Metro Manila',
      point: LatLng(14.6019, 120.9717),
      isEndpoint: true,
    ),
    _StopItem(
      title: 'Recto Ave.',
      subtitle: 'C.M. Recto Avenue, Quiapo, Manila',
      point: LatLng(14.6034, 120.9822),
    ),
    _StopItem(
      title: 'Mendiola',
      subtitle: 'Mendiola Street, San Miguel, Manila',
      point: LatLng(14.5997, 120.9905),
    ),
    _StopItem(
      title: 'NTC Main',
      subtitle: '629 J. Nepomuceno Street, Quiapo, Manila',
      point: LatLng(14.5985, 120.9936),
      isDestination: true,
    ),
  ];

  String _formatFare(double fare) {
    final isWhole = fare == fare.roundToDouble();
    return isWhole ? 'P${fare.toInt()}' : 'P${fare.toStringAsFixed(2)}';
  }

  void _focusStop(LatLng point) {
    _mapController.move(point, 16.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 230,
              width: double.infinity,
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _mapController,
                    options: const MapOptions(
                      initialCenter: LatLng(14.6010, 120.9825),
                      initialZoom: 15.2,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.uride.campus_transit',
                      ),
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: _routePoints,
                            strokeWidth: 4.5,
                            color: const Color(0xFF4F46E5),
                          ),
                        ],
                      ),
                      MarkerLayer(
                        markers: [
                          for (int i = 0; i < _stops.length; i++)
                            Marker(
                              point: _stops[i].point,
                              width: 34,
                              height: 34,
                              child: GestureDetector(
                                onTap: () => _focusStop(_stops[i].point),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: _stops[i].isDestination
                                        ? AppColors.primaryNavy
                                        : Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.primaryNavy,
                                      width: 2.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.18),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    _stops[i].isDestination
                                        ? Icons.location_on_rounded
                                        : Icons.directions_bus_rounded,
                                    size: 17,
                                    color: _stops[i].isDestination
                                        ? Colors.white
                                        : AppColors.primaryNavy,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 14, top: 10),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(
                            Icons.chevron_left_rounded,
                            color: AppColors.primaryNavy,
                            size: 26,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'Live Corridor Track',
                            style: TextStyle(
                              fontSize: 10,
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Distance ${widget.route.distance}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.primaryNavy,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryNavy,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            widget.route.routeBadge,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.route.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Passes through: Divisoria > Recto > Mendiola > NTC Main',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Column(
                      children: [
                        for (int i = 0; i < _stops.length; i++)
                          _StopTimelineRow(
                            stop: _stops[i],
                            showConnector: i < _stops.length - 1,
                            onTap: () => _focusStop(_stops[i].point),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.borderLight),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _MetricColumn(
                            label: 'Fare',
                            value: _formatFare(widget.route.fare),
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.borderLight,
                        ),
                        Expanded(
                          child: _MetricColumn(
                            label: 'Est. Travel Time',
                            value: widget.route.estTravelTime,
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 32,
                          color: AppColors.borderLight,
                        ),
                        Expanded(
                          child: _MetricColumn(
                            label: 'Total Stops',
                            value: '${_stops.length}',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StopItem {
  final String title;
  final String subtitle;
  final LatLng point;
  final bool isEndpoint;
  final bool isDestination;

  const _StopItem({
    required this.title,
    required this.subtitle,
    required this.point,
    this.isEndpoint = false,
    this.isDestination = false,
  });
}

class _StopTimelineRow extends StatelessWidget {
  final _StopItem stop;
  final bool showConnector;
  final VoidCallback onTap;

  const _StopTimelineRow({
    required this.stop,
    required this.showConnector,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 24,
              child: Column(
                children: [
                  Icon(
                    stop.isDestination
                        ? Icons.location_on_rounded
                        : Icons.radio_button_checked_rounded,
                    size: 18,
                    color: stop.isDestination
                        ? AppColors.primaryNavy
                        : stop.isEndpoint
                            ? AppColors.primaryNavy
                            : AppColors.accentBlue,
                  ),
                  if (showConnector)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 3),
                        color: const Color(0xFFB7D4F2),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: showConnector ? 14 : 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stop.title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      stop.subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  final String label;
  final String value;

  const _MetricColumn({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textMuted,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryNavy,
          ),
        ),
      ],
    );
  }
}