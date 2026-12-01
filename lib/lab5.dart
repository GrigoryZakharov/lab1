import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// 1. DTO строим модель данных для продукта, который мы получаем с сервера
class ProductDto {
  final int id;
  final String title;
  final String thumbnail;
  final num price;

  ProductDto({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.price,
  });
  // Фабричный конструктор для создания объекта из JSON
  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Без названия',
      thumbnail: json['thumbnail'] ?? '',
      price: json['price'] ?? 0,
    );
  }
}

// 2. ИНТЕРФЕЙС 
abstract class ProductRepository {
  Future<List<ProductDto>> searchProducts(String query);
}

// 3. РЕАЛИЗАЦИЯ (Работа с популярным мок-API DummyJSON)
class ProductRepositoryImpl implements ProductRepository {
  final String baseUrl = 'https://dummyjson.com';

  @override
  Future<List<ProductDto>> searchProducts(String query) async {
    final url = query.isEmpty
        ? Uri.parse('$baseUrl/products?limit=20')
        : Uri.parse('$baseUrl/products/search?q=$query');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['products'] ?? [];
      return list.map((e) => ProductDto.fromJson(e)).toList();
    } else {
      throw Exception('Ошибка сервера: ${response.statusCode}');
    }
  }
}

// 4. UI (Экран)
class Lab5Screen extends StatefulWidget {
  const Lab5Screen({super.key});

  @override
  State<Lab5Screen> createState() => _Lab5ScreenState();
}

class _Lab5ScreenState extends State<Lab5Screen> {
  final ProductRepository _repository = ProductRepositoryImpl();
  final TextEditingController _controller = TextEditingController();
  
  List<ProductDto> _products = [];
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _search(''); // Загружаем данные при старте
  }

  Future<void> _search(String query) async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final products = await _repository.searchProducts(query);
      setState(() => _products = products);
    } catch (e) {
      setState(() => _error = 'Ошибка: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Захаров Григорий Павлович, Моаисбд-31'), // Твои ФИО
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Строка поиска
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Поиск (например, phone)...',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    _search('');
                  },
                ),
              ),
              onSubmitted: (value) => _search(value), // Поиск по Enter
            ),
          ),
          
          // Список карточек
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error.isNotEmpty
                    ? Center(child: Text(_error, style: const TextStyle(color: Colors.red)))
                    : _products.isEmpty
                        ? const Center(child: Text('Ничего не найдено'))
                        : ListView.builder(
                            itemCount: _products.length,
                            itemBuilder: (context, index) {
                              final p = _products[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                child: ListTile(
                                  leading: Image.network(
                                    p.thumbnail,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
                                  ),
                                  title: Text(p.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                                  subtitle: Text('\$${p.price}'),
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