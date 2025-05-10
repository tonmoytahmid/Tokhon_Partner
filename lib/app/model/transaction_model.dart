// class Transaction {
//   final int id;
//   final int? rideRequestId;
//   final int userId;
//   final String amount;
//   final String paymentMethod;
//   final String status;
//   final String description;
//   final DateTime createdAt;

//   Transaction({
//     required this.id,
//     this.rideRequestId,
//     required this.userId,
//     required this.amount,
//     required this.paymentMethod,
//     required this.status,
//     required this.description,
//     required this.createdAt,
//   });

//   factory Transaction.fromJson(Map<String, dynamic> json) {
//     return Transaction(
//       id: json['id'],
//       rideRequestId: json['ride_request_id'],
//       userId: json['user_id'],
//       amount: json['amount'],
//       paymentMethod: json['payment_method'],
//       status: json['status'],
//       description: json['description'],
//       createdAt: DateTime.parse(json['created_at']),
//     );
//   }

// }
class Transaction {
  final int id;
  final int? rideRequestId;
  final int userId;
  final String amount;
  final String paymentMethod;
  final String status;
  final String description;
  final DateTime createdAt;

  Transaction({
    required this.id,
    this.rideRequestId,
    required this.userId,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    required this.description,
    required this.createdAt,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      rideRequestId: json['ride_request_id'],
      userId: json['user_id'],
      amount: json['amount'],
      paymentMethod: json['payment_method'],
      status: json['status'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ride_request_id': rideRequestId,
      'user_id': userId,
      'amount': amount,
      'payment_method': paymentMethod,
      'status': status,
      'description': description,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
