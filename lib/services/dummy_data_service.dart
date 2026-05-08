import '../data/menu_data.dart';
import '../models/menu_item.dart';

class DummyDataService {
  const DummyDataService._();

  static const List<String> categories = MenuData.categories;
  static const List<MenuItem> menuItems = MenuData.items;
}
