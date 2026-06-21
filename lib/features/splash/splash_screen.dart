import 'package:flutter/material.dart';
import '../../core/shared/widgets/app_logo.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF3F51B5) : Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppLogo(width: MediaQuery.of(context).size.width * 0.7),
              const SizedBox(height: 32),
              CircularProgressIndicator(
                color: isDark ? Colors.white : const Color(0xFF3F51B5),
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
