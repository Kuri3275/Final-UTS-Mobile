import 'cart_item.dart';

class OrderHistory {
  const OrderHistory({
    required this.id,
    required this.items,
    required this.orderedAt,
    required this.paymentMethod,
    required this.fulfillmentMethod,
    required this.status,
    this.address = '',
  });

  final String id;
  final List<CartItem> items;
  final DateTime orderedAt;
  final String paymentMethod;
  final String fulfillmentMethod;
  final String status;
  final String address;

  int get totalItems {
    return items.fold<int>(0, (total, item) => total + item.quantity);
  }

  double get subtotal {
    return items.fold<double>(0, (total, item) => total + item.total);
  }

  double get tax => subtotal * 0.1;

  double get deliveryFee => fulfillmentMethod == 'Delivery' ? 9000 : 0;

  double get total => subtotal + tax + deliveryFee;
}
