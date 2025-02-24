class PaymentMethodModel {
  String name;
  String image;
  String code;
  PaymentMethodModel(
      {required this.name, required this.image, required this.code});
  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodModel(
        name: json['name'], image: json['image'], code: json['code']);
  }
  Map<String, dynamic> toJson() {
    return {'name': name, 'image': image, 'code': code};
  }
}
