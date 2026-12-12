import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class URideBrandLogo extends StatelessWidget {
  final double height;
  final String? tagline;

  const URideBrandLogo({
    super.key,
    this.height = 56,
    this.tagline = 'Your school. Your Route. U-Ride',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/uride_logo.png',
          height: height,
          fit: BoxFit.contain,
        ),
        if (tagline != null) ...[
          const SizedBox(height: 6),
          Text(
            tagline!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryNavy,
            ),
          ),
        ],
      ],
    );
  }
}

class URideShuttleIllustration extends StatelessWidget {
  final double height;

  const URideShuttleIllustration({
    super.key,
    this.height = 110,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/banner.png',
      height: height,
      fit: BoxFit.contain,
    );
  }
}