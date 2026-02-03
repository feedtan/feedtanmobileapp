class UserModel {
  final String name;
  final String memberId;
  final String accountNumber;
  final double totalBalance;
  final String profileImage;

  UserModel({
    required this.name,
    required this.memberId,
    required this.accountNumber,
    required this.totalBalance,
    this.profileImage = '',
  });
}

