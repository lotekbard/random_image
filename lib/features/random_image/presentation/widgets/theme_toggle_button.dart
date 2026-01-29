import 'package:aurora/core/styling/app_colors.dart';
import 'package:aurora/core/theme/theme_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const SizedBox.shrink();
    }
    return SafeArea(
      child: Consumer<ThemeService>(
        builder: (context, themeService, _) {
          final isDark = themeService.isDarkMode();
          return Padding(
            padding: const EdgeInsets.all(16),
            child: IconButton(
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: AppColors.of(context).primary,
              ),
              onPressed: () => themeService.setDarkMode(!isDark),
            ),
          );
        },
      ),
    );
  }
}
