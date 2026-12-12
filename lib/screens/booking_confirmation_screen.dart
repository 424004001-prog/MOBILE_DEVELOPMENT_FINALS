import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'cancel_booking_screen.dart';
import 'main_shell.dart';
import 'trip_details_screen.dart';

class BookingConfirmationScreen extends StatefulWidget {
  final BookingRecord booking;
  final ValueChanged<BookingRecord>? onBookingUpdated;

  const BookingConfirmationScreen({
    super.key,
    required this.booking,
    this.onBookingUpdated,
  });

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  late BookingRecord _booking;

  @override
  void initState() {
    super.initState();
    _booking = widget.booking;
  }

  String _formatFare(double fare) {
    final isWhole = fare == fare.roundToDouble();
    return isWhole ? 'P${fare.toInt()}' : 'P${fare.toStringAsFixed(2)}';
  }

  void _openTripDetails() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TripDetailsScreen(booking: _booking),
      ),
    );
  }

  void _backToHome() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const MainShell(initialIndex: 0),
      ),
      (route) => false,
    );
  }

  Future<void> _handleCancelBooking() async {
    final cancelled = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CancelBookingScreen(booking: _booking),
      ),
    );

    if (cancelled == true && mounted) {
      setState(() {
        _booking = BookingRecord(
          refNo: _booking.refNo,
          route: _booking.route,
          pickupLocation: _booking.pickupLocation,
          destination: _booking.destination,
          dateLabel: _booking.dateLabel,
          timeLabel: _booking.timeLabel,
          seatNo: _booking.seatNo,
          fare: _booking.fare,
          paymentMethod: _booking.paymentMethod,
          status: BookingStatus.cancelled,
        );
      });
      widget.onBookingUpdated?.call(_booking);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking cancelled.'),
        ),
      );
      _backToHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCancelled = _booking.status == BookingStatus.cancelled;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Top confirmation icon badge
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: isCancelled
                      ? const Color(0xFFFDECEC)
                      : AppColors.successBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isCancelled ? Icons.close_rounded : Icons.check_rounded,
                  size: 36,
                  color: isCancelled
                      ? const Color(0xFFB42318)
                      : AppColors.successText,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                isCancelled ? 'Booking Cancelled' : 'Booking Confirm!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primaryNavy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isCancelled
                    ? 'Your seat reservation has been released.'
                    : 'Your seat has been reserved.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 20),

              // Route & Time Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderLight),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryNavy.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 56,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.directions_bus_rounded,
                            color: AppColors.primaryNavy,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _booking.route.routeBadge,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primaryNavy,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _booking.route.title,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1, color: AppColors.borderLight),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _booking.timeLabel,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        Text(
                          _formatFare(_booking.fare),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pickup: ${_booking.pickupLocation}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Drop-Off: ${_booking.destination}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // View Trip Details Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD9EBFC),
                    foregroundColor: AppColors.primaryNavy,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onPressed: _openTripDetails,
                  child: const Text('View Trip Details'),
                ),
              ),
              const SizedBox(height: 16),

              // Booking Summary Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Booking Summary',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_booking.route.routeBadge} - ${_booking.route.title}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Pickup: ${_booking.pickupLocation}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Destination: ${_booking.destination}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Ref. No. ${_booking.refNo}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1, color: AppColors.borderLight),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Fare',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          _formatFare(_booking.fare),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Primary CTA: Back to Home
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _backToHome,
                  child: const Text('Back to Home'),
                ),
              ),
              const SizedBox(height: 10),

              // High-contrast Cancel Booking button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFDECEC),
                    foregroundColor: const Color(0xFFB42318),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(color: Color(0xFFF3C2C2)),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  onPressed: isCancelled ? null : _handleCancelBooking,
                  child: Text(
                    isCancelled ? 'Booking Cancelled' : 'Cancel Booking',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}