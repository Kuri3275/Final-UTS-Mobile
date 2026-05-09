import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../widgets/cart_item_tile.dart';

class CartPage extends StatelessWidget {
  const CartPage({
    required this.cartItems,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
    required this.onCheckout,
    super.key,
  });

  final List<CartItem> cartItems;
  final void Function(CartItem cartItem) onIncrease;
  final void Function(CartItem cartItem) onDecrease;
  final void Function(CartItem cartItem) onRemove;
  final VoidCallback onCheckout;

  double get _subtotal {
    return cartItems.fold<double>(0, (total, item) => total + item.total);
  }

  @override
  Widget build(BuildContext context) {
    final tax = _subtotal * 0.1;
    final total = _subtotal + tax;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'My Cart',
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),
        ),
        body: cartItems.isEmpty
            ? const _EmptyCart()
            : ListView.separated(
                padding: const EdgeInsets.all(24),
                itemCount: cartItems.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return CartItemTile(
                    key: ValueKey('${item.menuItem.id}-${item.size}-${item.summary}'),
                    cartItem: item,
                    onIncrease: () => onIncrease(item),
                    onDecrease: () => onDecrease(item),
                    onRemove: () => onRemove(item),
                  );
                },
              ),
        bottomNavigationBar: cartItems.isEmpty
            ? null
            : SafeArea(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _PriceRow(label: 'Subtotal', value: _subtotal),
                      const SizedBox(height: 8),
                      _PriceRow(label: 'Tax 10%', value: tax),
                      const Divider(height: 32),
                      _PriceRow(label: 'Total', value: total, isTotal: true),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: onCheckout,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: Color(0xFFEAD8C7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 42,
                color: Color(0xFF8B5E3C),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Your cart is empty',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your favorite coffee from the menu.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF8B6B58)),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final double value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: isTotal
                  ? const Color(0xFF231812)
                  : const Color(0xFF8B6B58),
              fontWeight: isTotal ? FontWeight.w900 : FontWeight.w600,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
        ),
        Text(
          'Rp ${value.toStringAsFixed(0)}',
          style: TextStyle(
            fontSize: isTotal ? 20 : 15,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
