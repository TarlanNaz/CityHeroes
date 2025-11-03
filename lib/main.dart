import 'package:yandex_maps_mapkit_lite/mapkit.dart' hide Icon, TextStyle;
import 'package:yandex_maps_mapkit_lite/yandex_map.dart';
import 'package:flutter/material.dart';
import 'package:yandex_maps_mapkit_lite/init.dart' as init;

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
  MapWindow? _mapWindow;

  final List<Widget> _screens = [
    const NewsScreen(),
    MapScreen(onMapCreated: (mapWindow) {}),
    const ProfileScreen(),
  ];
  final Color customColorBorder = const Color(0xFF2C403D);
  final Color customColorIcon = const Color(0xFF05EBCC);
  final Color colorTitle = const Color(0xFFEFEFEE);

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
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _currentIndex == 0
                          ? customColorBorder
                          : Colors.transparent,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.newspaper,
                    size: 35.0,
                    color: _currentIndex == 0
                        ? customColorIcon
                        : Colors.grey.shade600,
                  ),
                ),
                label: 'Новости',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _currentIndex == 1
                          ? customColorBorder
                          : Colors.transparent,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.map,
                    size: 35.0,
                    color: _currentIndex == 1
                        ? customColorIcon
                        : Colors.grey.shade600,
                  ),
                ),
                label: 'Карта',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _currentIndex == 2
                          ? customColorBorder
                          : Colors.transparent,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.account_circle_sharp,
                    size: 35.0,
                    color: _currentIndex == 2
                        ? customColorIcon
                        : Colors.grey.shade600,
                  ),
                ),
                label: 'Профиль',
              ),
            ],
          ),
        ),
        body: _screens[_currentIndex],
      ),
    );
  }
}

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  final Color colorTitle = const Color(0xFFEFEFEE);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Новости'),
        centerTitle: true,
        backgroundColor: colorTitle,
      ),
      body: const Center(
        child: Text('Экран новостей', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class MapScreen extends StatefulWidget {
  final Function(MapWindow) onMapCreated;

  const MapScreen({super.key, required this.onMapCreated});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  MapWindow? _mapWindow;
  final Color colorTitle = const Color(0xFFEFEFEE);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Карта Проектов'),
        centerTitle: true,
        backgroundColor: colorTitle,
        actions: <Widget>[
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xff463F3A), width: 2),
                borderRadius: BorderRadius.circular(15),
                color: Color(0xffEB4A05),
              ),
              child: Center(
                child: Icon(
                  Icons.filter_alt_outlined,
                  size: 35.0,
                  color: colorTitle,
                ),
              ),
            ),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('это фича')));
            },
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

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final Color colorTitle = const Color(0xFFEFEFEE);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль'),
        centerTitle: true,
        backgroundColor: colorTitle,
      ),
      body: const Center(
        child: Text('Экран профиля', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
