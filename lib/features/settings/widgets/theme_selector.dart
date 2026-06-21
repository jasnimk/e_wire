import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/config/app_theme.dart';
import '../../../core/config/theme_bloc/theme_bloc.dart';
import '../../../core/config/theme_bloc/theme_event.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final currentThemeMode = context.watch<ThemeBloc>().state.themeMode;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.brightness_6_outlined,
                color: AppTheme.getPrimaryColor(context),
                size: 22,
              ),
              const SizedBox(width: 10),
              Text(
                'Theme',
                style: AppTextStyles.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _ThemeOption(
                  icon: Icons.light_mode,
                  label: 'Light',
                  isSelected: currentThemeMode == ThemeMode.light,
                  onTap: () {
                    context.read<ThemeBloc>().add(const ChangeTheme(ThemeMode.light));
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ThemeOption(
                  icon: Icons.dark_mode,
                  label: 'Dark',
                  isSelected: currentThemeMode == ThemeMode.dark,
                  onTap: () {
                    context.read<ThemeBloc>().add(const ChangeTheme(ThemeMode.dark));
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ThemeOption(
                  icon: Icons.brightness_auto,
                  label: 'System',
                  isSelected: currentThemeMode == ThemeMode.system,
                  onTap: () {
                    context.read<ThemeBloc>().add(const ChangeTheme(ThemeMode.system));
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.getPrimaryColor(context).withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? AppTheme.getPrimaryColor(context)
                : Colors.grey.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppTheme.getPrimaryColor(context)
                  : Colors.grey,
              size: 22,
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: AppTextStyles.poppins(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? AppTheme.getPrimaryColor(context)
                    : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
