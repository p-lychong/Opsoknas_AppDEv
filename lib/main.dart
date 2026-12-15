import 'package:flutter/material.dart';
import 'home_tab.dart';
import 'klean_tab.dart';
import 'derleng_tab.dart';
import 'tinh_tab.dart';
import 'setting_tab.dart';
import 'profile_tab.dart';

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
        colorScheme:
            ColorScheme.fromSeed(
              seedColor: const Color(0xFF087F8C),
              brightness: Brightness.light,
            ).copyWith(
              primary: const Color(0xFF087F8C),
              secondary: const Color(0xFFFF9F68),
            ),
        scaffoldBackgroundColor: const Color(0xFFF7F8F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8F5),
          foregroundColor: Color(0xFF172B2B),
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          height: 70,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFF087F8C).withValues(alpha: .12),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: 11,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
            ),
          ),
        ),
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

  late final List<Widget> _pages = [
    HomeTabScreen(),
    KleanTabScreen(),
    DerLengTabScreen(),
    TinhTabScreen(),
    SettingTabScreen(onBack: () => setState(() => _currentIndex = 0)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: IndexedStack(index: _currentIndex, children: _pages),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.fromLTRB(16, 8, 16, 10),
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF172B2B).withValues(alpha: .10),
                blurRadius: 20,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              _navigationItem(0, Icons.home_outlined, 'Home'),
              _navigationItem(1, Icons.restaurant_menu_outlined, 'Klean'),
              _navigationItem(2, Icons.explore_outlined, 'DerLeng'),
              _navigationItem(3, Icons.shopping_bag_outlined, 'Tinh'),
              _navigationItem(4, Icons.settings_outlined, 'Setting'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navigationItem(int index, IconData icon, String label) {
    final selected = _currentIndex == index;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => setState(() => _currentIndex = index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 52,
            decoration: BoxDecoration(
              color: selected ? const Color(0xFF0063B1) : Colors.transparent,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  selected ? _selectedNavigationIcon(index) : icon,
                  color: selected ? Colors.white : const Color(0xFF475569),
                  size: 19,
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? Colors.white : const Color(0xFF475569),
                    fontSize: 9.5,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _selectedNavigationIcon(int index) => switch (index) {
    0 => Icons.home_rounded,
    1 => Icons.restaurant_menu,
    2 => Icons.explore,
    3 => Icons.shopping_bag,
    _ => Icons.settings,
  };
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
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white, size: 26),
                tooltip: 'Search places, food and more',
                onPressed: () {
                  showSearch<String>(
                    context: context,
                    delegate: OpsoknasSearchDelegate(),
                  );
                },
              ),
              IconButton(
                icon: const Icon(
                  Icons.account_circle_outlined,
                  color: Colors.white,
                  size: 28,
                ),
                tooltip: 'Profile and settings',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ProfileTabScreen(),
                    ),
                  );
                },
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
                color: Colors.black.withValues(alpha: 0.08),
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

class _SearchEntry {
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;

  const _SearchEntry(this.title, this.subtitle, this.category, this.icon);
}

class OpsoknasSearchDelegate extends SearchDelegate<String> {
  static const _entries = [
    _SearchEntry(
      'Noodle House 1989',
      'Khmer noodles · Local favorite',
      'Food',
      Icons.ramen_dining,
    ),
    _SearchEntry(
      'Makara Street BBQ',
      'Street food · BBQ',
      'Food',
      Icons.outdoor_grill,
    ),
    _SearchEntry(
      'The Secret Garden',
      'Garden café · Outdoor seating',
      'Café',
      Icons.local_cafe_outlined,
    ),
    _SearchEntry(
      'Tonle View Café',
      'Riverfront café',
      'Café',
      Icons.coffee_outlined,
    ),
    _SearchEntry(
      'Angkor Wat',
      'Siem Reap · World Heritage',
      'Travel',
      Icons.account_balance_outlined,
    ),
    _SearchEntry(
      'Phnom Kulen',
      'Siem Reap · National Park',
      'Travel',
      Icons.waterfall_chart,
    ),
    _SearchEntry(
      'Koh Rong',
      'Island getaway',
      'Travel',
      Icons.beach_access_outlined,
    ),
    _SearchEntry(
      'Tenh Online',
      'Deals, shopping and local finds',
      'Shopping',
      Icons.shopping_bag_outlined,
    ),
    _SearchEntry(
      'The 7 Habits of Highly Effective People',
      'Book Shop · Self-growth',
      'Books',
      Icons.menu_book_outlined,
    ),
    _SearchEntry(
      'Store Z Oversized Tee',
      'Streetwear · Local brand',
      'Shopping',
      Icons.checkroom_outlined,
    ),
  ];

  @override
  String get searchFieldLabel => 'Search food, cafés, places…';

  @override
  ThemeData appBarTheme(BuildContext context) => Theme.of(context).copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Color(0xFF14213D),
      elevation: 0,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      hintStyle: TextStyle(color: Color(0xFF8992A5)),
      border: InputBorder.none,
    ),
  );

  @override
  List<Widget> buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(
        tooltip: 'Clear search',
        onPressed: () => query = '',
        icon: const Icon(Icons.close_rounded),
      ),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    tooltip: 'Back',
    onPressed: () => close(context, ''),
    icon: const Icon(Icons.arrow_back_rounded),
  );

  @override
  Widget buildSuggestions(BuildContext context) => _buildMatches(context);

  @override
  Widget buildResults(BuildContext context) => _buildMatches(context);

  Widget _buildMatches(BuildContext context) {
    final normalizedQuery = query.trim().toLowerCase();
    final matches = _entries.where((entry) {
      if (normalizedQuery.isEmpty) return true;
      return '${entry.title} ${entry.subtitle} ${entry.category}'
          .toLowerCase()
          .contains(normalizedQuery);
    }).toList();

    if (matches.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off_rounded, size: 42, color: Color(0xFF9AA3B3)),
            SizedBox(height: 10),
            Text(
              'No matches yet',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 4),
            Text(
              'Try a food, café, or destination name.',
              style: TextStyle(color: Color(0xFF6B7590)),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      itemCount: matches.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final entry = matches[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFE8F4FA),
              foregroundColor: const Color(0xFF087F8C),
              child: Icon(entry.icon),
            ),
            title: Text(
              entry.title,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(entry.subtitle),
            trailing: Text(
              entry.category,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF087F8C),
                fontWeight: FontWeight.w700,
              ),
            ),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => _SearchEntryDetails(entry: entry),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SearchEntryDetails extends StatelessWidget {
  final _SearchEntry entry;

  const _SearchEntryDetails({required this.entry});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(entry.category)),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 38,
              backgroundColor: const Color(0xFFE8F4FA),
              foregroundColor: const Color(0xFF087F8C),
              child: Icon(entry.icon, size: 36),
            ),
            const SizedBox(height: 18),
            Text(
              entry.title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              entry.subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF6B7590)),
            ),
          ],
        ),
      ),
    ),
  );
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
              backgroundColor: const Color(0xFF29B6F6).withValues(alpha: 0.15),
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
