/// What an expense was spent on.
enum ExpenseCategory { fine, washing, parking, others }

/// How an expense was paid.
enum PaymentMethod { bank, nagad, bkash, cash }

/// A single expense of a vehicle. Params: [id]: unique id. [category]: what it was spent on. [vehicleId]: the vehicle it belongs to. [vehicleName]: display name of that vehicle. [date]: when it was spent. [amount]: amount in Taka. [paymentMethod]: how it was paid.
class Expense {
  final String id;
  final ExpenseCategory category;
  final String vehicleId;
  final String vehicleName;
  final DateTime date;
  final num amount;
  final PaymentMethod paymentMethod;

  const Expense({
    required this.id,
    required this.category,
    required this.vehicleId,
    required this.vehicleName,
    required this.date,
    required this.amount,
    required this.paymentMethod,
  });

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    id: json['id']?.toString() ?? '',
    category: ExpenseCategory.values.firstWhere(
      (category) => category.name == json['category'],
      orElse: () => ExpenseCategory.others,
    ),
    vehicleId: json['vehicle_id']?.toString() ?? '',
    vehicleName: json['vehicle_name'] as String? ?? '',
    date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
    amount: json['amount'] as num? ?? 0,
    paymentMethod: PaymentMethod.values.firstWhere(
      (method) => method.name == json['payment_method'],
      orElse: () => PaymentMethod.cash,
    ),
  );
}
