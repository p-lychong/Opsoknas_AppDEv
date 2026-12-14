import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'klean_tab.dart';
import 'derleng_tab.dart';
import 'tinh_tab.dart';
import 'setting_tab.dart';

void main() {
  runApp(const OpsoknasApp());
}

class OpsoknasApp extends StatelessWidget {
  const OpsoknasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Opsoknas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF29B6F6)),
        scaffoldBackgroundColor: const Color(0xFFF6F8FB),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeTabScreen(),
    KleanTabScreen(),
    DerLengTabScreen(),
    TinhTabScreen(),
    SettingTabScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: NavigationBar(
          height: 66,
          selectedIndex: _currentIndex,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFF29B6F6).withOpacity(0.16),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: Color(0xFF1E88E5)),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.restaurant_menu_outlined),
              selectedIcon: Icon(
                Icons.restaurant_menu,
                color: Color(0xFF1E88E5),
              ),
              label: 'Klean',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore, color: Color(0xFF1E88E5)),
              label: 'DerLeng',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_bag_outlined),
              selectedIcon: Icon(Icons.shopping_bag, color: Color(0xFF1E88E5)),
              label: 'Tinh',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings, color: Color(0xFF1E88E5)),
              label: 'Setting',
            ),
          ],
        ),
      ),
    );
  }
}

/// Shared sky-blue header used across Home and Klean tabs
class OpsoknasHeader extends StatelessWidget {
  final Widget overlappingCard;
  final double bottomPadding;

  const OpsoknasHeader({
    super.key,
    required this.overlappingCard,
    this.bottomPadding = 112,
  });

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(
            top: topInset + 8,
            bottom: bottomPadding,
            left: 12,
            right: 12,
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF29B6F6), Color(0xFF4FC3F7)],
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                onPressed: () {},
              ),
              Expanded(
                child: Column(
                  children: [
                    const SizedBox(height: 4),
                    const Text(
                      'Opsoknas',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Daily Fun, Food & Finds',
                          style: TextStyle(color: Colors.white, fontSize: 11),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 24,
                          height: 2,
                          color: Colors.white.withOpacity(0.85),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white, size: 26),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.account_circle_outlined,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () {},
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: topInset + 84, left: 12, right: 12),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: overlappingCard,
        ),
      ],
    );
  }
}

class TinhPlaceholderScreen extends StatelessWidget {
  const TinhPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tinh',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF29B6F6),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: const Color(0xFF29B6F6).withOpacity(0.15),
              child: const Icon(
                Icons.shopping_bag_outlined,
                size: 38,
                color: Color(0xFF1E88E5),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Tinh',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Deals, On Sale & Shopping Finds',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
