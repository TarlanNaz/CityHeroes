import 'package:flutter/material.dart';
import 'package:yandex_maps_mapkit_lite/init.dart' as init;
import 'package:yandex_maps_mapkit_lite/mapkit.dart'
    as yandex
    hide Icon, TextStyle;
import 'package:yandex_maps_mapkit_lite/yandex_map.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init.initMapkit(apiKey: 'e11dd08d-82b2-434e-b036-c1e874e449e7');
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const NewsScreen(),
    MapScreen(onMapCreated: (mapWindow) {}),
    const ProfileScreen(),
  ];

  final Color customColorBorder = const Color(0xFF2C403D);
  final Color customColorIcon = const Color(0xFF05EBCC);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.grey.shade300, width: 1),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            backgroundColor: Colors.white,
            selectedItemColor: customColorIcon,
            unselectedItemColor: Colors.grey.shade600,
            items: [
              BottomNavigationBarItem(
                icon: _navIcon(Icons.newspaper, 0),
                label: 'Новости',
              ),
              BottomNavigationBarItem(
                icon: _navIcon(Icons.map, 1),
                label: 'Карта',
              ),
              BottomNavigationBarItem(
                icon: _navIcon(Icons.account_circle_sharp, 2),
                label: 'Профиль',
              ),
            ],
          ),
        ),
        body: _screens[_currentIndex],
      ),
    );
  }

  Widget _navIcon(IconData icon, int index) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(
          color: _currentIndex == index
              ? const Color(0xFF2C403D)
              : Colors.transparent,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        size: 35.0,
        color: _currentIndex == index
            ? const Color(0xFF05EBCC)
            : Colors.grey.shade600,
      ),
    );
  }
}

// ТОП ПРОЕКТЫ
class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  final Color colorTitle = const Color(0xFFEFEFEE);
  final Color buttonColor = const Color(0xFFEB4A05);
  final Color borderColor = const Color(0xFF463F3A);

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> projects = [
      {
        'title': 'НАЦИОНАЛЬНЫЙ ПРОЕКТ «ОБРАЗОВАНИЕ»',
        'description':
            'Развитие образования: новые школы, технопарки и цифровые уроки.',
        'image': 'assets/images/education.jpg',
      },
      {
        'title': 'НАЦИОНАЛЬНЫЙ ПРОЕКТ «ДЕМОГРАФИЯ»',
        'description':
            'Созданы новые детсады и современные спортивные объекты.',
        'image': 'assets/images/demography.jpg',
      },
      {
        'title': 'НАЦПРОЕКТ «ЖИЛЬЁ И ГОРОДСКАЯ СРЕДА»',
        'description': 'Новые дворы и жильё.',
        'image': 'assets/images/city.jpg',
      },
      {
        'title': 'НАЦИОНАЛЬНЫЙ ПРОЕКТ «ЭКОЛОГИЯ»',
        'description': 'Омск стал чище!',
        'image': 'assets/images/ecology.jpg',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorTitle,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'ТОП ПРОЕКТОВ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black,
          ),
        ),
        leading: _circleButton(
          icon: Icons.notifications_none,
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Уведомления пока недоступны')),
            );
          },
        ),
        actions: [
          _circleButton(
            icon: Icons.filter_alt_outlined,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Фильтр скоро будет!')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(project['title']!),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(project['image']!, fit: BoxFit.cover),
                      const SizedBox(height: 12),
                      Text(project['description']!),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Закрыть'),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8F8),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                    child: Image.asset(
                      project['image']!,
                      width: 135,
                      height: 135,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            project['title']!,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            project['description']!,
                            style: const TextStyle(fontSize: 12, height: 1.3),
                          ),
                        ],
                      ),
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

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Center(
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: buttonColor,
            border: Border.all(color: borderColor, width: 2),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            icon: Icon(icon, color: Colors.white, size: 26),
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }
}

// КАРТА ПРОЕКТОВ
class MapScreen extends StatefulWidget {
  final Function(yandex.MapWindow) onMapCreated;

  const MapScreen({super.key, required this.onMapCreated});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  yandex.MapWindow? _mapWindow;
  final Color colorTitle = const Color(0xFFEFEFEE);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorTitle,
        centerTitle: true,
        elevation: 0,
        title: const Text(
          'КАРТА ПРОЕКТОВ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFEB4A05),
                border: Border.all(color: Color(0xFF463F3A), width: 2),
                borderRadius: BorderRadius.circular(100),
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.notifications_none,
                  color: Colors.white,
                  size: 26,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Уведомления пока недоступны'),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFEB4A05),
                  border: Border.all(color: Color(0xFF463F3A), width: 2),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.filter_alt_outlined,
                    color: Colors.white,
                    size: 26,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Фильтр скоро будет!')),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      body: YandexMap(
        onMapCreated: (mapWindow) {
          _mapWindow = mapWindow;
          widget.onMapCreated(mapWindow);
        },
      ),
    );
  }
}

// ПРОФИЛЬ
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final Color buttonColor = const Color(0xFFEB4A05);
  final Color borderColor = const Color(0xFF463F3A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ПРОФИЛЬ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 40),

              const Center(
                child: Text(
                  'Елизавета Соколова',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'Россия, Омск',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 40),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8F8),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ваши голосования:',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildStatRow('Участвовала:', '17'),
                    _buildStatRow('Повлияла на:', '5 проектов'),
                    _buildStatRow('Активность:', 'выше 90% пользователей'),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              Center(
                child: Container(
                  width: 200,
                  height: 60,
                  decoration: BoxDecoration(
                    color: buttonColor,
                    border: Border.all(color: borderColor, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Выход'),
                          content: const Text('Вы уверены, что хотите выйти?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Отмена'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                // Дополнительная логика выхода
                              },
                              child: const Text('Выйти'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: const Text(
                      'ВЫЙТИ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
