import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  bool _showStudentIdToDriver = true;
  bool _campusEmailVerification = true;
  bool _tripHistoryProtection = true;

  @override
  Widget build(BuildContext context) {
    final account = URideSession.currentAccount.value;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryNavy,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'PRIVACY AND SECURITY',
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
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE7F1FB),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFC7DDF4)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.verified_user_rounded,
                    color: AppColors.primaryNavy,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Verified Campus Account',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'ID ${account.studentId} • ${account.email}',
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
                    activeColor: AppColors.primaryNavy,
                    title: const Text(
                      'Display Student ID on Boarding Pass',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Allows shuttle drivers to verify student eligibility',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _showStudentIdToDriver,
                    onChanged: (val) =>
                        setState(() => _showStudentIdToDriver = val),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  SwitchListTile(
                    activeColor: AppColors.primaryNavy,
                    title: const Text(
                      'School Email Login Lock',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Require verified student credentials for bookings',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _campusEmailVerification,
                    onChanged: (val) =>
                        setState(() => _campusEmailVerification = val),
                  ),
                  const Divider(height: 1, color: AppColors.borderLight),
                  SwitchListTile(
                    activeColor: AppColors.primaryNavy,
                    title: const Text(
                      'Private Trip Logs',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.primaryNavy,
                      ),
                    ),
                    subtitle: const Text(
                      'Keep booking history visible only to your account',
                      style: TextStyle(fontSize: 12),
                    ),
                    value: _tripHistoryProtection,
                    onChanged: (val) =>
                        setState(() => _tripHistoryProtection = val),
                  ),
                ],
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Security settings updated.'),
                  ),
                );
                Navigator.of(context).pop();
              },
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}