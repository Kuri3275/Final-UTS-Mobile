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
    final screenWidth = MediaQuery.sizeOf(context).width;
    final useSingleColumn = screenWidth < 430;

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          const SliverAppBar(
            pinned: true,
            title: Text(
              'Menu',
              style: TextStyle(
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
                : useSingleColumn
                    ? SliverList.builder(
                        itemCount: _filteredItems.length,
                        itemBuilder: (context, index) {
                          final item = _filteredItems[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index == _filteredItems.length - 1 ? 0 : 14,
                            ),
                            child: MenuCard(
                              key: ValueKey('menu-${item.id}'),
                              item: item,
                              onAddToCart: widget.onAddToCart,
                              onOpenCart: widget.onOpenCart,
                              isFavorite: widget.favoriteIds.contains(item.id),
                              onToggleFavorite: () => widget.onToggleFavorite(item),
                            ),
                          );
                        },
                      )
                    : SliverLayoutBuilder(
                        builder: (context, constraints) {
                          final gridConfig = _MenuGridConfig.fromWidth(
                            constraints.crossAxisExtent,
                          );
                          return SliverGrid.builder(
                            itemCount: _filteredItems.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: gridConfig.crossAxisCount,
                              mainAxisExtent: gridConfig.mainAxisExtent,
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
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

class _MenuGridConfig {
  const _MenuGridConfig({
    required this.crossAxisCount,
    required this.mainAxisExtent,
  });

  final int crossAxisCount;
  final double mainAxisExtent;

  factory _MenuGridConfig.fromWidth(double width) {
    if (width >= 880) {
      return const _MenuGridConfig(crossAxisCount: 4, mainAxisExtent: 238);
    }
    if (width >= 620) {
      return const _MenuGridConfig(crossAxisCount: 3, mainAxisExtent: 246);
    }
    if (width < 390) {
      return const _MenuGridConfig(crossAxisCount: 1, mainAxisExtent: 208);
    }
    return const _MenuGridConfig(crossAxisCount: 2, mainAxisExtent: 248);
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
        border: Border.all(color: const Color(0xFFF0E4DA)),
      ),
      child: const Column(
        children: [
          Icon(Icons.search_off, size: 42, color: Color(0xFF8B5E3C)),
          SizedBox(height: 12),
          Text(
            'Menu tidak ditemukan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 4),
          Text(
            'Coba kata kunci atau kategori lain.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Color(0xFF8B6B58)),
          ),
        ],
      ),
    );
  }
}
