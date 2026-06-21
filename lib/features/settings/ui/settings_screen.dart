import 'package:flutter/material.dart';
import '../../../core/shared/widgets/custom_app_bar.dart';
import '../../../core/shared/widgets/coming_soon_widget.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/config/app_theme.dart';
import '../widgets/profile_header.dart';
import '../widgets/theme_selector.dart';
import '../widgets/settings_tile.dart';
import '../widgets/section_title.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Settings'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProfileHeader(),
            const SizedBox(height: 16),

            // Appearance
            const SectionTitle(title: 'Appearance'),
            const SizedBox(height: 6),
            const ThemeSelector(),
            const SizedBox(height: 16),

            // Preferences
            const SectionTitle(title: 'Preferences'),
            const SizedBox(height: 6),
            SettingsTile(
              icon: Icons.notifications_outlined,
              title: 'Push Notifications',
              subtitle: 'Receive order updates',
              trailing: Switch(
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
                activeTrackColor: AppTheme.getPrimaryColor(context),
              ),
            ),
            SettingsTile(
              icon: Icons.language_outlined,
              title: 'Language',
              subtitle: 'English',
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                ComingSoonWidget.showDialog(
                  context: context,
                  title: 'Language Settings',
                  message: 'Multi-language support is coming soon!',
                  icon: Icons.language,
                );
              },
            ),
            const SizedBox(height: 16),

            // Account
            const SectionTitle(title: 'Account'),
            const SizedBox(height: 8),
            SettingsTile(
              icon: Icons.person_outline,
              title: 'Profile',
              subtitle: 'Edit your profile information',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Profile Editor',
                message: 'Profile editing feature is coming soon!',
                icon: Icons.person,
              ),
            ),
            SettingsTile(
              icon: Icons.location_on_outlined,
              title: 'Addresses',
              subtitle: 'Manage delivery addresses',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Address Management',
                message: 'Address management is coming soon!',
                icon: Icons.location_on,
              ),
            ),
            SettingsTile(
              icon: Icons.payment_outlined,
              title: 'Payment Methods',
              subtitle: 'Manage payment options',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Payment Methods',
                message: 'Payment method management is coming soon!',
                icon: Icons.payment,
              ),
            ),
            const SizedBox(height: 16),

            // Support
            const SectionTitle(title: 'Support'),
            const SizedBox(height: 8),
            SettingsTile(
              icon: Icons.help_outline,
              title: 'Help & Support',
              subtitle: 'Get help with your orders',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Help & Support',
                message: 'Help center is coming soon!',
                icon: Icons.help,
              ),
            ),
            SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              subtitle: 'Read our privacy policy',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Privacy Policy',
                message: 'Privacy policy will be available soon!',
                icon: Icons.privacy_tip,
              ),
            ),
            SettingsTile(
              icon: Icons.description_outlined,
              title: 'Terms of Service',
              subtitle: 'Read terms and conditions',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Terms of Service',
                message: 'Terms of service will be available soon!',
                icon: Icons.description,
              ),
            ),
            const SizedBox(height: 16),

            // About
            const SectionTitle(title: 'About'),
            const SizedBox(height: 8),
            const SettingsTile(
              icon: Icons.info_outline,
              title: 'App Version',
              subtitle: '1.0.0',
            ),
            SettingsTile(
              icon: Icons.rate_review_outlined,
              title: 'Rate App',
              subtitle: 'Share your feedback',
              trailing: const Icon(Icons.chevron_right),
              onTap: () => ComingSoonWidget.showDialog(
                context: context,
                title: 'Rate App',
                message: 'App rating feature is coming soon!',
                icon: Icons.star,
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 44,
                child: OutlinedButton(
                  onPressed: () => ComingSoonWidget.showDialog(
                    context: context,
                    title: 'Logout',
                    message: 'Authentication system is coming soon!',
                    icon: Icons.logout,
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.red.shade400),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Logout',
                    style: AppTextStyles.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.red.shade400,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
