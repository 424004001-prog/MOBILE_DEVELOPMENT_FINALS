import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  bool _departureReminders = true;
  bool _pickupArrivalAlerts = true;
  bool _seatConfirmationAlerts = true;
  bool _campusAnnouncements = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'NOTIFICATIONS',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Customize how URide notifies you about upcoming campus shuttle schedules.',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textMuted,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    activeThumbColor: AppColors.primaryNavy,
                    title: const Text(
                      'Departure Reminders',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Remind me 10 minutes before shuttle departure',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _departureReminders,
                    onChanged: (val) =>
                        setState(() => _departureReminders = val),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  SwitchListTile(
                    activeThumbColor: AppColors.primaryNavy,
                    title: const Text(
                      'Shuttle Arrival Alerts',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Notify when shuttle is approaching pickup stop',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _pickupArrivalAlerts,
                    onChanged: (val) =>
                        setState(() => _pickupArrivalAlerts = val),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  SwitchListTile(
                    activeThumbColor: AppColors.primaryNavy,
                    title: const Text(
                      'Seat Reservation Receipts',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Send instant confirmation for booked seats',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _seatConfirmationAlerts,
                    onChanged: (val) =>
                        setState(() => _seatConfirmationAlerts = val),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  SwitchListTile(
                    activeThumbColor: AppColors.primaryNavy,
                    title: const Text(
                      'Campus Transit Advisories',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Route reroutes, weather notices, and school advisories',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _campusAnnouncements,
                    onChanged: (val) =>
                        setState(() => _campusAnnouncements = val),
                  ),
                ],
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Notification preferences saved.'),
                  ),
                );
                Navigator.of(context).pop();
              },
              child: const Text('Save Preferences'),
            ),
          ],
        ),
      ),
    );
  }
}