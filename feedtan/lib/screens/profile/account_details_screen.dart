import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../utils/constants.dart';

class AccountDetailsScreen extends StatelessWidget {
  const AccountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Account Details',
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
              // Account Summary Card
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
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                      ),
                      child: const Icon(
                        Icons.account_balance,
                        size: 40,
                        color: Color(0xFF4CAF50),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'CMG-2024-001',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Active Account',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              // Personal Information
              _buildSection(
                'Personal Information',
                [
                  _buildDetailRow('Full Name', 'John Doe', Icons.person),
                  _buildDetailRow('Member ID', 'CMG-2024-001', Icons.badge),
                  _buildDetailRow('Date of Birth', '15th January 1985', Icons.calendar_today),
                  _buildDetailRow('Gender', 'Male', Icons.person_outline),
                  _buildDetailRow('Nationality', 'Nigerian', Icons.flag),
                  _buildDetailRow('Marital Status', 'Married', Icons.favorite),
                ],
              ),
              // Contact Information
              _buildSection(
                'Contact Information',
                [
                  _buildDetailRow('Email', 'john.doe@example.com', Icons.email),
                  _buildDetailRow('Phone Number', '+234 801 234 5678', Icons.phone),
                  _buildDetailRow('Alternate Phone', '+234 802 345 6789', Icons.phone_android),
                  _buildDetailRow('Address', '123 Main Street, Lagos, Nigeria', Icons.location_on),
                  _buildDetailRow('City', 'Lagos', Icons.location_city),
                  _buildDetailRow('State', 'Lagos State', Icons.map),
                  _buildDetailRow('Postal Code', '100001', Icons.markunread_mailbox),
                ],
              ),
              // Account Information
              _buildSection(
                'Account Information',
                [
                  _buildDetailRow('Account Number', '****1234', Icons.account_balance_wallet),
                  _buildDetailRow('Account Type', 'Individual', Icons.account_circle),
                  _buildDetailRow('Date Joined', '15th January 2023', Icons.event),
                  _buildDetailRow('Membership Duration', '1 Year 2 Months', Icons.access_time),
                  _buildDetailRow('Account Status', 'Active', Icons.check_circle, isStatus: true),
                  _buildDetailRow('KYC Status', 'Verified', Icons.verified, isStatus: true),
                ],
              ),
              // Employment Information
              _buildSection(
                'Employment Information',
                [
                  _buildDetailRow('Occupation', 'Business Owner', Icons.work),
                  _buildDetailRow('Employer', 'Self Employed', Icons.business),
                  _buildDetailRow('Monthly Income', 'TZS 150,000 - TZS 300,000', Icons.attach_money),
                  _buildDetailRow('Employment Status', 'Self Employed', Icons.work_outline),
                ],
              ),
              // Next of Kin
              _buildSection(
                'Next of Kin',
                [
                  _buildDetailRow('Name', 'Jane Doe', Icons.person),
                  _buildDetailRow('Relationship', 'Spouse', Icons.family_restroom),
                  _buildDetailRow('Phone Number', '+234 803 456 7890', Icons.phone),
                  _buildDetailRow('Address', '123 Main Street, Lagos', Icons.location_on),
                ],
              ),
              const SizedBox(height: 20),
              // Action Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.edit),
                        label: Text(
                          'Edit Profile',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.download),
                        label: Text(
                          'Download',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: AppColors.primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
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

  Widget _buildDetailRow(String label, String value, IconData icon, {bool isStatus = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                if (isStatus)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      value,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.success,
                      ),
                    ),
                  )
                else
                  Text(
                    value,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

