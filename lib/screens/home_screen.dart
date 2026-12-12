import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'available_routes_screen.dart';
import 'route_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final String pickupLocation;
  final String destination;
  final ValueChanged<String>? onPickupChanged;
  final ValueChanged<String>? onDestinationChanged;
  final VoidCallback? onSearchRoutes;
  final ValueChanged<int>? onQuickTabJump;
  final ValueChanged<BookingRecord>? onBookingCreated;

  const HomeScreen({
    super.key,
    this.pickupLocation = 'Divisoria',
    this.destination = 'NTC Main',
    this.onPickupChanged,
    this.onDestinationChanged,
    this.onSearchRoutes,
    this.onQuickTabJump,
    this.onBookingCreated,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late String _pickup;
  late String _destination;

  final List<String> _stops = const [
    'Divisoria',
    'Recto / Avenida',
    'Legarda',
    'Mendiola',
    'NTC Main',
  ];

  @override
  void initState() {
    super.initState();
    _pickup = widget.pickupLocation;
    _destination = widget.destination;
  }

  @override
  void didUpdateWidget(covariant HomeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pickupLocation != widget.pickupLocation) {
      _pickup = widget.pickupLocation;
    }
    if (oldWidget.destination != widget.destination) {
      _destination = widget.destination;
    }
  }

  void _emitBookingCreated(BookingRecord record) {
    if (widget.onBookingCreated != null) {
      widget.onBookingCreated!(record);
      return;
    }
    setState(() {
      MockData.bookings.insert(0, record);
    });
  }

  Future<void> _selectStop({required bool isPickup}) async {
    final currentVal = isPickup ? _pickup : _destination;
    final chosen = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isPickup ? 'Select Pickup Location' : 'Select Destination',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryNavy,
                ),
              ),
              const SizedBox(height: 10),
              ..._stops.map(
                (stop) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    stop == currentVal
                        ? Icons.radio_button_checked_rounded
                        : Icons.radio_button_off_rounded,
                    color: AppColors.primaryNavy,
                  ),
                  title: Text(
                    stop,
                    style: TextStyle(
                      fontWeight: stop == currentVal
                          ? FontWeight.w800
                          : FontWeight.w600,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  onTap: () => Navigator.of(ctx).pop(stop),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (chosen != null) {
      setState(() {
        if (isPickup) {
          _pickup = chosen;
        } else {
          _destination = chosen;
        }
      });
      if (isPickup) {
        widget.onPickupChanged?.call(chosen);
      } else {
        widget.onDestinationChanged?.call(chosen);
      }
    }
  }

  void _handleSearchRoutes() {
    if (widget.onSearchRoutes != null) {
      widget.onSearchRoutes!();
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AvailableRoutesScreen(
          pickupLocation: _pickup,
          destination: _destination,
          onSelectionUpdated: (ShuttleRoute selectedRoute, ScheduleSlot selectedSlot) {
            setState(() {
              _pickup = selectedRoute.title;
              _destination = selectedSlot.departureTime;
            });
            widget.onPickupChanged?.call(selectedRoute.title);
            widget.onDestinationChanged?.call(selectedSlot.departureTime);
          },
          onBookingCreated: _emitBookingCreated,
        ),
      ),
    );
  }

  void _openFeaturedRouteCard(ShuttleRoute route, ScheduleSlot slot) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RouteDetailsScreen(
          route: route,
          selectedSlot: slot,
          pickupLocation: _pickup,
          destination: _destination,
          onBookingCreated: _emitBookingCreated,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ShuttleRoute featuredRoute = MockData.routes.first;
    final ScheduleSlot firstSlot = featuredRoute.schedules.first;
    final activeBooking = MockData.bookings
        .where((b) => b.status == BookingStatus.upcoming)
        .cast<BookingRecord?>()
        .firstWhere((b) => b != null, orElse: () => null);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primaryNavy, Color(0xFF1464AA)],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.directions_bus_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'URIDE CAMPUS TRANSIT',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ValueListenableBuilder<StudentAccount>(
                          valueListenable: URideSession.currentAccount,
                          builder: (context, account, _) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'ID: ${account.studentId}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ValueListenableBuilder<StudentAccount>(
                      valueListenable: URideSession.currentAccount,
                      builder: (context, account, _) {
                        return Text(
                          'Good Day, ${account.firstName}!',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Where are you heading for classes today?',
                      style: TextStyle(
                        color: Color(0xFFDCEBFA),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.borderLight),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryNavy.withValues(alpha: 0.06),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _LocationSelectorTile(
                          label: 'Pickup Location',
                          value: _pickup,
                          icon: Icons.radio_button_checked_rounded,
                          iconColor: AppColors.primaryNavy,
                          onTap: () => _selectStop(isPickup: true),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8),
                          child: Divider(height: 1, color: AppColors.borderLight),
                        ),
                        _LocationSelectorTile(
                          label: 'Destination',
                          value: _destination,
                          icon: Icons.location_on_rounded,
                          iconColor: const Color(0xFF1E88E5),
                          onTap: () => _selectStop(isPickup: false),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _handleSearchRoutes,
                          icon: const Icon(Icons.search_rounded, size: 19),
                          label: const Text('Search Routes'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7F1FB),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFC7DDF4)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryNavy,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'STUDENT FARE • ₱15',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Safe Rides for Students',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primaryNavy,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Verified campus shuttles with reserved seats and instant pass confirmation.',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.shield_rounded,
                            color: AppColors.primaryNavy,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (activeBooking != null) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Upcoming Shuttle',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        TextButton(
                          onPressed: () => widget.onQuickTabJump?.call(1),
                          child: const Text('See All'),
                        ),
                      ],
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.confirmation_number_outlined,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${activeBooking.route.routeBadge} • ${activeBooking.timeLabel}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryNavy,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${activeBooking.pickupLocation} → ${activeBooking.destination}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            'Seat #${activeBooking.seatNo}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primaryNavy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  const Text(
                    'Popular Campus Route',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: () => _openFeaturedRouteCard(featuredRoute, firstSlot),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.borderLight),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryNavy,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              featuredRoute.routeBadge,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  featuredRoute.title,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryNavy,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${featuredRoute.estTravelTime} • ${featuredRoute.distance}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 15,
                            color: AppColors.primaryNavy,
                          ),
                        ],
                      ),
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

class _LocationSelectorTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _LocationSelectorTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}