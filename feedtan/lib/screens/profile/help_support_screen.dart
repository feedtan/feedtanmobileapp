import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Help & Support',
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
              // Contact Card
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.headset_mic,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '24/7 Customer Support',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'We\'re here to help you anytime',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildQuickAction(
                        'Call Us',
                        Icons.phone,
                        AppColors.primary,
                        () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildQuickAction(
                        'Email',
                        Icons.email,
                        AppColors.accent,
                        () {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildQuickAction(
                        'Chat',
                        Icons.chat_bubble,
                        AppColors.info,
                        () {},
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Contact Information
              _buildSection(
                'Contact Information',
                [
                  _buildContactItem(
                    'Customer Service',
                    '+234 800 FEEDTAN',
                    'Available 24/7',
                    Icons.phone,
                  ),
                  _buildContactItem(
                    'Email Support',
                    'support@feedtancmg.com',
                    'Response within 24 hours',
                    Icons.email,
                  ),
                  _buildContactItem(
                    'WhatsApp',
                    '+234 801 234 5678',
                    'Quick response',
                    Icons.chat,
                  ),
                  _buildContactItem(
                    'Branch Office',
                    '123 Main Street, Lagos',
                    'Mon-Fri: 9AM-5PM',
                    Icons.location_on,
                  ),
                ],
              ),
              // FAQs
              _buildSection(
                'Frequently Asked Questions',
                [
                  _buildFAQItem(
                    'How do I apply for a loan?',
                    'You can apply for a loan through the Loans section in the app. Click on "Apply for Loan" and fill in the required information.',
                  ),
                  _buildFAQItem(
                    'How do I make a deposit?',
                    'Go to Savings section, select your account, and click on "Deposit". You can transfer from your bank account or visit any branch.',
                  ),
                  _buildFAQItem(
                    'What is the interest rate for savings?',
                    'Interest rates vary by account type. Regular savings: 2.5% p.a., Fixed Deposit: 5.0% p.a. Check your account details for specific rates.',
                  ),
                  _buildFAQItem(
                    'How do I update my profile?',
                    'Go to Profile > Account Details and click "Edit Profile". You can update your personal information, contact details, and more.',
                  ),
                  _buildFAQItem(
                    'How do I reset my password?',
                    'Go to Profile > Settings > Change Password. You\'ll need to verify your identity before resetting.',
                  ),
                ],
              ),
              // Resources
              _buildSection(
                'Resources',
                [
                  _buildResourceItem(
                    'User Guide',
                    'Learn how to use the app',
                    Icons.book,
                    () {},
                  ),
                  _buildResourceItem(
                    'Video Tutorials',
                    'Watch step-by-step guides',
                    Icons.play_circle_outline,
                    () {},
                  ),
                  _buildResourceItem(
                    'Terms & Conditions',
                    'Read our terms of service',
                    Icons.description,
                    () {},
                  ),
                  _buildResourceItem(
                    'Privacy Policy',
                    'How we protect your data',
                    Icons.privacy_tip,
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

  Widget _buildQuickAction(String label, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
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

  Widget _buildContactItem(String title, String value, String subtitle, IconData icon) {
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
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.copy),
        onPressed: () {},
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return ExpansionTile(
      title: Text(
        question,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            answer,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ),
      ],
      iconColor: AppColors.primary,
      collapsedIconColor: AppColors.textSecondary,
    );
  }

  Widget _buildResourceItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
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
}

