import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _biometricEnabled = false;
  bool _emailNotifications = true;
  bool _smsNotifications = true;
  bool _pushNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        color: AppColors.background,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Security Settings
              _buildSection(
                'Security',
                [
                  _buildSwitchTile(
                    'Biometric Authentication',
                    'Use fingerprint or face ID to login',
                    Icons.fingerprint,
                    _biometricEnabled,
                    (value) => setState(() => _biometricEnabled = value),
                  ),
                  _buildListTile(
                    'Change Password',
                    'Update your account password',
                    Icons.lock_outline,
                    () {},
                  ),
                  _buildListTile(
                    'Two-Factor Authentication',
                    'Add an extra layer of security',
                    Icons.security,
                    () {},
                  ),
                  _buildListTile(
                    'Login History',
                    'View your recent login activities',
                    Icons.history,
                    () {},
                  ),
                ],
              ),
              // Notification Settings
              _buildSection(
                'Notifications',
                [
                  _buildSwitchTile(
                    'Enable Notifications',
                    'Receive app notifications',
                    Icons.notifications_outlined,
                    _notificationsEnabled,
                    (value) => setState(() => _notificationsEnabled = value),
                  ),
                  if (_notificationsEnabled) ...[
                    _buildSwitchTile(
                      'Email Notifications',
                      'Receive updates via email',
                      Icons.email_outlined,
                      _emailNotifications,
                      (value) => setState(() => _emailNotifications = value),
                    ),
                    _buildSwitchTile(
                      'SMS Notifications',
                      'Receive updates via SMS',
                      Icons.sms_outlined,
                      _smsNotifications,
                      (value) => setState(() => _smsNotifications = value),
                    ),
                    _buildSwitchTile(
                      'Push Notifications',
                      'Receive push notifications',
                      Icons.notifications_active,
                      _pushNotifications,
                      (value) => setState(() => _pushNotifications = value),
                    ),
                  ],
                ],
              ),
              // App Settings
              _buildSection(
                'App Settings',
                [
                  _buildListTile(
                    'Language',
                    'English (US)',
                    Icons.language,
                    () {},
                  ),
                  _buildListTile(
                    'Currency',
                    'Tanzanian Shilling (TZS)',
                    Icons.attach_money,
                    () {},
                  ),
                  _buildListTile(
                    'Theme',
                    'Light Mode',
                    Icons.brightness_6,
                    () {},
                  ),
                  _buildListTile(
                    'Data Usage',
                    'Manage your data consumption',
                    Icons.data_usage,
                    () {},
                  ),
                ],
              ),
              // Privacy Settings
              _buildSection(
                'Privacy',
                [
                  _buildListTile(
                    'Privacy Policy',
                    'Read our privacy policy',
                    Icons.privacy_tip_outlined,
                    () {},
                  ),
                  _buildListTile(
                    'Terms & Conditions',
                    'Read terms and conditions',
                    Icons.description_outlined,
                    () {},
                  ),
                  _buildListTile(
                    'Data Protection',
                    'Manage your data privacy',
                    Icons.shield_outlined,
                    () {},
                  ),
                ],
              ),
              // About
              _buildSection(
                'About',
                [
                  _buildListTile(
                    'App Version',
                    '1.0.0',
                    Icons.info_outline,
                    () {},
                  ),
                  _buildListTile(
                    'About FEEDTAN CMG',
                    'Learn more about us',
                    Icons.business_outlined,
                    () {},
                  ),
                  _buildListTile(
                    'Rate App',
                    'Rate us on app store',
                    Icons.star_outline,
                    () {},
                  ),
                  _buildListTile(
                    'Share App',
                    'Share with friends',
                    Icons.share_outlined,
                    () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }

  Widget _buildListTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(
    String title,
    String subtitle,
    IconData icon,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }
}

