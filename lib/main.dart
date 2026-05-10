import 'package:flutter/material.dart';

import 'models/cart_item.dart';
import 'models/menu_item.dart';
import 'models/order_history.dart';
import 'pages/cart_page.dart';
import 'pages/checkout_page.dart';
import 'pages/history_page.dart';
import 'pages/home_page.dart';
import 'pages/menu_page.dart';
import 'pages/order_success_page.dart';
import 'pages/profile_page.dart';
import 'pages/splash_page.dart';
import 'services/dummy_data_service.dart';

void main() {
  runApp(const CoffeeApp());
}

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const coffeeBrown = Color(0xFF8B5E3C);
    const cream = Color(0xFFFFF8F1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brew Corner',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: coffeeBrown,
          primary: coffeeBrown,
          secondary: const Color(0xFFD9A66A),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: Color(0xFF231812),
          elevation: 0,
          centerTitle: false,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: Color(0xFF231812)),
          displayMedium: TextStyle(color: Color(0xFF231812)),
          displaySmall: TextStyle(color: Color(0xFF231812)),
          headlineLarge: TextStyle(color: Color(0xFF231812)),
          headlineMedium: TextStyle(color: Color(0xFF231812)),
          headlineSmall: TextStyle(color: Color(0xFF231812)),
          titleLarge: TextStyle(color: Color(0xFF231812)),
          titleMedium: TextStyle(color: Color(0xFF231812)),
          titleSmall: TextStyle(color: Color(0xFF231812)),
          bodyLarge: TextStyle(color: Color(0xFF231812)),
          bodyMedium: TextStyle(color: Color(0xFF231812)),
          bodySmall: TextStyle(color: Color(0xFF231812)),
          labelLarge: TextStyle(color: Color(0xFF231812)),
          labelMedium: TextStyle(color: Color(0xFF231812)),
          labelSmall: TextStyle(color: Color(0xFF231812)),
        ),
      ),
      home: const SplashPage(nextPage: MainShell()),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final List<MenuItem> _menuItems = DummyDataService.menuItems;
  final List<CartItem> _cartItems = [];
  final List<OrderHistory> _orderHistory = [];
  final Set<String> _favoriteIds = {};
  int _selectedIndex = 0;

  int get _cartCount {
    return _cartItems.fold<int>(0, (total, item) => total + item.quantity);
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openCartTab() {
    setState(() => _selectedIndex = 2);
  }

  void _openMenuTab() {
    setState(() => _selectedIndex = 1);
  }

  void _openHomeTab() {
    setState(() => _selectedIndex = 0);
  }

  Future<void> _openHistoryPage() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => HistoryPage(orderHistory: _orderHistory),
      ),
    );
  }

  void _toggleFavorite(MenuItem item) {
    setState(() {
      if (_favoriteIds.contains(item.id)) {
        _favoriteIds.remove(item.id);
      } else {
        _favoriteIds.add(item.id);
      }
    });
  }

  void _addToCart(CartItem cartItem) {
    setState(() {
      final index = _cartItems.indexWhere(cartItem.hasSameCustomization);
      if (index == -1) {
        _cartItems.add(cartItem);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(
          quantity: _cartItems[index].quantity + cartItem.quantity,
        );
      }
    });

    _showMessage('Berhasil ditambahkan ke cart');
  }

  void _increaseQuantity(CartItem cartItem) {
    setState(() {
      final index = _cartItems.indexOf(cartItem);
      if (index == -1) return;
      _cartItems[index] = cartItem.copyWith(quantity: cartItem.quantity + 1);
    });
  }

  void _decreaseQuantity(CartItem cartItem) {
    setState(() {
      final index = _cartItems.indexOf(cartItem);
      if (index == -1) return;
      if (cartItem.quantity == 1) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = cartItem.copyWith(quantity: cartItem.quantity - 1);
      }
    });
  }

  void _removeItem(CartItem cartItem) {
    setState(() => _cartItems.remove(cartItem));
    _showMessage('${cartItem.menuItem.name} removed from cart');
  }

  void _openCheckout() {
    if (_cartItems.isEmpty) {
      _showMessage('Your cart is empty.');
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CheckoutPage(
          cartItems: _cartItems,
          onPlaceOrder: _placeOrder,
        ),
      ),
    );
  }

  void _placeOrder({
    required String paymentMethod,
    required String fulfillmentMethod,
    required String address,
  }) {
    setState(() {
      final copiedItems = _cartItems
          .map(
            (item) => CartItem(
              menuItem: item.menuItem,
              unitPrice: item.unitPrice,
              quantity: item.quantity,
              size: item.size,
              sugarLevel: item.sugarLevel,
              iceLevel: item.iceLevel,
              toppings: List<String>.from(item.toppings),
              extraShot: item.extraShot,
              temperature: item.temperature,
              notes: item.notes,
            ),
          )
          .toList();

      _orderHistory.insert(
        0,
        OrderHistory(
          id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
          items: copiedItems,
          orderedAt: DateTime.now(),
          paymentMethod: paymentMethod,
          fulfillmentMethod: fulfillmentMethod,
          address: address,
          status: _orderHistory.length.isEven ? 'Completed' : 'On Process',
        ),
      );
      _cartItems.clear();
    });

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => OrderSuccessPage(
          onViewHistory: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
            _openHistoryPage();
          },
          onBackHome: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
            _openHomeTab();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        menuItems: _menuItems,
        categories: DummyDataService.categories,
        onExploreMenu: _openMenuTab,
        onAddToCart: _addToCart,
        onOpenCart: _openCartTab,
        favoriteIds: _favoriteIds,
        onToggleFavorite: _toggleFavorite,
      ),
      MenuPage(
        menuItems: _menuItems,
        categories: DummyDataService.categories,
        onAddToCart: _addToCart,
        onOpenCart: _openCartTab,
        favoriteIds: _favoriteIds,
        onToggleFavorite: _toggleFavorite,
      ),
      CartPage(
        cartItems: _cartItems,
        onIncrease: _increaseQuantity,
        onDecrease: _decreaseQuantity,
        onRemove: _removeItem,
        onCheckout: _openCheckout,
      ),
      ProfilePage(
        orderCount: _orderHistory.length,
        onOpenHistory: _openHistoryPage,
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF8B5E3C),
        unselectedItemColor: const Color(0xFF9A8678),
        showUnselectedLabels: true,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        iconSize: 24,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.local_cafe_outlined),
            activeIcon: Icon(Icons.local_cafe),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _cartCount > 0,
              label: Text(
                '$_cartCount',
                style: const TextStyle(fontSize: 10),
              ),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: _cartCount > 0,
              label: Text(
                '$_cartCount',
                style: const TextStyle(fontSize: 10),
              ),
              child: const Icon(Icons.shopping_bag),
            ),
            label: 'Cart',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton.extended(
              onPressed: _openCartTab,
              icon: const Icon(Icons.shopping_bag_outlined),
              label: Text(
                'Cart ($_cartCount)',
                style: const TextStyle(fontSize: 14),
              ),
            )
          : null,
    );
  }
}
