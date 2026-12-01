import 'package:flutter/material.dart';

class Game {
  final String title;
  final String imagePath; 
  final String description; // Добавили описание для экрана деталей

  const Game({
    required this.title,
    required this.imagePath,
    required this.description,
  });
}

class Lab3Screen extends StatefulWidget {
  const Lab3Screen({super.key});

  @override
  State<Lab3Screen> createState() => _Lab3ScreenState();
}

class _Lab3ScreenState extends State<Lab3Screen> {
  // Список карточек
  final List<Game> games = const [
    Game(
      title: 'Ana De Armas Blade Runner',
      imagePath: 'assets/blade-runner.jpg', 
      description: 'Культовый научно-фантастический фильм Ридли Скотта. Здесь Ана де Армас исполняет роль голограммы Джой.',
    ),
    Game(
      title: 'Ana De Armas',
      imagePath: 'assets/ana-de-armas.jpg', 
      description: 'Ана де Армас — испанский актриса, известная своими ролями в различных фильмах.',
    ),
  ];

  // Список для хранения состояний лайков (по умолчанию все false)
  final List<bool> _likes = [false, false];

  // Функция для переключения лайка и показа Snackbar
  void _toggleLike(int index) {
    setState(() {
      _likes[index] = !_likes[index];
    });

    // Показываем Snackbar
    ScaffoldMessenger.of(context).clearSnackBars(); // Убираем предыдущий, если есть
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_likes[index] ? 'Вам понравилось: ${games[index].title}' : 'Лайк убран'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Захаров Григорий Павлович, Моаисбд-31'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: games.length,
        itemBuilder: (context, index) {
          final game = games[index];
          
          return InkWell(
            // Обработка нажатия на карточку (переход на экран деталей)
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(game: game),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // КАРТИНКА
                  Image.asset(
                    game.imagePath,
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  // ТЕКСТ И ЛАЙК
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            game.title,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Кнопка лайка (сердечко)
                        IconButton(
                          icon: Icon(
                            _likes[index] ? Icons.favorite : Icons.favorite_border,
                            color: _likes[index] ? Colors.red : null,
                          ),
                          onPressed: () => _toggleLike(index),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Экран с детальной информацией
class DetailScreen extends StatelessWidget {
  final Game game;

  const DetailScreen({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(game.title),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              game.imagePath,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                game.description,
                style: const TextStyle(fontSize: 18, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}