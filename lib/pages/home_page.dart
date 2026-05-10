import 'package:flutter/material.dart';

import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../widgets/menu_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    required this.menuItems,
    required this.categories,
    required this.onExploreMenu,
    required this.onAddToCart,
    required this.onOpenCart,
    required this.favoriteIds,
    required this.onToggleFavorite,
    super.key,
  });

  final List<MenuItem> menuItems;
  final List<String> categories;
  final VoidCallback onExploreMenu;
  final void Function(CartItem item) onAddToCart;
  final VoidCallback onOpenCart;
  final Set<String> favoriteIds;
  final void Function(MenuItem item) onToggleFavorite;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  final PageController _bannerController = PageController(viewportFraction: 0.95);
  int _bannerIndex = 0;
  String _query = '';

  static const List<_PromoBanner> _banners = [
    _PromoBanner('Diskon 30%', 'Caramel Latte + Croissant combo', 'Today only'),
    _PromoBanner('Gratis upsize', 'Upgrade medium ke large untuk kopi pilihan', 'Member deal'),
    _PromoBanner('Coffee break', 'Pesan 2 minuman, snack mulai Rp 15K', 'Bundle'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _bannerController.dispose();
    super.dispose();
  }

  List<MenuItem> get _recommended {
    final items = widget.menuItems.where((item) {
      return item.name.toLowerCase().contains(_query.toLowerCase()) ||
          item.category.toLowerCase().contains(_query.toLowerCase());
    }).toList();
    return items.take(4).toList();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final useSingleColumnCards = screenWidth < 430;
    final bestSellers =
        widget.menuItems.where((item) => item.isBestSeller).take(4).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Selamat Datang, Achmad',
                          style: TextStyle(
                            color: Color(0xFF8B6B58),
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Pilih Kopi Sesuai Seleramu',
                          style: TextStyle(
                            fontSize: 25,
                            height: 1.1,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: const Color(0xFFEAD8C7),
                    child: const Icon(Icons.person, color: Color(0xFF8B5E3C)),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
            sliver: SliverToBoxAdapter(
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search coffee, tea, snack...',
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
              height: useSingleColumnCards ? 252 : 224,
              child: PageView.builder(
                controller: _bannerController,
                onPageChanged: (index) => setState(() => _bannerIndex = index),
                itemCount: _banners.length,
                itemBuilder: (context, index) {
                  final banner = _banners[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(0, 16, 8, 8),
                    child: _PromoCard(banner: banner, onTap: widget.onExploreMenu),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _banners.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: _bannerIndex == index ? 22 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: _bannerIndex == index
                        ? const Color(0xFF8B5E3C)
                        : const Color(0xFFE5D7CA),
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
            ),
          ),
          _SectionHeader(title: 'Kategori', action: 'View all', onTap: widget.onExploreMenu),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 96,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                scrollDirection: Axis.horizontal,
                itemCount: widget.categories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return _CategoryPill(category: widget.categories[index]);
                },
              ),
            ),
          ),
          _SectionHeader(title: 'Best seller', action: 'Menu', onTap: widget.onExploreMenu),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
            sliver: useSingleColumnCards
                ? SliverList.builder(
                    itemCount: bestSellers.length,
                    itemBuilder: (context, index) {
                      final item = bestSellers[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == bestSellers.length - 1 ? 0 : 14,
                        ),
                        child: MenuCard(
                          key: ValueKey('home-best-${item.id}'),
                          item: item,
                          onAddToCart: widget.onAddToCart,
                          onOpenCart: widget.onOpenCart,
                          isFavorite: widget.favoriteIds.contains(item.id),
                          onToggleFavorite: () => widget.onToggleFavorite(item),
                          compact: true,
                        ),
                      );
                    },
                  )
                : SliverLayoutBuilder(
                    builder: (context, constraints) {
                      final gridConfig = _GridConfig.fromWidth(
                        constraints.crossAxisExtent,
                        compact: true,
                      );
                      return SliverGrid.builder(
                        itemCount: bestSellers.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: gridConfig.crossAxisCount,
                          mainAxisExtent: gridConfig.mainAxisExtent,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemBuilder: (context, index) {
                          final item = bestSellers[index];
                          return MenuCard(
                            key: ValueKey('home-best-${item.id}'),
                            item: item,
                            onAddToCart: widget.onAddToCart,
                            onOpenCart: widget.onOpenCart,
                            isFavorite: widget.favoriteIds.contains(item.id),
                            onToggleFavorite: () => widget.onToggleFavorite(item),
                            compact: true,
                          );
                        },
                      );
                    },
                  ),
          ),
          _SectionHeader(title: 'Recommended', action: 'Explore', onTap: widget.onExploreMenu),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 96),
            sliver: SliverList.builder(
              itemCount: _recommended.length,
              itemBuilder: (context, index) {
                final item = _recommended[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _RecommendationTile(
                    item: item,
                    isFavorite: widget.favoriteIds.contains(item.id),
                    onFavorite: () => widget.onToggleFavorite(item),
                    onAdd: () => widget.onAddToCart(
                      CartItem(menuItem: item, unitPrice: item.price),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoBanner {
  const _PromoBanner(this.title, this.subtitle, this.label);
  final String title;
  final String subtitle;
  final String label;
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.banner, required this.onTap});

  final _PromoBanner banner;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 24),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1A12),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 420;
          final actionButton = SizedBox(
            width: 52,
            height: 52,
            child: FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFD9A66A),
                foregroundColor: const Color(0xFF2A1A12),
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
              ),
              child: const Icon(Icons.arrow_forward, size: 20),
            ),
          );

          return isCompact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _PromoTextContent(banner: banner, compact: true),
                    Align(
                      alignment: Alignment.centerRight,
                      child: actionButton,
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _PromoTextContent(banner: banner, compact: false),
                    ),
                    const SizedBox(width: 16),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: actionButton,
                    ),
                  ],
                );
        },
      ),
    );
  }
}

class _PromoTextContent extends StatelessWidget {
  const _PromoTextContent({
    required this.banner,
    required this.compact,
  });

  final _PromoBanner banner;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: compact ? MainAxisAlignment.start : MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            banner.label,
            style: const TextStyle(
              color: Color(0xFFFFD6A0),
              fontWeight: FontWeight.w800,
              fontSize: 11,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          banner.title,
          maxLines: compact ? 3 : 3,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: compact ? 20 : 24,
            height: 1.1,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          banner.subtitle,
          maxLines: compact ? 3 : 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFFEFD5BF),
            fontSize: 13,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}

class _GridConfig {
  const _GridConfig({
    required this.crossAxisCount,
    required this.mainAxisExtent,
  });

  final int crossAxisCount;
  final double mainAxisExtent;

  factory _GridConfig.fromWidth(double width, {required bool compact}) {
    if (width >= 880) {
      return _GridConfig(
        crossAxisCount: 4,
        mainAxisExtent: compact ? 224 : 244,
      );
    }
    if (width >= 620) {
      return _GridConfig(
        crossAxisCount: 3,
        mainAxisExtent: compact ? 228 : 248,
      );
    }
    if (width < 390) {
      return _GridConfig(
        crossAxisCount: 1,
        mainAxisExtent: compact ? 196 : 212,
      );
    }
    return _GridConfig(
      crossAxisCount: 2,
      mainAxisExtent: compact ? 232 : 250,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.action, required this.onTap});

  final String title;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
      sliver: SliverToBoxAdapter(
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            TextButton(
              onPressed: onTap,
              child: Text(
                action,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  const _CategoryPill({required this.category});

  final String category;

  IconData get _icon {
    switch (category) {
      case 'Non Coffee':
        return Icons.icecream_outlined;
      case 'Tea':
        return Icons.emoji_food_beverage_outlined;
      case 'Snack':
        return Icons.bakery_dining_outlined;
      case 'Dessert':
        return Icons.cake_outlined;
      default:
        return Icons.local_cafe_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFF0E4DA)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(_icon, color: const Color(0xFF8B5E3C)),
          const SizedBox(height: 8),
          Text(
            category,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _RecommendationTile extends StatelessWidget {
  const _RecommendationTile({
    required this.item,
    required this.isFavorite,
    required this.onFavorite,
    required this.onAdd,
  });

  final MenuItem item;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFF0E4DA)),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: item.accentColor.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.local_cafe, color: Color(0xFF8B5E3C)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(
                  '${item.category} - Rp ${item.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: Color(0xFF8B6B58),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavorite,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            color: const Color(0xFFB3261E),
          ),
          IconButton.filled(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
