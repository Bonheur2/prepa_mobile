import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Shared brand mark for the auth screens (login, register).
class PrepaLogo extends StatelessWidget {
  const PrepaLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/logo.png', width: 96, height: 96),
        const SizedBox(height: 12),
        const Text(
          'PREPA',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: AppColors.primaryBlue,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
