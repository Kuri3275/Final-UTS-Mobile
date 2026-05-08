import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../widgets/coffee_image.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({
    required this.item,
    required this.onAddToCart,
    required this.onOpenCart,
    required this.isFavorite,
    required this.onToggleFavorite,
    super.key,
  });

  final MenuItem item;
  final void Function(CartItem item) onAddToCart;
  final VoidCallback onOpenCart;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final TextEditingController _notesController = TextEditingController();

  String _selectedSize = 'Medium';
  String _sugarLevel = '50%';
  String _iceLevel = 'Normal Ice';
  String _extraShot = 'None';
  String _temperature = 'Ice';
  late bool _isFavorite = widget.isFavorite;
  int _quantity = 1;
  final Set<String> _toppings = {};

  static const List<String> _sizes = ['Small', 'Medium', 'Large'];
  static const List<String> _sugarLevels = ['0%', '25%', '50%', '75%', '100%'];
  static const List<String> _iceLevels = [
    'No Ice',
    'Less Ice',
    'Normal Ice',
    'Extra Ice',
  ];
  static const List<String> _toppingOptions = [
    'Boba',
    'Jelly',
    'Whipped Cream',
    'Cheese Foam',
    'Oreo Crumbs',
  ];
  static const List<String> _extraShots = ['None', '1x Espresso', '2x Espresso'];
  static const List<String> _temperatures = ['Hot', 'Ice'];

  double get _sizePrice {
    switch (_selectedSize) {
      case 'Small':
        return -3000;
      case 'Large':
        return 5000;
      default:
        return 0;
    }
  }

  double get _toppingPrice => _toppings.length * 4000;

  double get _shotPrice {
    switch (_extraShot) {
      case '1x Espresso':
        return 6000;
      case '2x Espresso':
        return 10000;
      default:
        return 0;
    }
  }

  double get _unitPrice => widget.item.price + _sizePrice + _toppingPrice + _shotPrice;

  double get _totalPrice => _unitPrice * _quantity;

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _addToCart() {
    widget.onAddToCart(
      CartItem(
        menuItem: widget.item,
        unitPrice: _unitPrice,
        quantity: _quantity,
        size: _selectedSize,
        sugarLevel: _sugarLevel,
        iceLevel: _iceLevel,
        toppings: _toppings.toList(),
        extraShot: _extraShot,
        temperature: _temperature,
        notes: _notesController.text,
      ),
    );
    widget.onOpenCart();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              leading: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              ),
              title: Text(
                widget.item.name,
                style: const TextStyle(fontWeight: FontWeight.w900),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    setState(() => _isFavorite = !_isFavorite);
                    widget.onToggleFavorite();
                  },
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                  ),
                  color: const Color(0xFFB3261E),
                ),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.all(24),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Hero(
                      tag: widget.item.id,
                      child: CoffeeImage(
                        imageUrl: widget.item.imageUrl,
                        width: double.infinity,
                        height: 300,
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.item.name,
                            style: const TextStyle(
                              fontSize: 28,
                              height: 1.1,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        _RatingBadge(rating: widget.item.rating),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.item.description,
                      style: const TextStyle(
                        color: Color(0xFF7A5F4F),
                        height: 1.5,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Harga dasar Rp ${widget.item.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Color(0xFF8B5E3C),
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _OptionGroup(
                      title: 'Size',
                      options: _sizes,
                      selected: _selectedSize,
                      onSelected: (value) => setState(() => _selectedSize = value),
                    ),
                    _OptionGroup(
                      title: 'Sugar Level',
                      options: _sugarLevels,
                      selected: _sugarLevel,
                      onSelected: (value) => setState(() => _sugarLevel = value),
                    ),
                    _OptionGroup(
                      title: 'Ice Level',
                      options: _iceLevels,
                      selected: _iceLevel,
                      onSelected: (value) => setState(() => _iceLevel = value),
                    ),
                    const _SectionTitle('Topping'),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _toppingOptions.map((topping) {
                        final selected = _toppings.contains(topping);
                        return FilterChip(
                          label: Text(topping),
                          selected: selected,
                          onSelected: (_) {
                            setState(() {
                              selected
                                  ? _toppings.remove(topping)
                                  : _toppings.add(topping);
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    _OptionGroup(
                      title: 'Extra Shot',
                      options: _extraShots,
                      selected: _extraShot,
                      onSelected: (value) => setState(() => _extraShot = value),
                    ),
                    _OptionGroup(
                      title: 'Temperature',
                      options: _temperatures,
                      selected: _temperature,
                      onSelected: (value) => setState(() => _temperature = value),
                    ),
                    const _SectionTitle('Notes'),
                    TextField(
                      controller: _notesController,
                      minLines: 2,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'contoh: jangan terlalu manis',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(child: _SectionTitle('Jumlah')),
                        _QuantitySelector(
                          quantity: _quantity,
                          onMinus: () {
                            if (_quantity == 1) return;
                            setState(() => _quantity--);
                          },
                          onPlus: () => setState(() => _quantity++),
                        ),
                      ],
                    ),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total', style: TextStyle(color: Color(0xFF8B6B58))),
                    Text(
                      'Rp ${_totalPrice.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _addToCart,
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('Add To Cart'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  const _RatingBadge({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1D6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          const Icon(Icons.star, size: 18, color: Colors.amber),
          const SizedBox(width: 4),
          Text(rating.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class _OptionGroup extends StatelessWidget {
  const _OptionGroup({
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final String title;
  final List<String> options;
  final String selected;
  final void Function(String value) onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle(title),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: options.map((option) {
              return ChoiceChip(
                label: Text(option),
                selected: option == selected,
                onSelected: (_) => onSelected(option),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  const _QuantitySelector({
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });

  final int quantity;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFF0E4DA)),
      ),
      child: Row(
        children: [
          IconButton.filledTonal(onPressed: onMinus, icon: const Icon(Icons.remove)),
          SizedBox(
            width: 36,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
          IconButton.filled(onPressed: onPlus, icon: const Icon(Icons.add)),
        ],
      ),
    );
  }
}
