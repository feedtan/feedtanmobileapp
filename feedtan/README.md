# FEEDTAN CMG - Microfinance Mobile App

A modern, user-friendly mobile application for FEEDTAN CMG microfinance institution, enabling members to access financial services including savings, loans, investments, and social welfare fund services.

## Features

### 🏠 Dashboard
- Account overview with total balance
- Quick access to all services
- Real-time account statistics
- Member information display

### 💰 Savings & Deposits
- View total savings balance
- Multiple savings account types (Regular Savings, Fixed Deposit)
- Deposit and withdrawal functionality
- Transaction history
- Interest rate information

### 💳 Loans
- Active loans overview
- Loan application
- Loan repayment tracking
- Multiple loan products (Quick Loan, Business Loan, Emergency Loan)
- Payment scheduling

### ❤️ Social Welfare Fund (SWF)
- SWF balance tracking
- Contribution management
- Benefit application
- Available benefits:
  - Medical Support
  - Education Support
  - Emergency Relief
  - Funeral Support
- Contribution history

### 📈 Investment
- Investment portfolio overview
- Multiple investment products:
  - Fixed Deposit
  - Mutual Fund
  - Savings Bond
- Returns tracking
- Performance monitoring

### 👤 Profile
- Member information
- Account details
- Settings and preferences
- Help & Support

## Design

The app features a modern, clean design with:
- Professional color scheme (Blue primary, Green for success, Orange for loans)
- Gradient cards for key information
- Intuitive navigation with bottom navigation bar
- Responsive layouts
- Material Design 3 components

## Technology Stack

- **Framework**: Flutter
- **Language**: Dart
- **Fonts**: Google Fonts (Poppins)
- **Design**: Material Design 3

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── user_model.dart      # User data models
├── screens/
│   ├── onboarding_screen.dart    # Welcome/onboarding screen
│   ├── dashboard_screen.dart     # Main dashboard/home
│   ├── savings_screen.dart       # Savings & deposits
│   ├── loans_screen.dart         # Loans management
│   ├── swf_screen.dart           # Social Welfare Fund
│   ├── investment_screen.dart    # Investment services
│   └── profile_screen.dart       # User profile
└── utils/
    └── constants.dart            # App constants and theme
```

## Getting Started

### Prerequisites
- Flutter SDK (3.10.7 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository
2. Navigate to the project directory:
   ```bash
   cd feedtan
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Screens Overview

### Onboarding Screen
Welcome screen introducing FEEDTAN CMG services with a modern gradient design.

### Dashboard Screen
Main home screen displaying:
- Account balance card
- Quick stats (Savings, Loans, Investment)
- Service cards for quick navigation

### Savings Screen
- Total savings overview
- Account listings
- Transaction history
- Quick actions (Deposit/Withdraw)

### Loans Screen
- Active loans display
- Loan application
- Available loan products
- Payment management

### SWF Screen
- Fund balance
- Contribution options
- Available benefits
- Contribution history

### Investment Screen
- Portfolio overview
- Active investments
- Investment products
- Performance tracking

### Profile Screen
- Member information
- Account settings
- Service shortcuts
- Support options

## Color Scheme

- **Primary**: Blue (#1E88E5) - Trust and professionalism
- **Secondary**: Green (#4CAF50) - Success and growth
- **Accent**: Orange (#FF9800) - Loans and attention
- **Error**: Red (#E53935) - Alerts and warnings
- **Background**: Light Gray (#F5F5F5) - Clean and modern

## Future Enhancements

- Authentication and login system
- Real-time data integration with backend API
- Push notifications
- Biometric authentication
- Transaction receipts
- Bill payments
- Fund transfers
- Investment calculators
- Loan calculators

## License

This project is developed for FEEDTAN CMG microfinance institution.

## Support

For support and inquiries, please contact FEEDTAN CMG support team.
