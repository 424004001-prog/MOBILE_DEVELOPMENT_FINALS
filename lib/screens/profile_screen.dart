import 'package:flutter/material.dart';
import '../models/uride_models.dart';
import '../theme/app_theme.dart';
import 'edit_profile_screen.dart';
import 'intro_screen.dart';
import 'notification_settings_screen.dart';
import 'payment_methods_screen.dart';
import 'privacy_security_screen.dart';
import 'saved_routes_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _selectedPaymentMethod = 'GCash';
  List<String> _savedRoutes = [
    'Route 1: Divisoria → NTC Main',
    'Route 2: Sampaloc → NTC Main',
  ];

  Future<void> _navigateToMenu(String title) async {
    switch (title) {
      case 'Edit Profile':
        await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const EditProfileScreen()),
        );
        break;
      case 'Payment Methods':
        final result = await Navigator.of(context).push<String>(
          MaterialPageRoute(
            builder: (_) => PaymentMethodsScreen(
              initialMethod: _selectedPaymentMethod,
            ),
          ),
        );
        if (result != null && mounted) {
          setState(() => _selectedPaymentMethod = result);
        }
        break;
      case 'Saved Routes':
        final updatedRoutes = await Navigator.of(context).push<List<String>>(
          MaterialPageRoute(
            builder: (_) => SavedRoutesScreen(initialRoutes: _savedRoutes),
          ),
        );
        if (updatedRoutes != null && mounted) {
          setState(() => _savedRoutes = updatedRoutes);
        }
        break;
      case 'Notifications':
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => const NotificationSettingsScreen(),
          ),
        );
        break;
      case 'Privacy and Security':
        await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const PrivacySecurityScreen()),
        );
        break;
    }
  }

  void _handleLogOut() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const IntroScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      (
        icon: Icons.person_outline_rounded,
        title: 'Edit Profile',
        subtitle: 'Update name, Student ID, school, or email',
      ),
      (
        icon: Icons.credit_card_rounded,
        title: 'Payment Methods',
        subtitle: 'Default: $_selectedPaymentMethod',
      ),
      (
        icon: Icons.location_on_outlined,
        title: 'Saved Routes',
        subtitle: '${_savedRoutes.length} routes saved',
      ),
      (
        icon: Icons.notifications_none_rounded,
        title: 'Notifications',
        subtitle: 'Departure & shuttle arrival alerts',
      ),
      (
        icon: Icons.shield_outlined,
        title: 'Privacy and Security',
        subtitle: 'Student ID & account verification',
      ),
    ];

    return ValueListenableBuilder<StudentAccount>(
      valueListenable: URideSession.currentAccount,
      builder: (context, account, _) {
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(bottom: 56),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryNavy,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(28),
                    ),
                  ),
                  child: const SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text(
                        'PROFILE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -40),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        Container(
                          width: 84,
                          height: 84,
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCEBFA),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                          ),
                          child: const Icon(
                            Icons.person_outline_rounded,
                            size: 44,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          account.fullName.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primaryNavy,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          account.school,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Student ID Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.borderLight),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryNavy.withValues(
                                  alpha: 0.06,
                                ),
                                blurRadius: 14,
                                offset: const Offset(0, 5),
                              ),
                            ],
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
                                  Icons.badge_outlined,
                                  color: AppColors.primaryNavy,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Student ID',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      account.studentId,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.primaryNavy,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      account.email,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.verified_rounded,
                                color: AppColors.successText,
                                size: 20,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Navigation Cards to Dedicated Screens
                        ...menuItems.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Material(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () => _navigateToMenu(item.title),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.borderLight,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        item.icon,
                                        color: AppColors.primaryNavy,
                                        size: 22,
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.primaryNavy,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              item.subtitle,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                color: AppColors.textMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Icon(
                                        Icons.chevron_right_rounded,
                                        color: AppColors.primaryNavy,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),

                        const SizedBox(height: 6),
                        OutlinedButton.icon(
                          onPressed: _handleLogOut,
                          icon: const Icon(Icons.logout_rounded, size: 18),
                          label: const Text('Log Out'),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 48),
                            foregroundColor: AppColors.primaryNavy,
                            side: const BorderSide(
                              color: AppColors.primaryNavy,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(24),
                            ),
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
      },
    );
  }
}