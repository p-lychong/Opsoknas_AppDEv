import 'package:flutter/material.dart';
import 'main.dart';
import 'app_pictures.dart';
import 'widgets/category_icon.dart';
import 'klean_place_detail_screen.dart';

class KleanTabScreen extends StatefulWidget {
  const KleanTabScreen({super.key});

  @override
  State<KleanTabScreen> createState() => _KleanTabScreenState();
}

class _KleanTabScreenState extends State<KleanTabScreen> {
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

  final List<_CategoryItem> _khmerCategories = const [
    _CategoryItem(
      '\u1794\u1784\u17d2\u17a2\u17c2\u1798 \u1786\u17d2\u1784\u17b6\u1789\u17cb',
      Icons.set_meal_rounded,
      Color(0xFF8D6E63),
      'assets/picture_for_app/Icon/pancakes.png',
    ),
    _CategoryItem(
      '\u1795\u17b6\u1780\u17cb\u17a1\u17bc\u179c\u1786\u17d2\u1784\u17b6\u1789\u17cb',
      Icons.restaurant_rounded,
      Color(0xFFEF5350),
      'assets/picture_for_app/Icon/steak.png',
    ),
    _CategoryItem(
      '\u1796\u17c4\u17c7\u1782\u17c4 \u1786\u17d2\u1784\u17b6\u1789\u17cb',
      Icons.ramen_dining_rounded,
      Color(0xFF26A69A),
      'assets/picture_for_app/Icon/hotpot.png',
    ),
    _CategoryItem(
      '\u179b\u178f\u1786\u17b6\u1786\u17d2\u1784\u17b6\u1789\u17cb',
      Icons.storefront_rounded,
      Color(0xFFFFA726),
      'assets/picture_for_app/Icon/kiosk.png',
    ),
    _CategoryItem(
      '\u1794\u17b6\u1789\u17cb\u1786\u17c2\u179c\u1786\u17d2\u1784\u17b6\u1789\u17cb',
      Icons.bakery_dining_rounded,
      Color(0xFF7E57C2),
      'assets/picture_for_app/Icon/salad.png',
    ),
  ];

  final List<_PlaceCardData> _randomGoodFood = [
    _PlaceCardData(
      title: 'Noodle House 1989',
      subtitle: 'Khmer Food',
      badge: '📍 1.2 km',
      badgeColor: Colors.black54,
      rating: 4.7,
      reviews: 320,
      tags: ['Local', 'Noodles', 'Must Try'],
      colors: [Color(0xFFFFB74D), Color(0xFFF57C00)],
      icon: Icons.ramen_dining,
    ),
    _PlaceCardData(
      title: 'Makara Street BBQ',
      subtitle: 'Street Food',
      badge: '📍 2.5 km',
      badgeColor: Colors.black54,
      rating: 4.6,
      reviews: 214,
      tags: ['BBQ', 'Street Food', 'Night Spot'],
      colors: [Color(0xFFEF5350), Color(0xFFC62828)],
      icon: Icons.outdoor_grill,
    ),
    _PlaceCardData(
      title: 'Riverside Fish Soup',
      subtitle: 'Khmer Food',
      badge: '📍 3.4 km',
      badgeColor: Colors.black54,
      rating: 4.5,
      reviews: 278,
      tags: ['Soup', 'Seafood'],
      colors: [Color(0xFF26C6DA), Color(0xFF00838F)],
      icon: Icons.soup_kitchen,
    ),
  ];

  final List<_CafePickItem> _cafePicks = [
    _CafePickItem(
      'The Secret Garden',
      'Garden Cafe',
      'BEST OUTDOOR',
      Color(0xFF2E7D32),
      [Color(0xFF2E7D32), Color(0xFF1B5E20)],
    ),
    _CafePickItem(
      'Tonle View Café',
      'Riverfront Café',
      'BEST RIVERFRONT',
      Color(0xFF1E88E5),
      [Color(0xFF42A5F5), Color(0xFF0D47A1)],
    ),
    _CafePickItem(
      "Fisherman's Café",
      'Fishing • Pool • Coffee',
      'TRENDING CAFÉ',
      Color(0xFFEF6C00),
      [Color(0xFF26A69A), Color(0xFF004D40)],
    ),
  ];

  final List<_OutdoorEateryItem> _outdoorEateries = [
    _OutdoorEateryItem(
      'The Jungle Caf\u00e9',
      'Garden \u00b7 Khmer & Western',
      'GREEN SPACE',
      4.7,
      '2.3 km',
      'Nature Vibes',
      Color(0xFF2E7D32),
    ),
    _OutdoorEateryItem(
      'Yard 89',
      'Local Food \u00b7 BBQ',
      'STREET STYLE',
      4.5,
      '1.8 km',
      'Chill Spot',
      Color(0xFFEF6C00),
    ),
    _OutdoorEateryItem(
      'Tonle Terrace',
      'Riverside \u00b7 Khmer',
      'RIVER VIEW',
      4.6,
      '3.4 km',
      'Sunset Vibes',
      Color(0xFF0288D1),
    ),
  ];

  final List<_AreaItem> _popularAreas = const [
    _AreaItem('Near Me', '12+food near you', Icons.my_location),
    _AreaItem('BKK1', '150+places', Icons.location_city),
    _AreaItem('Tonle Bassac', '94+places', Icons.water),
    _AreaItem('Russian Market', '142+places', Icons.shopping_bag_outlined),
    _AreaItem('Aeon Mall Sen Sok', '85+places', Icons.local_mall_outlined),
    _AreaItem('Daun Penh', '172+places', Icons.account_balance_outlined),
    _AreaItem('Tuol Kork', '64+places', Icons.apartment_outlined),
    _AreaItem('Koh Pich', '52+places', Icons.villa_outlined),
  ];

  final List<String> _exploreFilters = [
    '\u1791\u17b6\u17c6\u1784\u17a2\u179f\u17cb',
    '\u1798\u17d2\u17a0\u17bc\u1794\u17a2\u17b6\u17a0\u17b6\u179a',
    '\u1780\u17b6\u179a\u17a0\u17bc\u1794\u1785\u17bb\u1780',
    '\u179f\u1798\u17d2\u179a\u1780\u1785\u17bb\u1784\u179f\u1794\u17d2\u178f\u17b6\u17a0\u17cd',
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
      'Khmer Food • Noodles',
      4.5,
      278,
      '3.6 km',
      205,
      [Color(0xFF689F38), Color(0xFF33691E)],
    ),
    _ExplorePlaceItem(
      'Crispy Pork Belly',
      'Khmer Food • Grilled',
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
      'Khmer Food • Signature',
      4.8,
      410,
      '3.9 km',
      185,
      [Color(0xFFF57C00), Color(0xFFE65100)],
    ),
    _ExplorePlaceItem(
      'Riverside Retreat',
      'Restaurant • River View',
      4.8,
      410,
      '5.6 km',
      165,
      [Color(0xFF0288D1), Color(0xFF01579B)],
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
                    children: _khmerCategories
                        .map((c) => Expanded(child: _categoryTile(c, size: 50)))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: _buildRandomGoodFood()),
          SliverToBoxAdapter(child: _buildCafePicks()),
          SliverToBoxAdapter(child: _buildPopularAround()),
          SliverToBoxAdapter(child: _buildOutdoorEatery()),
          SliverToBoxAdapter(child: _buildExploreSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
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

  Widget _buildRandomGoodFood() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFFE3F2FD),
                  child: Icon(
                    Icons.casino_rounded,
                    color: activeBlue,
                    size: 17,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Random Good Food',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        "Let's surprise you with something tasty around the city!",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 10.5, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFFFE082)),
                  ),
                  child: const Text(
                    'ឃ្លាន BY OPSOKNAS',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFE65100),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 200,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: _randomGoodFood.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final item = _randomGoodFood[index];
                return Container(
                  width: 172,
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
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(14),
                            ),
                            child: Image.asset(
                              AppPictures.kleanRandomFood[index],
                              height: 102,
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
                                color: item.badgeColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.badge,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8.5,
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
                                  setState(() => item.isFav = !item.isFav),
                              child: CircleAvatar(
                                radius: 13,
                                backgroundColor: Colors.black45,
                                child: Icon(
                                  item.isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 14,
                                  color: item.isFav
                                      ? Colors.redAccent
                                      : Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              item.subtitle,
                              style: TextStyle(
                                fontSize: 10.5,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                  size: 13,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  '${item.rating} (${item.reviews})',
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Wrap(
                              spacing: 4,
                              children: item.tags
                                  .map(
                                    (t) => Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE3F2FD),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        t,
                                        style: const TextStyle(
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.w600,
                                          color: activeBlue,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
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
      ),
    );
  }

  Widget _buildCafePicks() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFFFFF3E0),
                child: Icon(Icons.local_cafe, color: Colors.brown, size: 16),
              ),
              SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Café Picks for You ✨',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Outdoor · Riverfront · Pet-friendly & more',
                    style: TextStyle(fontSize: 10.5, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 165,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _cafePicks.length,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final cafe = _cafePicks[index];
                return SizedBox(
                  width: 145,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              AppPictures.kleanCafes[index],
                              height: 118,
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
                                color: cafe.badgeColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                cafe.badge,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cafe.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        cafe.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 10, color: Colors.grey[600]),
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

  Widget _buildPopularAround() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3FE),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFC0C6D6).withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFF005BAF),
                child: Icon(Icons.location_on, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Popular Around',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Pick an area. Find something good.',
                      style: TextStyle(fontSize: 11, color: Colors.blueGrey),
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
                  'See all',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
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
            itemCount: _popularAreas.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 3.1,
            ),
            itemBuilder: (context, index) {
              final area = _popularAreas[index];
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFC0C6D6).withValues(alpha: 0.55),
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 15,
                      backgroundColor: const Color(0xFFE0F2FE),
                      child: Icon(area.icon, size: 16, color: activeBlue),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            area.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            area.countText,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 9,
                              color: Colors.blueGrey,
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

  Widget _buildOutdoorEatery() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Color(0xFFDCFCE7),
                  child: Icon(
                    Icons.park_rounded,
                    color: Color(0xFF15803D),
                    size: 21,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Outdoor Eatery',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Great food, fresh air, around Phnom Penh.',
                        style: TextStyle(fontSize: 11, color: Colors.blueGrey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 232,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _outdoorEateries.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final place = _outdoorEateries[index];
                return Container(
                  width: 176,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFC0C6D6).withValues(alpha: 0.6),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 126,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              AppPictures.kleanOutdoor[index],
                              fit: BoxFit.cover,
                            ),
                            Positioned(
                              left: 8,
                              top: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: place.badgeColor.withValues(
                                    alpha: 0.92,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  place.badge,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 8,
                              top: 8,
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
                                    color: place.isFav
                                        ? Colors.redAccent
                                        : Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 7, 8, 6),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              place.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              place.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 9.5,
                                color: Colors.blueGrey,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 13,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  '${place.rating}  ${place.distance}',
                                  style: const TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: place.badgeColor.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                place.tag,
                                style: TextStyle(
                                  fontSize: 8.5,
                                  fontWeight: FontWeight.w600,
                                  color: place.badgeColor,
                                ),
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
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => KleanPlaceDetailScreen(
            name: item.title,
            category: item.meta,
            rating: item.rating,
            reviews: item.reviews,
            distance: item.distance,
            image: AppPictures
                .kleanExplore[imageIndex % AppPictures.kleanExplore.length],
          ),
        ),
      ),
      borderRadius: BorderRadius.circular(16),
      child: Container(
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
                  AppPictures.kleanExplore[imageIndex %
                      AppPictures.kleanExplore.length],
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

class _PlaceCardData {
  final String title;
  final String subtitle;
  final String badge;
  final Color badgeColor;
  final double rating;
  final int reviews;
  final List<String> tags;
  final List<Color> colors;
  final IconData icon;
  bool isFav = false;

  _PlaceCardData({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.badgeColor,
    required this.rating,
    required this.reviews,
    required this.tags,
    required this.colors,
    required this.icon,
  });
}

class _CafePickItem {
  final String title;
  final String subtitle;
  final String badge;
  final Color badgeColor;
  final List<Color> colors;
  const _CafePickItem(
    this.title,
    this.subtitle,
    this.badge,
    this.badgeColor,
    this.colors,
  );
}

class _OutdoorEateryItem {
  final String title;
  final String subtitle;
  final String badge;
  final double rating;
  final String distance;
  final String tag;
  final Color badgeColor;
  bool isFav = false;

  _OutdoorEateryItem(
    this.title,
    this.subtitle,
    this.badge,
    this.rating,
    this.distance,
    this.tag,
    this.badgeColor,
  );
}

class _AreaItem {
  final String name;
  final String countText;
  final IconData icon;
  const _AreaItem(this.name, this.countText, this.icon);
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
