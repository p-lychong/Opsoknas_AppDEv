import 'package:flutter/material.dart';
import 'main.dart';
import 'app_pictures.dart';
import 'widgets/category_icon.dart';

class DerLengTabScreen extends StatefulWidget {
  const DerLengTabScreen({super.key});

  @override
  State<DerLengTabScreen> createState() => _DerLengTabScreenState();
}

class _DerLengTabScreenState extends State<DerLengTabScreen> {
  static const Color activeBlue = Color(0xFF1E88E5);
  int _selectedExploreFilter = 0;

  final List<_CategoryItem> _topCategories = const [
    _CategoryItem(
      'Outdoor Pub',
      Icons.local_bar_rounded,
      Color(0xFFEC407A),
      'assets/picture_for_app/Icon/cocktail.png',
    ),
    _CategoryItem(
      'Cafe Hopping',
      Icons.local_cafe_rounded,
      Color(0xFF29B6F6),
      'assets/picture_for_app/Icon/expresso.png',
    ),
    _CategoryItem(
      'Skybar',
      Icons.apartment_rounded,
      Color(0xFFFF7043),
      'assets/picture_for_app/Icon/party.png',
    ),
    _CategoryItem(
      'Weekends',
      Icons.beach_access_rounded,
      Color(0xFF66BB6A),
      'assets/picture_for_app/Icon/weekend-trip.png',
    ),
  ];

  final List<_CategoryItem> _subCategories = const [
    _CategoryItem(
      'Private Villa',
      Icons.villa_rounded,
      Color(0xFF26A69A),
      'assets/picture_for_app/Icon/cafe.png',
    ),
    _CategoryItem(
      '\u1794\u17c4\u17c7\u178f\u1784\u17cb',
      Icons.nature_people_rounded,
      Color(0xFF2E7D32),
      'assets/picture_for_app/Icon/steak.png',
    ),
    _CategoryItem(
      '\u1787\u17b7\u17c7\u1791\u17bc\u1780',
      Icons.directions_boat_rounded,
      Color(0xFF0288D1),
      'assets/picture_for_app/Icon/salmon.png',
    ),
    _CategoryItem(
      '\u1797\u17d2\u1793\u17c6 \u1793\u17b7\u1784\u1796\u17d2\u179a\u17c3',
      Icons.terrain_rounded,
      Color(0xFF5D4037),
      'assets/picture_for_app/Icon/salad.png',
    ),
    _CategoryItem(
      '\u1780\u17c4\u17c7 \u1793\u17b7\u1784\u1786\u17d2\u1793\u17c1\u179a',
      Icons.beach_access_rounded,
      Color(0xFF7E57C2),
      'assets/picture_for_app/Icon/airplane.png',
    ),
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
    _GetawayCityItem(
      'Kep',
      '2h 30m',
      Icons.water,
      Color(0xFF0288D1),
      'assets/picture_for_app/Derleng/Kep-Cambodia.jpg',
    ),
    _GetawayCityItem(
      'Kampot',
      '2h 15m',
      Icons.kayaking,
      Color(0xFF00897B),
      'assets/picture_for_app/Derleng/caption.jpg',
    ),
    _GetawayCityItem(
      'Kirirom',
      '2h 00m',
      Icons.forest,
      Color(0xFF43A047),
      'assets/picture_for_app/Derleng/01c428186c602372b4b9650b1167f84e.jpg',
    ),
    _GetawayCityItem(
      'Bokor',
      '2h 45m',
      Icons.cloud,
      Color(0xFFFB8C00),
      'assets/picture_for_app/Derleng/f92e05a3b0dea8faa610487f265bd6e9.jpg',
    ),
    _GetawayCityItem(
      'Koh Rong',
      '3h 30m',
      Icons.beach_access,
      Color(0xFF1E88E5),
      'assets/picture_for_app/Derleng/88f12eeab393a5917252f76c00a1a78e.jpg',
    ),
    _GetawayCityItem(
      'Mondulkiri',
      '5h 30m',
      Icons.pets,
      Color(0xFFFDD835),
      'assets/picture_for_app/Derleng/images (5).jpg',
    ),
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
    'All',
    'Attractions',
    'Getaways',
    'Nearby',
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
    final baseTheme = Theme.of(context);
    return Theme(
      data: baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(fontFamily: 'KhmerOSBattambang'),
      ),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: OpsoknasHeader(
              overlappingCard: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _topCategories
                        .map((c) => Expanded(child: _categoryTile(c, size: 50)))
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _subCategories
                        .map((c) => Expanded(child: _categoryTile(c, size: 50)))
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
      ),
    );
  }

  Widget _categoryTile(_CategoryItem item, {required double size}) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          CategoryIcon(
            icon: item.icon,
            color: item.color,
            imageAsset: item.imageAsset,
            size: size,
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
            color: Colors.black.withValues(alpha: 0.04),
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
            height: 300,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _topAttractions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final place = _topAttractions[index];
                return SizedBox(
                  width: 172,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              AppPictures.travelAttractions[index %
                                  AppPictures.travelAttractions.length],
                              height: 222,
                              width: double.infinity,
                              fit: BoxFit.cover,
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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3FE),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFC0C6D6).withValues(alpha: 0.6),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = (constraints.maxWidth / 360)
              .clamp(0.85, 1.15)
              .toDouble();
          final imageWidth = 48 * scale;
          final imageHeight = 40 * scale;
          final cardWidth = (constraints.maxWidth - 8) / 2;
          final cardHeight = imageHeight + 8 * scale;
          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 32 * scale,
                    height: 32 * scale,
                    margin: EdgeInsets.only(right: 8 * scale),
                    decoration: const BoxDecoration(
                      color: Color(0xFF005BAF),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.luggage_rounded,
                      color: Colors.white,
                      size: 18 * scale,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Travel Getaways',
                          style: TextStyle(
                            fontSize: 20 * scale,
                            height: 1.25,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF181C23),
                          ),
                        ),
                        Text(
                          'Holidays, weekends & quick trips from the city',
                          style: TextStyle(
                            fontSize: 12 * scale,
                            height: 1.35,
                            color: const Color(0xFF404754),
                          ),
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
                    child: Text(
                      'See all',
                      style: TextStyle(
                        fontSize: 13 * scale,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF005BAF),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12 * scale),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _travelGetaways.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: cardWidth / cardHeight,
                ),
                itemBuilder: (context, index) {
                  final city = _travelGetaways[index];
                  return Container(
                    padding: EdgeInsets.all(4 * scale),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFC0C6D6).withValues(alpha: 0.6),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.06),
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(
                            city.image,
                            width: imageWidth,
                            height: imageHeight,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  width: imageWidth,
                                  height: imageHeight,
                                  color: city.color.withValues(alpha: 0.12),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    city.icon,
                                    color: city.color,
                                    size: 20 * scale,
                                  ),
                                ),
                          ),
                        ),
                        SizedBox(width: 8 * scale),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                city.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14 * scale,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF181C23),
                                ),
                              ),
                              Text(
                                city.duration,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12 * scale,
                                  color: const Color(0xFF404754),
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
          );
        },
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
            height: 280,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _weekendSpots.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final spot = _weekendSpots[index];
                return Container(
                  width: 176,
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              AppPictures.weekendSpots[index %
                                  AppPictures.weekendSpots.length],
                              height: 142,
                              width: double.infinity,
                              fit: BoxFit.cover,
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
    final imageIndex = _explorePlaces.indexOf(item);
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
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                AppPictures.travelAttractions[imageIndex %
                    AppPictures.travelAttractions.length],
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),
          ),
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
  final String? imageAsset;
  const _CategoryItem(this.label, this.icon, this.color, [this.imageAsset]);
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
  bool isFav = false;

  _AttractionItem({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.badgeColor,
    required this.rating,
    required this.distance,
    required this.colors,
    required this.icon,
  });
}

class _GetawayCityItem {
  final String name;
  final String duration;
  final IconData icon;
  final Color color;
  final String image;
  const _GetawayCityItem(
    this.name,
    this.duration,
    this.icon,
    this.color,
    this.image,
  );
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
  bool isFav = false;

  _WeekendSpotItem({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.rating,
    required this.reviews,
    required this.tags,
    required this.driveTime,
    required this.colors,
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
  bool isFav = false;

  _ExplorePlaceItem(
    this.title,
    this.meta,
    this.rating,
    this.reviews,
    this.distance,
    this.height,
    this.colors,
  );
}
