import 'menu_item.dart';

class CartItem {
  const CartItem({
    required this.menuItem,
    required this.unitPrice,
    this.quantity = 1,
    this.size = 'Medium',
    this.sugarLevel = '50%',
    this.iceLevel = 'Normal Ice',
    this.toppings = const [],
    this.extraShot = 'None',
    this.temperature = 'Ice',
    this.notes = '',
  });

  final MenuItem menuItem;
  final double unitPrice;
  final int quantity;
  final String size;
  final String sugarLevel;
  final String iceLevel;
  final List<String> toppings;
  final String extraShot;
  final String temperature;
  final String notes;

  double get total => unitPrice * quantity;

  String get summary {
    final parts = [
      size,
      temperature,
      'Sugar $sugarLevel',
      iceLevel,
      if (toppings.isNotEmpty) toppings.join(', '),
      if (extraShot != 'None') extraShot,
      if (notes.trim().isNotEmpty) 'Note: ${notes.trim()}',
    ];
    return parts.join(' - ');
  }

  bool hasSameCustomization(CartItem other) {
    return menuItem.id == other.menuItem.id &&
        size == other.size &&
        sugarLevel == other.sugarLevel &&
        iceLevel == other.iceLevel &&
        extraShot == other.extraShot &&
        temperature == other.temperature &&
        notes.trim() == other.notes.trim() &&
        _sameToppings(toppings, other.toppings);
  }

  bool _sameToppings(List<String> first, List<String> second) {
    if (first.length != second.length) return false;
    for (final topping in first) {
      if (!second.contains(topping)) return false;
    }
    return true;
  }

  CartItem copyWith({
    MenuItem? menuItem,
    double? unitPrice,
    int? quantity,
    String? size,
    String? sugarLevel,
    String? iceLevel,
    List<String>? toppings,
    String? extraShot,
    String? temperature,
    String? notes,
  }) {
    return CartItem(
      menuItem: menuItem ?? this.menuItem,
      unitPrice: unitPrice ?? this.unitPrice,
      quantity: quantity ?? this.quantity,
      size: size ?? this.size,
      sugarLevel: sugarLevel ?? this.sugarLevel,
      iceLevel: iceLevel ?? this.iceLevel,
      toppings: toppings ?? this.toppings,
      extraShot: extraShot ?? this.extraShot,
      temperature: temperature ?? this.temperature,
      notes: notes ?? this.notes,
    );
  }
}
