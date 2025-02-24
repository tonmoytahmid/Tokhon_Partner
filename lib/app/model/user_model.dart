class UserModel {
  final int? userId;
  final String? email;
  final String? phoneNumber;
  final String? passwordHash;
  final String? name;
  final String? profilePicture;
  final String? address;
  final String? nidPhoto;
  final String? userType;
  final bool? isVerified;
  final String? pushToken;
  final String? referralCode;
  double? walletBalance;
  final String? gender;
  final String? otp;
  final String? otpExpiresAt;
  final double? rating;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.userId,
    this.email,
    this.phoneNumber,
    this.passwordHash,
    this.name,
    this.profilePicture,
    this.address,
    this.nidPhoto,
    required this.userType,
    required this.isVerified,
    this.pushToken,
    this.referralCode,
    this.walletBalance,
    this.gender,
    this.rating,
    this.otp,
    this.otpExpiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['user_id'],
      email: json['email'],
      phoneNumber: json['phone_number'],
      passwordHash: json['password_hash'],
      name: json['name'],
      profilePicture: json['profile_picture'],
      address: json['address'],
      nidPhoto: json['nid_photo'],
      userType: json['user_type'],
      isVerified: json['is_verified'],
      pushToken: json['push_token'],
      referralCode: json['referral_code'],
      walletBalance: json['wallet_balance'] == null
          ? null
          : json['wallet_balance'] == null
              ? null
              : json['wallet_balance'] is! double?
                  ? double.parse(json['wallet_balance'].toString())
                  : json['wallet_balance'],
      gender: json['gender'],
      otp: json['otp'],
      otpExpiresAt: json['otp_expires_at'],
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "gender": gender,
      'user_id': userId,
      'email': email,
      'phone_number': phoneNumber,
      'password_hash': passwordHash,
      'name': name,
      'profile_picture': profilePicture,
      'address': address,
      'nid_photo': nidPhoto,
      'user_type': userType,
      'is_verified': isVerified,
      'push_token': pushToken,
      'referral_code': referralCode,
      'wallet_balance': walletBalance,
      'otp': otp,
      'otp_expires_at': otpExpiresAt,
    };
  }
}
