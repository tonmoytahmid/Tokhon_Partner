// create a transport model to convert json to dart or dart to json, transport will have image name & details, price

class TransportModel {
  TransportModel({
    this.name,
    this.details,
    this.price,
  });

  String? name;
  String? details;
  String? price;

  factory TransportModel.fromJson(Map<String, dynamic> json) => TransportModel(
        name: json["name"],
        details: json["details"],
        price: json["price"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "details": details,
        "price": price,
      };
}
