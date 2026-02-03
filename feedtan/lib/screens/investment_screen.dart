import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/constants.dart';
import '../widgets/loading_widget.dart';
import 'investments/investment_product_detail_screen.dart';

class InvestmentScreen extends StatefulWidget {
  const InvestmentScreen({super.key});

  @override
  State<InvestmentScreen> createState() => _InvestmentScreenState();
}

class _InvestmentScreenState extends State<InvestmentScreen> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            'Investment',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: const LoadingWidget(message: 'Loading investments...'),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Investment',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Investment Overview Card
              Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Investment',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Growing',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'TZS 50,250.00',
                        style: GoogleFonts.poppins(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildInvestmentInfo('Returns', '+TZS 2,250'),
                          _buildInvestmentInfo('Growth', '+4.7%'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildInvestmentDetailInfo('Principal', 'TZS 48,000'),
                            Container(
                              width: 1,
                              height: 30,
                              color: Colors.white.withOpacity(0.3),
                            ),
                            _buildInvestmentDetailInfo('Maturity', 'Dec 2024'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Quick Actions',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_circle_outline),
                    label: Text(
                      'New Investment',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Active Investments
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'My Investments',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildInvestmentCard(
                'Fixed Deposit',
                'INV-2024-001',
                'TZS 30,000.00',
                'TZS 1,350.00',
                '12 months',
                '4.5% p.a.',
                'Matures: 15th Dec 2024',
                Icons.account_balance,
              ),
              _buildInvestmentCard(
                'Mutual Fund',
                'INV-2024-002',
                'TZS 20,250.00',
                'TZS 900.00',
                'Ongoing',
                '4.4% p.a.',
                'Next dividend: 1st Feb',
                Icons.trending_up,
              ),
              const SizedBox(height: 20),
              // Investment Products - Improved View
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Available Investment Products',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'View All',
                        style: GoogleFonts.poppins(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Improved Product Cards in Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildEnhancedInvestmentProductCard(
                            context,
                            'Fixed Deposit',
                            'Guaranteed returns',
                            'TZS 10,000 - 5M',
                            '4.5% - 6.0%',
                            '6-24 months',
                            Icons.lock_clock,
                            AppColors.primary,
                            () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => InvestmentProductDetailScreen(
                                    title: 'Fixed Deposit',
                                    description: 'A secure investment option with guaranteed returns. Your principal is protected, and you earn fixed interest rates over a predetermined period. Perfect for conservative investors seeking stability and predictable income.',
                                    icon: Icons.lock_clock,
                                    amountRange: 'TZS 10,000 - TZS 5,000,000',
                                    rateRange: '4.5% - 6.0% p.a.',
                                    tenure: '6-24 months',
                                    minAmount: 'TZS 10,000',
                                    maxAmount: 'TZS 5,000,000',
                                    interestPayment: 'Quarterly',
                                    riskLevel: 'Low',
                                    eligibility: 'Active member, minimum age 18 years',
                                    taxInfo: '10% tax on returns above TZS 100,000',
                                    withdrawalPolicy: 'Early withdrawal with 2% penalty',
                                    features: [
                                      '100% principal guarantee',
                                      'Fixed interest rate',
                                      'Quarterly interest payments',
                                      'No market risk',
                                      'Early withdrawal with penalty',
                                      'Auto-renewal option',
                                      'Tax benefits available',
                                      'Flexible tenure options',
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildEnhancedInvestmentProductCard(
                            context,
                            'Mutual Fund',
                            'Diversified portfolio',
                            'TZS 5,000+',
                            '4.0% - 5.5%',
                            'Flexible',
                            Icons.pie_chart,
                            AppColors.secondary,
                            () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => InvestmentProductDetailScreen(
                                    title: 'Mutual Fund',
                                    description: 'A professionally managed diversified investment portfolio. Your funds are pooled with other investors and managed by expert fund managers. Ideal for those seeking growth with professional management and diversification.',
                                    icon: Icons.pie_chart,
                                    amountRange: 'TZS 5,000 - No limit',
                                    rateRange: '4.0% - 5.5% p.a.',
                                    tenure: 'Flexible',
                                    minAmount: 'TZS 5,000',
                                    maxAmount: 'No limit',
                                    interestPayment: 'Monthly dividends',
                                    riskLevel: 'Low-Medium',
                                    eligibility: 'Active member, minimum age 18 years',
                                    taxInfo: '10% tax on dividends',
                                    withdrawalPolicy: 'Flexible withdrawal, 7 days notice',
                                    features: [
                                      'Professional fund management',
                                      'Diversified investment portfolio',
                                      'Monthly dividend payments',
                                      'Low entry threshold',
                                      'Liquidity options available',
                                      'Regular performance reports',
                                      'Risk management included',
                                      'No lock-in period',
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildEnhancedInvestmentProductCard(
                            context,
                            'Savings Bond',
                            'Government backed',
                            'TZS 20,000 - 10M',
                            '5.0% - 6.5%',
                            '12-36 months',
                            Icons.savings,
                            AppColors.accent,
                            () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => InvestmentProductDetailScreen(
                                    title: 'Savings Bond',
                                    description: 'A government-backed secure investment with higher interest rates. These bonds offer tax-free returns and are guaranteed by the government. Perfect for risk-averse investors seeking higher returns than fixed deposits.',
                                    icon: Icons.savings,
                                    amountRange: 'TZS 20,000 - TZS 10,000,000',
                                    rateRange: '5.0% - 6.5% p.a.',
                                    tenure: '12-36 months',
                                    minAmount: 'TZS 20,000',
                                    maxAmount: 'TZS 10,000,000',
                                    interestPayment: 'Semi-annual',
                                    riskLevel: 'Very Low',
                                    eligibility: 'Active member, minimum age 18 years',
                                    taxInfo: 'Tax-free returns',
                                    withdrawalPolicy: 'Early redemption with 1% penalty',
                                    features: [
                                      'Government guarantee',
                                      'Higher interest rates',
                                      'Semi-annual interest',
                                      'Tax-free returns',
                                      'No market volatility',
                                      'Fixed maturity date',
                                      'Early redemption available',
                                      'Secure investment',
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildEnhancedInvestmentProductCard(
                            context,
                            'Money Market',
                            'High liquidity',
                            'TZS 10,000+',
                            '3.5% - 4.5%',
                            'Daily',
                            Icons.trending_up,
                            AppColors.info,
                            () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => InvestmentProductDetailScreen(
                                    title: 'Money Market Fund',
                                    description: 'A high-liquidity investment option with competitive returns. Perfect for investors who need easy access to their funds while earning interest. Daily interest accrual with no lock-in period makes it ideal for emergency funds.',
                                    icon: Icons.trending_up,
                                    amountRange: 'TZS 10,000 - No limit',
                                    rateRange: '3.5% - 4.5% p.a.',
                                    tenure: 'Daily (No lock-in)',
                                    minAmount: 'TZS 10,000',
                                    maxAmount: 'No limit',
                                    interestPayment: 'Daily accrual, monthly payout',
                                    riskLevel: 'Low',
                                    eligibility: 'Active member, minimum age 18 years',
                                    taxInfo: '10% tax on returns',
                                    withdrawalPolicy: 'Instant withdrawal available',
                                    features: [
                                      'High liquidity',
                                      'Daily interest accrual',
                                      'No lock-in period',
                                      'Easy withdrawal',
                                      'Low risk investment',
                                      'Competitive returns',
                                      'Professional management',
                                      'Flexible deposits',
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Detailed Investment Products
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Investment Products Details',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailedInvestmentProduct(
                'Fixed Deposit',
                'Secure investment with guaranteed returns',
                Icons.lock_clock,
                'TZS 10,000 - TZS 5,000,000',
                '4.5% - 6.0% p.a.',
                '6-24 months',
                [
                  '100% principal guarantee',
                  'Fixed interest rate',
                  'Quarterly interest payments',
                  'No market risk',
                  'Early withdrawal with penalty',
                  'Auto-renewal option',
                  'Tax benefits available',
                ],
              ),
              _buildDetailedInvestmentProduct(
                'Mutual Fund',
                'Diversified portfolio managed by experts',
                Icons.pie_chart,
                'TZS 5,000 - No limit',
                '4.0% - 5.5% p.a.',
                'Flexible',
                [
                  'Professional fund management',
                  'Diversified investment portfolio',
                  'Monthly dividend payments',
                  'Low entry threshold',
                  'Liquidity options available',
                  'Regular performance reports',
                  'Risk management included',
                ],
              ),
              _buildDetailedInvestmentProduct(
                'Savings Bond',
                'Government-backed secure investment',
                Icons.savings,
                'TZS 20,000 - TZS 10,000,000',
                '5.0% - 6.5% p.a.',
                '12-36 months',
                [
                  'Government guarantee',
                  'Higher interest rates',
                  'Semi-annual interest',
                  'Tax-free returns',
                  'No market volatility',
                  'Fixed maturity date',
                  'Early redemption available',
                ],
              ),
              _buildDetailedInvestmentProduct(
                'Money Market Fund',
                'High liquidity with competitive returns',
                Icons.trending_up,
                'TZS 10,000 - No limit',
                '3.5% - 4.5% p.a.',
                'Daily',
                [
                  'High liquidity',
                  'Daily interest accrual',
                  'No lock-in period',
                  'Easy withdrawal',
                  'Low risk investment',
                  'Competitive returns',
                  'Professional management',
                ],
              ),
              const SizedBox(height: 20),
              // Performance Chart Placeholder
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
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
                      Text(
                        'Investment Performance',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        height: 150,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.show_chart,
                                size: 48,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Performance Chart',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Investment Information Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(20),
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
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.info_outline,
                              color: AppColors.primary,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              'Investment Information',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildInvestmentInfoRow('Minimum Investment', 'TZS 5,000'),
                      const Divider(height: 24),
                      _buildInvestmentInfoRow('Interest Payment', 'Quarterly'),
                      const Divider(height: 24),
                      _buildInvestmentInfoRow('Early Withdrawal', 'Subject to penalty'),
                      const Divider(height: 24),
                      _buildInvestmentInfoRow('Tax Deduction', '10% on returns'),
                      const Divider(height: 24),
                      _buildInvestmentInfoRow('Maturity Notice', '30 days before maturity'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvestmentInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInvestmentInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildInvestmentDetailInfo(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildInvestmentCard(
    String title,
    String investmentNumber,
    String principal,
    String returns,
    String tenure,
    String rate,
    String nextAction,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      investmentNumber,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Active',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondary,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Principal',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    principal,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Returns',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    returns,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInvestmentDetail('Tenure', tenure),
                _buildInvestmentDetail('Rate', rate),
                _buildInvestmentDetail('Next', '15th Dec'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            nextAction,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvestmentDetail(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildEnhancedInvestmentProductCard(
    BuildContext context,
    String title,
    String subtitle,
    String amountRange,
    String rateRange,
    String tenure,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.1),
              color.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    rateRange,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.attach_money, size: 16, color: color),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          amountRange,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          tenure,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'View Details',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward, size: 16, color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedInvestmentProduct(
    String title,
    String description,
    IconData icon,
    String amountRange,
    String rateRange,
    String tenure,
    List<String> features,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1,
        ),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInvestmentDetail('Amount Range', amountRange),
                    _buildInvestmentDetail('Interest Rate', rateRange),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInvestmentDetail('Tenure', tenure),
                    _buildInvestmentDetail('Risk Level', 'Low-Medium'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          Text(
            'Key Features:',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ...features.map((feature) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 18,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        feature,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                'Invest Now',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

