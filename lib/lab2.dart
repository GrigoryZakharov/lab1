import 'dart:async';

// 1. ENUMS (Перечисления)
enum ItemStatus { available, outOfStock, comingSoon }

// 2. EXTENSION (Расширение)
// Добавляет удобный метод к перечислению, чтобы выводить красивый текст
extension ItemStatusExtension on ItemStatus {
  String get displayName {
    switch (this) {
      case ItemStatus.available:
        return 'В наличии';
      case ItemStatus.outOfStock:
        return 'Нет в наличии';
      case ItemStatus.comingSoon:
        return 'Скоро';
    }
  }
}

// 3. КЛАССЫ с полями и методами
class GameItem {
  final String title;
  final double price;
  final ItemStatus status;

  GameItem({
    required this.title,
    required this.price,
    this.status = ItemStatus.available, // значение по умолчаниюё
  });

  // Метод класса
  String getInfo() {
    return '$title (Цена: \$${price.toStringAsFixed(2)}) - ${status.displayName}';
  }
}

// Сервис для имитации загрузки данных с сервера
class CatalogService {
  // 4. FUTURE (Асинхронность)
  Future<List<GameItem>> fetchCatalog() async {
    print('\n[Сервер] Загрузка каталога...');
    await Future.delayed(const Duration(seconds: 2)); // Имитация задержки сети

    return [
      GameItem(title: 'Cyberpunk 2077', price: 59.99, status: ItemStatus.available),
      GameItem(title: 'Witcher 3', price: 29.99, status: ItemStatus.outOfStock),
      GameItem(title: 'GTA VI', price: 99.99, status: ItemStatus.comingSoon),
    ];
  }
}

void main() async {
  print('ЛАБОРАТОРНАЯ 2: DART');

  
  // Ждем, пока загрузится Future (асинхронный список)
  List<GameItem> items = await CatalogService().fetchCatalog();

  // 5. GENERICS (Используем List<GameItem>, List<String>)
  List<String> formattedItems = [];

  // 6. LOOPS (Цикл)
  for (var item in items) {
    formattedItems.add(item.getInfo());
  }

  print('\n[Клиент] Получено товаров: ${items.length}');

  // 7. ANONYMOUS FUNCTIONS (Анонимные функции)
  // Используем метод .forEach с анонимной функцией для вывода
  formattedItems.forEach((element) {
    print(' -> $element');
  });

  // Еще одно использование Generics: подсчет доступных игр через анонимную функцию
  var availableCount = items.where((item) => item.status == ItemStatus.available).length;
  print('\nИтого доступно к покупке: $availableCount');
}