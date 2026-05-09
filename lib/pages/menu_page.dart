import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../widgets/menu_card.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({
    required this.menuItems,
    required this.categories,
    required this.onAddToCart,
    required this.onOpenCart,
    required this.favoriteIds,
    required this.onToggleFavorite,
    super.key,
  });

  final List<MenuItem> menuItems;
  final List<String> categories;
  final void Function(CartItem item) onAddToCart;
  final VoidCallback onOpenCart;
  final Set<String> favoriteIds;
  final void Function(MenuItem item) onToggleFavorite;

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  String _query = '';

  List<String> get _categories => ['All', ...widget.categories];

  List<MenuItem> get _filteredItems {
    final query = _query.toLowerCase();
    return widget.menuItems.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesSearch = item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            title: Text(
              'Menu',
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            sliver: SliverToBoxAdapter(
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search menu...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return ChoiceChip(
                    label: Text(category),
                    selected: category == _selectedCategory,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                  );
                },
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 96),
            sliver: _filteredItems.isEmpty
                ? const SliverToBoxAdapter(child: _EmptyMenu())
                : SliverGrid.builder(
                    itemCount: _filteredItems.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.64,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) {
                      final item = _filteredItems[index];
                      return MenuCard(
                        key: ValueKey('menu-${item.id}'),
                        item: item,
                        onAddToCart: widget.onAddToCart,
                        onOpenCart: widget.onOpenCart,
                        isFavorite: widget.favoriteIds.contains(item.id),
                        onToggleFavorite: () => widget.onToggleFavorite(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyMenu extends StatelessWidget {
  const _EmptyMenu();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        children: [
          Icon(Icons.search_off, size: 42, color: Color(0xFF8B5E3C)),
          SizedBox(height: 12),
          Text('Menu tidak ditemukan', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          SizedBox(height: 4),
          Text('Coba kata kunci atau kategori lain.', style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
