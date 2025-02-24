class GlobalSettings {
  final int? commission;
  final int? referralCommission;
  final int? serviceCharge;

  GlobalSettings({
    this.commission,
    this.referralCommission,
    this.serviceCharge,
  });

  // Factory constructor to create an instance from JSON
  factory GlobalSettings.fromJson(Map<String, dynamic> json) {
    return GlobalSettings(
      commission: json['commission'],
      referralCommission: json['referral_commission'],
      serviceCharge: json['service_charge'],
    );
  }
}
