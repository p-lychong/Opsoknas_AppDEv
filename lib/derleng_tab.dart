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
      tags: ['Nature', 'Open Air', 'Live Music'],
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

  final List<String> _exploreFilters = ['All', 'Food', 'Café', 'Getaways'];

  final List<_ExplorePlaceItem> _explorePlaces = [
    _ExplorePlaceItem(
      'Grilled River Fish',
      'Khmer Food • Grilled • Local',
      4.7,
      320,
      '2.8 km',
      175,
      [Color(0xFF5D4037), Color(0xFF212121)],
      'food',
    ),
    _ExplorePlaceItem(
      'Khmer Noodle Set',
      'Khmer Food • Noodles • Traditional',
      4.5,
      278,
      '3.6 km',
      205,
      [Color(0xFF689F38), Color(0xFF33691E)],
      'food',
    ),
    _ExplorePlaceItem(
      'Crispy Pork Belly',
      'Khmer Food • Grilled • Savory',
      4.6,
      514,
      '3.1 km',
      195,
      [Color(0xFFD84315), Color(0xFF4E342E)],
      'food',
    ),
    _ExplorePlaceItem(
      'Woodland Garden',
      'Café • Restaurant • Garden',
      4.6,
      514,
      '4.2 km',
      175,
      [Color(0xFF00796B), Color(0xFF004D40)],
      'cafe',
    ),
    _ExplorePlaceItem(
      'Fish Amok with Rice',
      'Khmer Food • Curry • Signature',
      4.8,
      410,
      '3.9 km',
      185,
      [Color(0xFFF57C00), Color(0xFFE65100)],
      'food',
    ),
    _ExplorePlaceItem(
      'Riverside Retreat',
      'Restaurant • River View • Open Air',
      4.8,
      410,
      '5.6 km',
      165,
      [Color(0xFF0288D1), Color(0xFF01579B)],
      'getaway',
    ),
    _ExplorePlaceItem(
      'Grilled River Fish',
      'Khmer Food • Grilled • Local',
      4.7,
      320,
      '2.8 km',
      175,
      [Color(0xFF5D4037), Color(0xFF212121)],
      'food',
    ),
    _ExplorePlaceItem(
      'Khmer Noodle Set',
      'Khmer Food • Noodles • Traditional',
      4.5,
      278,
      '3.6 km',
      205,
      [Color(0xFF689F38), Color(0xFF33691E)],
      'food',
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
                        .map((c) => Expanded(child: _categoryTile(c, size: 56)))
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _subCategories
                        .map((c) => Expanded(child: _categoryTile(c, size: 44)))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 6)),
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
            cornerRadius: size / 2,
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
    const badgeBackgrounds = [
      Color(0xFFE0F2FE),
      Color(0xFFDCFCE7),
      Color(0xFFFEF3C7),
      Color(0xFFEDE9FE),
    ];
    const badgeForegrounds = [
      Color(0xFF0369A1),
      Color(0xFF15803D),
      Color(0xFFB45309),
      Color(0xFF6D28D9),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFFDCFCE7),
                child: Icon(Icons.explore, color: Color(0xFF15803D), size: 23),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Travel Attractions in Cambodia',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Must-visit places, nature, culture & hidden gems.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF596579)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 292,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: _topAttractions.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final place = _topAttractions[index];
              return Container(
                width: 160,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFC0C6D6).withValues(alpha: .65),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x10000000),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: 3 / 4,
                          child: Image.asset(
                            AppPictures.travelAttractions[index %
                                AppPictures.travelAttractions.length],
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: 9,
                          left: 9,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  badgeBackgrounds[index %
                                      badgeBackgrounds.length],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              place.badge,
                              style: TextStyle(
                                color:
                                    badgeForegrounds[index %
                                        badgeForegrounds.length],
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Semantics(
                            button: true,
                            label: place.isFav
                                ? 'Remove favourite'
                                : 'Add favourite',
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => place.isFav = !place.isFav),
                              child: CircleAvatar(
                                radius: 16,
                                backgroundColor: Colors.white.withValues(
                                  alpha: .92,
                                ),
                                child: Icon(
                                  place.isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 18,
                                  color: place.isFav
                                      ? Colors.redAccent
                                      : const Color(0xFF596579),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 9, 10, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            place.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            place.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF596579),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFF59E0B),
                                size: 19,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${place.rating}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                place.distance,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF404754),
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
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTravelGetawaysSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final scale = (constraints.maxWidth / 780).clamp(0.65, 1.0);
          final hero = _travelGetaways[4];
          final left = _travelGetaways[1];
          final upperRight = _travelGetaways[0];
          final lowerRight = _travelGetaways[2];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 54 * scale,
                    height: 54 * scale,
                    margin: EdgeInsets.only(right: 14 * scale),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0068C9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.luggage_rounded,
                      color: Colors.white,
                      size: 28 * scale,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Travel Getaways',
                          style: TextStyle(
                            fontSize: 28 * scale,
                            height: 1.15,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF181C23),
                          ),
                        ),
                        Text(
                          'Quick escapes · ដំណើរកម្សាន្តចុងសប្តាហ៍',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17 * scale,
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
                        fontSize: 17 * scale,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF005BAF),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16 * scale),
              _destinationPhotoCard(
                hero,
                height: 230 * scale,
                badge: 'Island Escape · ${hero.duration}',
                headline: hero.name,
                subtitle: 'Turquoise beaches & island resorts',
                buttonLabel: 'Plan Trip',
              ),
              SizedBox(height: 14 * scale),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _destinationPhotoCard(
                      left,
                      height: 340 * scale,
                      badge: 'Popular · ${left.duration}',
                      headline: left.name,
                      subtitle: 'Riverfront & Sunset',
                    ),
                  ),
                  SizedBox(width: 14 * scale),
                  Expanded(
                    child: Column(
                      children: [
                        _destinationPhotoCard(
                          upperRight,
                          height: 165 * scale,
                          headline: upperRight.name,
                          subtitle: 'Coast · ${upperRight.duration}',
                        ),
                        SizedBox(height: 10 * scale),
                        _destinationPhotoCard(
                          lowerRight,
                          height: 165 * scale,
                          headline: lowerRight.name,
                          subtitle: 'Pine Forest · ${lowerRight.duration}',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14 * scale),
              SizedBox(
                height: 54 * scale,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 2,
                  separatorBuilder: (_, _) => SizedBox(width: 12 * scale),
                  itemBuilder: (context, index) {
                    final city = _travelGetaways[index == 0 ? 3 : 5];
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 16 * scale),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(36),
                        border: Border.all(color: const Color(0xFFD9E7F5)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: .06),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 21 * scale,
                            backgroundColor: city.color.withValues(alpha: .14),
                            child: Icon(
                              city.icon,
                              color: city.color,
                              size: 23 * scale,
                            ),
                          ),
                          SizedBox(width: 10 * scale),
                          Text(
                            city.name,
                            style: TextStyle(
                              fontSize: 17 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 10 * scale),
                          Text(
                            city.duration,
                            style: TextStyle(
                              fontSize: 15 * scale,
                              color: const Color(0xFF404754),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _destinationPhotoCard(
    _GetawayCityItem city, {
    required double height,
    String? badge,
    String? headline,
    String? subtitle,
    String? buttonLabel,
  }) => Container(
    height: height,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      color: city.color,
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: .10),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(city.image, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.bottomRight,
              colors: [Colors.black87, Colors.black26, Colors.transparent],
              stops: [0, .48, 1],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE1F5FE),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      color: Color(0xFF006A9C),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              const Spacer(),
              Text(
                headline ?? city.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
            ],
          ),
        ),
        if (buttonLabel != null)
          Positioned(
            right: 15,
            bottom: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Text(
                buttonLabel,
                style: const TextStyle(
                  color: Color(0xFF005BAF),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    ),
  );

  Widget _buildWeekendGetawaySection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = (constraints.maxWidth / 535).clamp(0.68, 1.3);
        final cardWidth = constraints.maxWidth * 0.61;
        final cardHeight = cardWidth * 1.34;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 0,
                    bottom: 0,
                    right: -16,
                    width: constraints.maxWidth * 0.78,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Opacity(
                          opacity: 0.24,
                          child: Image.asset(
                            AppPictures.weekendSpots[1],
                            fit: BoxFit.cover,
                          ),
                        ),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                              colors: [
                                Color(0xFFF4F8FC),
                                Color(0xDDF4F8FC),
                                Color(0x66F4F8FC),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 54 * scale,
                        height: 54 * scale,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0F2FE),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: const Color(0xFFB9E0F8)),
                        ),
                        child: Icon(
                          Icons.beach_access_rounded,
                          color: const Color(0xFF0875B5),
                          size: 28 * scale,
                        ),
                      ),
                      SizedBox(width: 12 * scale),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    'Weekend Getaway',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 29 * scale,
                                      height: 1.1,
                                      fontWeight: FontWeight.w800,
                                      color: const Color(0xFF063B70),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 7 * scale),
                                Icon(
                                  Icons.wb_sunny_rounded,
                                  color: const Color(0xFFFFA000),
                                  size: 24 * scale,
                                ),
                              ],
                            ),
                            Text(
                              'Resorts & restaurants with big space, just outside the city.',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16 * scale,
                                height: 1.3,
                                color: const Color(0xFF536174),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 14 * scale),
              SizedBox(
                height: cardHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _weekendSpots.length,
                  separatorBuilder: (_, _) => SizedBox(width: 14 * scale),
                  itemBuilder: (context, index) {
                    final spot = _weekendSpots[index];
                    final photoHeight = cardWidth * 0.60;
                    return Container(
                      width: cardWidth,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20 * scale),
                        border: Border.all(color: const Color(0xFFD5DCE8)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: photoHeight,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  AppPictures.weekendSpots[index %
                                      AppPictures.weekendSpots.length],
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 10 * scale,
                                  left: 10 * scale,
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10 * scale,
                                      vertical: 5 * scale,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xD92C3441),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.directions_car_rounded,
                                          size: 12 * scale,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 4 * scale),
                                        Text(
                                          spot.badge,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11 * scale,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 8 * scale,
                                  right: 8 * scale,
                                  child: GestureDetector(
                                    onTap: () => setState(
                                      () => spot.isFav = !spot.isFav,
                                    ),
                                    child: CircleAvatar(
                                      radius: 17 * scale,
                                      backgroundColor: Colors.black45,
                                      child: Icon(
                                        spot.isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        size: 18 * scale,
                                        color: spot.isFav
                                            ? Colors.redAccent
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.all(12 * scale),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    spot.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 20 * scale,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  SizedBox(height: 4 * scale),
                                  Text(
                                    spot.subtitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15 * scale,
                                      color: const Color(0xFF536174),
                                    ),
                                  ),
                                  SizedBox(height: 5 * scale),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star_rounded,
                                        color: Colors.orange,
                                        size: 19 * scale,
                                      ),
                                      SizedBox(width: 3 * scale),
                                      Text(
                                        '${spot.rating}',
                                        style: TextStyle(
                                          fontSize: 14 * scale,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      SizedBox(width: 5 * scale),
                                      Text(
                                        '(${spot.reviews})',
                                        style: TextStyle(
                                          fontSize: 14 * scale,
                                          color: const Color(0xFF536174),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 7 * scale),
                                  Wrap(
                                    spacing: 5 * scale,
                                    runSpacing: 4 * scale,
                                    children: spot.tags.map((tag) {
                                      final isGreen = tag == 'Nature';
                                      return Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 9 * scale,
                                          vertical: 4 * scale,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isGreen
                                              ? const Color(0xFFD9FBE8)
                                              : const Color(0xFFE0F2FE),
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                        child: Text(
                                          tag,
                                          style: TextStyle(
                                            color: isGreen
                                                ? const Color(0xFF16804A)
                                                : const Color(0xFF0875B5),
                                            fontSize: 12 * scale,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  const Spacer(),
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10 * scale,
                                      vertical: 7 * scale,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF0F2FF),
                                      borderRadius: BorderRadius.circular(24),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.schedule_rounded,
                                          size: 14 * scale,
                                          color: const Color(0xFF536174),
                                        ),
                                        SizedBox(width: 5 * scale),
                                        Expanded(
                                          child: Text(
                                            spot.driveTime,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 12 * scale,
                                              color: const Color(0xFF404754),
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          Icons.chevron_right_rounded,
                                          size: 17 * scale,
                                          color: const Color(0xFF536174),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 10 * scale),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (i) => Container(
                    width: i == 0 ? 18 : 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: i == 0 ? activeBlue : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildExploreSection() {
    final filteredItems = _selectedExploreFilter == 0
        ? [..._explorePlaces]
        : _explorePlaces
              .where(
                (item) =>
                    item.category ==
                    ['', 'food', 'cafe', 'getaway'][_selectedExploreFilter],
              )
              .toList();
    if (_selectedExploreFilter == 0) {
      const order = [
        'Grilled River Fish',
        'Crispy Pork Belly',
        'Woodland Garden',
        'Riverside Retreat',
        'Khmer Noodle Set',
      ];
      filteredItems.sort((a, b) {
        final aIndex = order.indexOf(a.title);
        final bIndex = order.indexOf(b.title);
        return (aIndex < 0 ? order.length : aIndex).compareTo(
          bIndex < 0 ? order.length : bIndex,
        );
      });
    }
    final leftItems = <_ExplorePlaceItem>[];
    final rightItems = <_ExplorePlaceItem>[];
    for (int i = 0; i < filteredItems.length; i++) {
      (i.isEven ? leftItems : rightItems).add(filteredItems[i]);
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
                  'Explore',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF005BAF),
                  ),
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
                  children: [
                    _buildTravelExploreBanner(),
                    const SizedBox(height: 10),
                    ...leftItems.map(_buildExplorePhotoCard),
                  ],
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

  Widget _buildTravelExploreBanner() => AspectRatio(
    aspectRatio: 4 / 3,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppPictures.travelAttractions[0], fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black54],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _buildExplorePhotoCard(_ExplorePlaceItem item) {
    final imageIndex = _explorePlaces.indexOf(item);
    return Container(
      height: item.height * 1.4,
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
  final String category;
  bool isFav = false;

  _ExplorePlaceItem(
    this.title,
    this.meta,
    this.rating,
    this.reviews,
    this.distance,
    this.height,
    this.colors,
    this.category,
  );
}
