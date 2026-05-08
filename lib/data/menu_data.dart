import 'package:flutter/material.dart';

import '../models/menu_item.dart';

class MenuData {
  const MenuData._();

  static const List<String> categories = [
    'Coffee',
    'Non Coffee',
    'Tea',
    'Snack',
    'Dessert',
  ];

  static const List<MenuItem> items = [
    MenuItem(
      id: 'latte',
      name: 'Caramel Latte',
      category: 'Coffee',
      description:
          'Espresso lembut dengan susu creamy dan sentuhan caramel hangat.',
      price: 32000,
      rating: 4.8,
      imageUrl:
          'https://images.unsplash.com/photo-1541167760496-1628856ab772?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFFD9A66A),
      isBestSeller: true,
    ),
    MenuItem(
      id: 'mocha',
      name: 'Velvet Mocha',
      category: 'Coffee',
      description: 'Kopi cokelat pekat dengan foam halus untuk rasa yang kaya.',
      price: 35000,
      rating: 4.7,
      imageUrl:
          'https://images.unsplash.com/photo-1579888071069-c107a6f79d82?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFFB4764F),
      isBestSeller: true,
    ),
    MenuItem(
      id: 'cold-brew',
      name: 'Iced Cold Brew',
      category: 'Coffee',
      description:
          'Cold brew segar, rendah asam, disajikan dengan es batu bening.',
      price: 30000,
      rating: 4.9,
      imageUrl:
          'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFF7EA392),
      isBestSeller: true,
    ),
    MenuItem(
      id: 'americano',
      name: 'Classic Americano',
      category: 'Coffee',
      description:
          'Espresso bold dengan air panas, bersih, aromatik, dan ringan.',
      price: 24000,
      rating: 4.6,
      imageUrl:
          'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFF6F4E37),
    ),
    MenuItem(
      id: 'matcha',
      name: 'Matcha Cloud',
      category: 'Non Coffee',
      description:
          'Matcha earthy dengan susu creamy dan foam lembut yang ringan.',
      price: 38000,
      rating: 4.8,
      imageUrl:
          'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFF8AA06A),
      isBestSeller: true,
    ),
    MenuItem(
      id: 'choco',
      name: 'Belgian Choco',
      category: 'Non Coffee',
      description: 'Cokelat Belgia rich dengan susu hangat dan cocoa dust.',
      price: 33000,
      rating: 4.6,
      imageUrl:
          'https://images.unsplash.com/photo-1517578239113-b03992dcdd25?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFF9C6B4E),
    ),
    MenuItem(
      id: 'lychee-tea',
      name: 'Lychee Tea',
      category: 'Tea',
      description: 'Teh melati dingin dengan lychee segar dan aroma floral.',
      price: 27000,
      rating: 4.5,
      imageUrl:
          'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFFE4B879),
    ),
    MenuItem(
      id: 'croissant',
      name: 'Butter Croissant',
      category: 'Snack',
      description:
          'Croissant flaky dengan butter harum, cocok untuk teman kopi.',
      price: 22000,
      rating: 4.7,
      imageUrl:
          'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFFE0A95C),
    ),
    MenuItem(
      id: 'brownies',
      name: 'Fudge Brownies',
      category: 'Dessert',
      description: 'Brownies cokelat pekat dengan tekstur fudgy dan kacang.',
      price: 26000,
      rating: 4.8,
      imageUrl:
          'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=900&q=80',
      accentColor: Color(0xFF70452E),
    ),
  ];
}
