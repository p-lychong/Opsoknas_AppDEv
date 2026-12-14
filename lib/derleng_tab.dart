import 'package:flutter/material.dart';
import 'main.dart';

class DerLengTabScreen extends StatefulWidget {
  const DerLengTabScreen({super.key});

  @override
  State<DerLengTabScreen> createState() => _DerLengTabScreenState();
}

class _DerLengTabScreenState extends State<DerLengTabScreen> {
  static const Color activeBlue = Color(0xFF1E88E5);
  int _selectedExploreFilter = 0;

  final List<_CategoryItem> _topCategories = const [
    _CategoryItem('Outdoor Pub', Icons.local_bar, Color(0xFFEC407A)),
    _CategoryItem('Cafe Hopping', Icons.castle, Color(0xFF29B6F6)),
    _CategoryItem('Skybar', Icons.apartment, Color(0xFFFF7043)),
    _CategoryItem('Weekends', Icons.beach_access, Color(0xFF66BB6A)),
  ];

  final List<_CategoryItem> _subCategories = const [
    _CategoryItem('Private Villa', Icons.villa, Color(0xFF26A69A)),
    _CategoryItem('បោះតង់ ជ្រើសរើស', Icons.park, Color(0xFF2E7D32)),
    _CategoryItem('ជិះទូក ស្នាក់នៅ', Icons.directions_boat, Color(0xFF0288D1)),
    _CategoryItem('ភ្នំស្នួល', Icons.terrain, Color(0xFF5D4037)),
    _CategoryItem('កោះស្តេច', Icons.landscape, Color(0xFF7E57C2)),
  ];

  final List<_AttractionItem> _topAttractions = [
    _AttractionItem(
      title: 'Angkor Wat',
      subtitle: 'Siem Reap · UNESCO World Heritage',
      badge: 'CULTURE & HERITAGE',
      badgeColor: Color(0xFF1565C0),
      rating: 4.8,
      distance: '320 km',
      colors: [Color(0xFF5D4037), Color(0xFF3E2723)],
      icon: Icons.account_balance,
    ),
    _AttractionItem(
      title: 'Phnom Kulen',
      subtitle: 'Siem Reap · National Park',
      badge: 'NATURE & WATERFALL',
      badgeColor: Color(0xFF2E7D32),
      rating: 4.7,
      distance: '350 km',
      colors: [Color(0xFF26A69A), Color(0xFF00695C)],
      icon: Icons.waterfall_chart,
    ),
    _AttractionItem(
      title: 'Koh Rong',
      subtitle: 'Sihanoukville · Island Getaway',
      badge: 'BEACH & ISLAND',
      badgeColor: Color(0xFF0288D1),
      rating: 4.6,
      distance: '230 km',
      colors: [Color(0xFF29B6F6), Color(0xFF01579B)],
      icon: Icons.beach_access,
    ),
    _AttractionItem(
      title: 'Bokor Hill',
      subtitle: 'Kampot · Mountain Mist',
      badge: 'HIGHLAND',
      badgeColor: Color(0xFF6A1B9A),
      rating: 4.7,
      distance: '148 km',
      colors: [Color(0xFF7E57C2), Color(0xFF4527A0)],
      icon: Icons.filter_hdr,
    ),
  ];

  final List<_GetawayCityItem> _travelGetaways = const [
    _GetawayCityItem('Kep', '3h 30m', Icons.water, Color(0xFF0288D1)),
    _GetawayCityItem('Kampot', '3h 15m', Icons.kayaking, Color(0xFF00897B)),
    _GetawayCityItem('Kirirom', '3h', Icons.forest, Color(0xFF43A047)),
    _GetawayCityItem('Bokor', '3h 45m', Icons.cloud, Color(0xFFFB8C00)),
    _GetawayCityItem(
      'Koh Rong',
      '3h 55m',
      Icons.beach_access,
      Color(0xFF1E88E5),
    ),
    _GetawayCityItem('Mondulkiri', '5h 50m', Icons.pets, Color(0xFFFDD835)),
  ];

  final List<_WeekendSpotItem> _weekendSpots = [
    _WeekendSpotItem(
      title: 'The Lake House',
      subtitle: 'Resort & Restaurant',
      badge: '28 km',
      rating: 4.7,
      reviews: 320,
      tags: ['Big Space', 'Lake View', 'Family Friendly'],
      driveTime: '35–40 min drive',
      colors: [Color(0xFF37474F), Color(0xFF1C313A)],
    ),
    _WeekendSpotItem(
      title: 'Woodland Garden',
      subtitle: 'Café · Restaurant · Bar',
      badge: '32 km',
      rating: 4.6,
      reviews: 514,
      tags: ['Garden', 'Open Air', 'Live Music'],
      driveTime: '40–45 min drive',
      colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
    ),
    _WeekendSpotItem(
      title: 'Palm Resort & Dining',
      subtitle: 'Resort · Restaurant · Pool',
      badge: '19 km',
      rating: 4.5,
      reviews: 218,
      tags: ['Pool', 'Big Space', 'Good for Group'],
      driveTime: '25–30 min drive',
      colors: [Color(0xFF00838F), Color(0xFF004D40)],
    ),
  ];

  final List<String> _exploreFilters = [
    'ទាំងអស់',
    'ម្ហូបអាហារ',
    'កាហ្វេក្តីស្រមៃ',
    'សកម្មភាពកម្សាន្ត',
  ];

  final List<_ExplorePlaceItem> _explorePlaces = [
    _ExplorePlaceItem(
      'Grilled River Fish',
      'Khmer Food • Grilled • Local',
      4.7,
      320,
      '2.8 km',
      175,
      [Color(0xFF5D4037), Color(0xFF212121)],
    ),
    _ExplorePlaceItem(
      'Khmer Noodle Set',
      'Khmer Food • Noodles • Traditional',
      4.5,
      278,
      '3.6 km',
      205,
      [Color(0xFF689F38), Color(0xFF33691E)],
    ),
    _ExplorePlaceItem(
      'Crispy Pork Belly',
      'Khmer Food • Grilled • Savory',
      4.6,
      514,
      '3.1 km',
      195,
      [Color(0xFFD84315), Color(0xFF4E342E)],
    ),
    _ExplorePlaceItem(
      'Woodland Garden',
      'Café • Restaurant • Garden',
      4.6,
      514,
      '4.2 km',
      175,
      [Color(0xFF00796B), Color(0xFF004D40)],
    ),
    _ExplorePlaceItem(
      'Fish Amok with Rice',
      'Khmer Food • Curry • Signature',
      4.8,
      410,
      '3.9 km',
      185,
      [Color(0xFFF57C00), Color(0xFFE65100)],
    ),
    _ExplorePlaceItem(
      'Riverside Retreat',
      'Restaurant • River View • Open Air',
      4.8,
      410,
      '5.6 km',
      165,
      [Color(0xFF0288D1), Color(0xFF01579B)],
    ),
    _ExplorePlaceItem(
      'Grilled River Fish',
      'Khmer Food • Grilled • Local',
      4.7,
      320,
      '2.8 km',
      175,
      [Color(0xFF5D4037), Color(0xFF212121)],
    ),
    _ExplorePlaceItem(
      'Khmer Noodle Set',
      'Khmer Food • Noodles • Traditional',
      4.5,
      278,
      '3.6 km',
      205,
      [Color(0xFF689F38), Color(0xFF33691E)],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: OpsoknasHeader(
            overlappingCard: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _topCategories
                      .map((c) => _categoryTile(c, size: 46))
                      .toList(),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _subCategories
                      .map((c) => _categoryTile(c, size: 40))
                      .toList(),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: _buildTopAttractionsSection()),
        SliverToBoxAdapter(child: _buildTravelGetawaysSection()),
        SliverToBoxAdapter(child: _buildWeekendGetawaySection()),
        SliverToBoxAdapter(child: _buildExploreSection()),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }

  Widget _categoryTile(_CategoryItem item, {required double size}) {
    return SizedBox(
      width: 64,
      child: Column(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.color.withOpacity(0.14),
              border: Border.all(color: item.color.withOpacity(0.45)),
            ),
            child: Icon(item.icon, color: item.color, size: size * 0.52),
          ),
          const SizedBox(height: 6),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildTopAttractionsSection() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(Icons.location_on, color: Colors.green, size: 16),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Top Travel Attractions in Cambodia ⛰️',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Must-visit places, nature, culture & hidden gems.',
                        style: TextStyle(fontSize: 10.5, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 175,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _topAttractions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final place = _topAttractions[index];
                return SizedBox(
                  width: 148,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 108,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              gradient: LinearGradient(colors: place.colors),
                            ),
                            child: Icon(
                              place.icon,
                              color: Colors.white38,
                              size: 42,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: place.badgeColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                place.badge,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 6,
                            right: 6,
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => place.isFav = !place.isFav),
                              child: CircleAvatar(
                                radius: 13,
                                backgroundColor: Colors.black45,
                                child: Icon(
                                  place.isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 14,
                                  color: place.isFav
                                      ? Colors.redAccent
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        place.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        place.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9.5,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 12),
                          const SizedBox(width: 2),
                          Text(
                            '${place.rating}',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.near_me,
                            size: 11,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            place.distance,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTravelGetawaysSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFE3F2FD), Color(0xFFFFFFFF)],
        ),
        border: Border.all(color: const Color(0xFFBBDEFB)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.luggage, color: activeBlue, size: 18),
              const SizedBox(width: 6),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Travel Getaways',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0D47A1),
                      ),
                    ),
                    Text(
                      'Holidays, weekends & quick trips from the city.',
                      style: TextStyle(fontSize: 10.5, color: Colors.blueGrey),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'See all >',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: activeBlue,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _travelGetaways.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.85,
            ),
            itemBuilder: (context, index) {
              final city = _travelGetaways[index];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: city.color.withOpacity(0.15),
                      child: Icon(city.icon, size: 16, color: city.color),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            city.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '🚗 ${city.duration}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 9,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWeekendGetawaySection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFFE0F7FA),
                child: Icon(Icons.wb_sunny, color: Colors.orange, size: 16),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekend Getaway ☀️',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Resorts & restaurants with big space, just outside the city.',
                      style: TextStyle(fontSize: 10.5, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 215,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _weekendSpots.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final spot = _weekendSpots[index];
                return Container(
                  width: 156,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 92,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: LinearGradient(colors: spot.colors),
                            ),
                            child: const Icon(
                              Icons.villa,
                              color: Colors.white38,
                              size: 36,
                            ),
                          ),
                          Positioned(
                            top: 6,
                            left: 6,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '📍 ${spot.badge}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => spot.isFav = !spot.isFav),
                              child: CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.black45,
                                child: Icon(
                                  spot.isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 13,
                                  color: spot.isFav
                                      ? Colors.redAccent
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        spot.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        spot.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9.5,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 12),
                          const SizedBox(width: 2),
                          Text(
                            '${spot.rating} (${spot.reviews})',
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 3,
                        runSpacing: 2,
                        children: spot.tags
                            .map(
                              (t) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 1.5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE3F2FD),
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Text(
                                  t,
                                  style: const TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                    color: activeBlue,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '🕒 ${spot.driveTime}',
                            style: const TextStyle(
                              fontSize: 8.5,
                              color: Colors.grey,
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              3,
              (i) => Container(
                width: i == 0 ? 14 : 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: i == 0 ? activeBlue : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExploreSection() {
    final leftItems = <_ExplorePlaceItem>[];
    final rightItems = <_ExplorePlaceItem>[];
    for (int i = 0; i < _explorePlaces.length; i++) {
      (i.isEven ? leftItems : rightItems).add(_explorePlaces[i]);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                const Text(
                  '✨ Explore',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                const SizedBox(width: 10),
                ...List.generate(_exploreFilters.length, (index) {
                  final selected = _selectedExploreFilter == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(
                        _exploreFilters[index],
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: selected ? Colors.white : Colors.grey[800],
                        ),
                      ),
                      selected: selected,
                      selectedColor: activeBlue,
                      backgroundColor: Colors.white,
                      visualDensity: VisualDensity.compact,
                      onSelected: (_) =>
                          setState(() => _selectedExploreFilter = index),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: leftItems.map(_buildExplorePhotoCard).toList(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  children: rightItems.map(_buildExplorePhotoCard).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExplorePhotoCard(_ExplorePlaceItem item) {
    return Container(
      height: item.height,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: item.colors,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () => setState(() => item.isFav = !item.isFav),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: Colors.black45,
                child: Icon(
                  item.isFav ? Icons.favorite : Icons.favorite_border,
                  size: 15,
                  color: item.isFav ? Colors.redAccent : Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  item.meta,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 13),
                    const SizedBox(width: 3),
                    Text(
                      '${item.rating} (${item.reviews})  |  ${item.distance}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryItem {
  final String label;
  final IconData icon;
  final Color color;
  const _CategoryItem(this.label, this.icon, this.color);
}

class _AttractionItem {
  final String title;
  final String subtitle;
  final String badge;
  final Color badgeColor;
  final double rating;
  final String distance;
  final List<Color> colors;
  final IconData icon;
  bool isFav;

  _AttractionItem({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.badgeColor,
    required this.rating,
    required this.distance,
    required this.colors,
    required this.icon,
    this.isFav = false,
  });
}

class _GetawayCityItem {
  final String name;
  final String duration;
  final IconData icon;
  final Color color;
  const _GetawayCityItem(this.name, this.duration, this.icon, this.color);
}

class _WeekendSpotItem {
  final String title;
  final String subtitle;
  final String badge;
  final double rating;
  final int reviews;
  final List<String> tags;
  final String driveTime;
  final List<Color> colors;
  bool isFav;

  _WeekendSpotItem({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.rating,
    required this.reviews,
    required this.tags,
    required this.driveTime,
    required this.colors,
    this.isFav = false,
  });
}

class _ExplorePlaceItem {
  final String title;
  final String meta;
  final double rating;
  final int reviews;
  final String distance;
  final double height;
  final List<Color> colors;
  bool isFav;

  _ExplorePlaceItem(
    this.title,
    this.meta,
    this.rating,
    this.reviews,
    this.distance,
    this.height,
    this.colors, {
    this.isFav = false,
  });
}
