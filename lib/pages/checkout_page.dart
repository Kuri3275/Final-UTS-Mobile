import 'package:flutter/material.dart';

import '../models/cart_item.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({
    required this.cartItems,
    required this.onPlaceOrder,
    super.key,
  });

  final List<CartItem> cartItems;
  final void Function({
    required String paymentMethod,
    required String fulfillmentMethod,
    required String address,
  }) onPlaceOrder;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController _addressController = TextEditingController();
  String _paymentMethod = 'QRIS';
  String _fulfillmentMethod = 'Pickup';

  double get _subtotal {
    return widget.cartItems.fold<double>(0, (total, item) => total + item.total);
  }

  double get _tax => _subtotal * 0.1;

  double get _deliveryFee => _fulfillmentMethod == 'Delivery' ? 9000 : 0;

  double get _total => _subtotal + _tax + _deliveryFee;

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_fulfillmentMethod == 'Delivery' && _addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Alamat delivery wajib diisi')));
      return;
    }

    widget.onPlaceOrder(
      paymentMethod: _paymentMethod,
      fulfillmentMethod: _fulfillmentMethod,
      address: _addressController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const _SectionTitle('Payment Method'),
          _SegmentedOptions(
            options: const ['Cash', 'QRIS', 'E-Wallet'],
            selected: _paymentMethod,
            onSelected: (value) => setState(() => _paymentMethod = value),
          ),
          const SizedBox(height: 24),
          const _SectionTitle('Pickup Method'),
          _SegmentedOptions(
            options: const ['Pickup', 'Delivery'],
            selected: _fulfillmentMethod,
            onSelected: (value) => setState(() => _fulfillmentMethod = value),
          ),
          if (_fulfillmentMethod == 'Delivery') ...[
            const SizedBox(height: 16),
            TextField(
              controller: _addressController,
              minLines: 2,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Alamat delivery dummy',
                prefixIcon: const Icon(Icons.location_on_outlined),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
          const _SectionTitle('Order Summary'),
          ...widget.cartItems.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFF0E4DA)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        '${item.quantity}x ${item.menuItem.name}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        'Rp ${item.total.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.summary,
                    style: const TextStyle(
                      color: Color(0xFF8B6B58),
                      height: 1.4,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 90),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PriceRow(label: 'Subtotal', value: _subtotal),
              const SizedBox(height: 8),
              _PriceRow(label: 'Tax 10%', value: _tax),
              const SizedBox(height: 8),
              _PriceRow(label: 'Delivery', value: _deliveryFee),
              const Divider(height: 28),
              _PriceRow(label: 'Total', value: _total, isTotal: true),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Place Order'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _SegmentedOptions extends StatelessWidget {
  const _SegmentedOptions({
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<String> options;
  final String selected;
  final void Function(String value) onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: options.map((option) {
        return ChoiceChip(
          label: Text(option),
          selected: option == selected,
          onSelected: (_) => onSelected(option),
        );
      }).toList(),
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
              color: isTotal ? const Color(0xFF231812) : const Color(0xFF8B6B58),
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
