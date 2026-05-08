class PantryItem {
  final String id;
  final String name;
  final String quantity;
  final DateTime expiryDate;

  PantryItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.expiryDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'expiryDate':
      expiryDate.toIso8601String(),
    };
  }

  factory PantryItem.fromMap(
      Map<String, dynamic> map) {

    return PantryItem(
      id: map['id'],
      name: map['name'],
      quantity: map['quantity'],

      expiryDate:
      DateTime.parse(map['expiryDate']),
    );
  }
}