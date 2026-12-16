import 'package:flutter/material.dart';
import 'main.dart';
import 'app_pictures.dart';
import 'widgets/category_icon.dart';

class TinhTabScreen extends StatefulWidget {
  const TinhTabScreen({super.key});

  @override
  State<TinhTabScreen> createState() => _TinhTabScreenState();
}

class _TinhTabScreenState extends State<TinhTabScreen> {
  static const Color activeBlue = Color(0xFF1E88E5);
  int _selectedExploreFilter = 0;

  final List<_BrandCircleItem> _topBrands = const [
    _BrandCircleItem(
      'Kpik Kpok',
      Icons.toys_rounded,
      Color(0xFF0288D1),
      'assets/picture_for_app/Icon/shopping-basket.png',
    ),
    _BrandCircleItem(
      'Brightsun Solar',
      Icons.wb_sunny_rounded,
      Color(0xFFF9A825),
      'assets/picture_for_app/Icon/willpower.png',
    ),
    _BrandCircleItem(
      'ReaderBloc',
      Icons.menu_book_rounded,
      Color(0xFF5E35B1),
      'assets/picture_for_app/Icon/tea.png',
    ),
    _BrandCircleItem(
      'Store Z',
      Icons.checkroom_rounded,
      Color(0xFF263238),
      'assets/picture_for_app/Icon/shopping-bag.png',
    ),
  ];

  final List<_DealProductItem> _tenhDeals = const [
    _DealProductItem(
      'Kiwi Hair Dryer',
      '\$18.50',
      Icons.air,
      Color(0xFFF48FB1),
    ),
    _DealProductItem(
      'Fruit Mixer',
      '\$24.50',
      Icons.blender,
      Color(0xFF66BB6A),
    ),
    _DealProductItem(
      'Jiya Cooker',
      '\$68.50',
      Icons.rice_bowl,
      Color(0xFFFF7043),
    ),
    _DealProductItem(
      'Smart Washer',
      '\$218.50',
      Icons.local_laundry_service,
      Color(0xFF90A4AE),
    ),
    _DealProductItem(
      'Fruit Mixer',
      '\$ 24.5',
      Icons.blender,
      Color(0xFF66BB6A),
    ),
    _DealProductItem(
      'Kiwi Hair Dryer',
      '\$ 18.5',
      Icons.air,
      Color(0xFFF48FB1),
    ),
    _DealProductItem(
      'Washing Machine',
      '\$ 218.5',
      Icons.local_laundry_service,
      Color(0xFF90A4AE),
    ),
    _DealProductItem(
      'Jiya Rice Cooker',
      '\$ 68.5',
      Icons.rice_bowl,
      Color(0xFFFF7043),
    ),
  ];

  final List<_AccessoryCategoryItem> _amayaCategories = const [
    _AccessoryCategoryItem(
      'Phone Cases',
      'Protection & Style',
      Icons.phone_iphone_rounded,
      Color(0xFF039BE5),
      'assets/picture_for_app/Icon/online-shopping.png',
    ),
    _AccessoryCategoryItem(
      'Chargers & Cables',
      'Fast charging \u00b7 GaN \u00b7 Durable',
      Icons.bolt_rounded,
      Color(0xFFFFA000),
      'assets/picture_for_app/Icon/food-container.png',
    ),
    _AccessoryCategoryItem(
      'Audio',
      'Headphones \u00b7 Earbuds',
      Icons.headphones_rounded,
      Color(0xFFE84393),
      'assets/picture_for_app/Icon/tv.png',
    ),
    _AccessoryCategoryItem(
      'Other Accessories',
      'Stand \u00b7 Mount \u00b7 Hub',
      Icons.devices_other_rounded,
      Color(0xFF43A047),
      'assets/picture_for_app/Icon/shopping-basket.png',
    ),
  ];

  final List<_BookItem> _books = [
    _BookItem(
      title: 'The 7 Habits',
      category: 'Self-Development',
      price: '\$14.99',
      colors: [Color(0xFFD32F2F), Color(0xFF7F0000)],
    ),
    _BookItem(
      title: 'High Road Leadership',
      category: 'Leadership',
      price: '\$16.99',
      colors: [Color(0xFF1565C0), Color(0xFF0D47A1)],
    ),
    _BookItem(
      title: 'Mindset & Focus',
      category: 'Psychology',
      price: '\$15.99',
      colors: [Color(0xFF263238), Color(0xFF000000)],
    ),
    _BookItem(
      title: '5 Levels of Leadership',
      category: 'Leadership',
      price: '\$15.99',
      colors: [Color(0xFF283593), Color(0xFF1A237E)],
    ),
  ];

  final List<_StoreZDropItem> _storeZDrops = const [
    _StoreZDropItem(
      title: 'Khmer Kingdom',
      subtitle: 'Cambodian Heritage Tee',
      colors: [Color(0xFF263238), Color(0xFF006064)],
    ),
    _StoreZDropItem(
      title: 'fun2wear',
      subtitle: 'Everyday Tee with a Fun Twist',
      colors: [Color(0xFF455A64), Color(0xFF263238)],
    ),
    _StoreZDropItem(
      title: 'Who am I',
      subtitle: 'Self-Discovery Streetwear',
      colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
    ),
  ];

  final List<String> _exploreFilters = ['All', 'Lifestyle', 'Tech', 'Fashion'];

  final List<_ExploreProductItem> _exploreProducts = [
    _ExploreProductItem(
      title: 'Store Z Oversized Tee',
      meta: 'Streetwear · Local Brand · Unisex',
      rating: 4.8,
      reviews: 520,
      sold: '1.2K sold',
      height: 230,
      colors: [Color(0xFF37474F), Color(0xFF1C252A)],
      icon: Icons.checkroom,
      category: 'fashion',
    ),
    _ExploreProductItem(
      title: 'Amaya Wireless Headphone',
      meta: 'Hi-Fi Sound · Noise Canceling',
      rating: 4.7,
      reviews: 386,
      sold: '980 sold',
      height: 230,
      colors: [Color(0xFF263238), Color(0xFF111827)],
      icon: Icons.headphones,
      category: 'tech',
    ),
    _ExploreProductItem(
      title: 'Travel Backpack 30L',
      meta: 'Water Resistant · Lightweight',
      rating: 4.6,
      reviews: 410,
      sold: '1.6K sold',
      height: 240,
      colors: [Color(0xFF455A64), Color(0xFF212121)],
      icon: Icons.backpack,
      category: 'lifestyle',
    ),
    _ExploreProductItem(
      title: 'Z Thermal Bottle 750ml',
      meta: 'Keep Cold & Hot · BPA Free',
      rating: 4.8,
      reviews: 340,
      sold: '2.1K sold',
      height: 240,
      colors: [Color(0xFF546E7A), Color(0xFF263238)],
      icon: Icons.local_drink,
      category: 'lifestyle',
    ),
    _ExploreProductItem(
      title: 'Smart Watch Pro',
      meta: 'Health Tracking · Fitness · Daily',
      rating: 4.7,
      reviews: 298,
      sold: '860 sold',
      height: 230,
      colors: [Color(0xFF37474F), Color(0xFF111827)],
      icon: Icons.watch,
      category: 'tech',
    ),
    _ExploreProductItem(
      title: 'Z Classic Sneakers',
      meta: 'Casual · Everyday Wear · Unisex',
      rating: 4.8,
      reviews: 452,
      sold: '1.4K sold',
      height: 230,
      colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
      icon: Icons.directions_walk,
      category: 'fashion',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFF3F7FC),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: OpsoknasHeader(
              bottomPadding: 72,
              overlappingCard: Row(
                children: _topBrands
                    .map((brand) => Expanded(child: _buildBrandCircle(brand)))
                    .toList(),
              ),
            ),
          ),
          SliverToBoxAdapter(child: _buildTenhOnlineDealsSection()),
          SliverToBoxAdapter(child: _buildAmayaSection()),
          SliverToBoxAdapter(child: _buildBookShopSection()),
          SliverToBoxAdapter(child: _buildStoreZSection()),
          SliverToBoxAdapter(child: _buildExploreSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _buildBrandCircle(_BrandCircleItem item) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          CategoryIcon(
            icon: item.icon,
            color: item.iconColor,
            imageAsset: item.imageAsset,
            size: 56,
            cornerRadius: 28,
          ),
          const SizedBox(height: 6),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF263238),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTenhOnlineDealsSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = (constraints.maxWidth / 390).clamp(0.9, 1.2);
        return Padding(
          padding: EdgeInsets.fromLTRB(16 * scale, 14 * scale, 16 * scale, 8),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 38 * scale,
                    height: 38 * scale,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE1F3FF),
                      borderRadius: BorderRadius.circular(12 * scale),
                    ),
                    child: Icon(
                      Icons.shopping_cart,
                      color: const Color(0xFF087F8C),
                      size: 22 * scale,
                    ),
                  ),
                  SizedBox(width: 12 * scale),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: 24 * scale,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF182230),
                              height: 1.05,
                            ),
                            children: const [
                              TextSpan(text: 'Tenh '),
                              TextSpan(
                                text: 'Online',
                                style: TextStyle(color: Color(0xFF087F8C)),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 3 * scale),
                        Text(
                          'EASY BUY, EASY SELL',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11 * scale,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF536174),
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10 * scale),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14 * scale,
                      vertical: 8 * scale,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFC8171D),
                      borderRadius: BorderRadius.circular(24 * scale),
                    ),
                    child: Text(
                      "Today's Best Deals",
                      maxLines: 1,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12 * scale,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12 * scale),
              Container(
                padding: EdgeInsets.all(8 * scale),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFE1F5FE),
                      Colors.white,
                      Color(0xFFFCE4EC),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20 * scale),
                  border: Border.all(color: const Color(0xFFD8DEE8)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF14213D).withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(_tenhDeals.take(4).length, (index) {
                    final deal = _tenhDeals[index];
                    return Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 3 * scale),
                        padding: EdgeInsets.all(4 * scale),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(12 * scale),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF14213D,
                              ).withValues(alpha: 0.04),
                              blurRadius: 4,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AspectRatio(
                              aspectRatio: 1,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Positioned.fill(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        12 * scale,
                                      ),
                                      child: Image.asset(
                                        AppPictures.shoppingDeals[index],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    right: 0,
                                    bottom: -2 * scale,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8 * scale,
                                        vertical: 2 * scale,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFC8171D),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(14 * scale),
                                          bottomRight: Radius.circular(
                                            18 * scale,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        'Deal',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10 * scale,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 8 * scale),
                            Text(
                              deal.price,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13 * scale,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFFC8171D),
                              ),
                            ),
                            SizedBox(height: 3 * scale),
                            Text(
                              deal.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12 * scale,
                                height: 1.15,
                                color: const Color(0xFF182230),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAmayaSection() {
    const productPhotos = [
      'assets/picture_for_app/Tenh_Online/3a54a2b1af30299ed19c3752620e4e1d.jpg',
      'assets/picture_for_app/Tenh_Online/79bbd0a03cdb014bfb51138965facbf2.jpg',
      'assets/picture_for_app/Tenh_Online/891eed2226770ba794aa35cfb1bb73ab.jpg',
      'assets/picture_for_app/Tenh_Online/6804f450f240a47d5ba39806081faa25.jpg',
    ];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0F8FF), Colors.white, Color(0xFFECFBF5)],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFBBDEFB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF0871C9),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: activeBlue.withValues(alpha: .16),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.change_history_rounded,
                  size: 30,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amaya',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      'Premium Accessories',
                      style: TextStyle(fontSize: 14, color: Color(0xFF536174)),
                    ),
                  ],
                ),
              ),
              const Text(
                'See all',
                style: TextStyle(
                  color: Color(0xFF005BAF),
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _amayaQualityPill(
                  Icons.verified,
                  'High Quality',
                  const Color(0xFF0566B1),
                ),
                const SizedBox(width: 10),
                _amayaQualityPill(
                  Icons.shield_outlined,
                  'Genuine',
                  const Color(0xFF16804A),
                ),
                const SizedBox(width: 10),
                _amayaQualityPill(
                  Icons.local_shipping_outlined,
                  'Fast Delivery',
                  const Color(0xFFC66B17),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: List.generate(_amayaCategories.length, (index) {
              final category = _amayaCategories[index];
              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(
                    right: index == _amayaCategories.length - 1 ? 0 : 7,
                  ),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFDDEAF5)),
                    boxShadow: [
                      BoxShadow(
                        color: activeBlue.withValues(alpha: .06),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Image.asset(
                            productPhotos[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        category.title == 'Chargers & Cables'
                            ? 'Chargers'
                            : category.title == 'Other Accessories'
                            ? 'Stands'
                            : category.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _amayaQualityPill(IconData icon, String label, Color color) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .8),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFDDEAF5)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      );

  Widget _buildBookShopSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = (constraints.maxWidth / 576).clamp(0.65, 1.0);
        final cardWidth = constraints.maxWidth * 0.38;
        final cardHeight = cardWidth * 2.1;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          padding: EdgeInsets.fromLTRB(16 * scale, 14 * scale, 0, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(right: 16 * scale),
                child: Row(
                  children: [
                    Container(
                      width: 54 * scale,
                      height: 54 * scale,
                      decoration: const BoxDecoration(
                        color: Color(0xFFDDF8E8),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.menu_book_rounded,
                        color: const Color(0xFF11804A),
                        size: 29 * scale,
                      ),
                    ),
                    SizedBox(width: 12 * scale),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Book Shop',
                            style: TextStyle(
                              fontSize: 27 * scale,
                              height: 1.1,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Leadership, mindset & personal growth',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16 * scale,
                              color: const Color(0xFF536174),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10 * scale),
                    Text(
                      'See all',
                      style: TextStyle(
                        fontSize: 16 * scale,
                        fontWeight: FontWeight.w700,
                        color: activeBlue,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18 * scale),
              SizedBox(
                height: cardHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _books.length,
                  separatorBuilder: (_, _) => SizedBox(width: 18 * scale),
                  itemBuilder: (context, index) {
                    final book = _books[index];
                    final photoHeight = cardWidth * 1.33;
                    return Container(
                      width: cardWidth,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22 * scale),
                        border: Border.all(color: const Color(0xFFD9E2EF)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 5 * scale,
                            offset: Offset(0, 2 * scale),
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
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: book.colors,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.auto_stories,
                                    color: Colors.white54,
                                    size: 38 * scale,
                                  ),
                                ),
                                if (index < AppPictures.books.length)
                                  Image.asset(
                                    AppPictures.books[index],
                                    fit: BoxFit.cover,
                                  ),
                                Positioned(
                                  top: 8 * scale,
                                  right: 8 * scale,
                                  child: GestureDetector(
                                    onTap: () => setState(
                                      () => book.isFav = !book.isFav,
                                    ),
                                    child: CircleAvatar(
                                      radius: 21 * scale,
                                      backgroundColor: Colors.white.withValues(
                                        alpha: 0.94,
                                      ),
                                      child: Icon(
                                        book.isFav
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        size: 23 * scale,
                                        color: book.isFav
                                            ? Colors.redAccent
                                            : const Color(0xFF202733),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(
                                12 * scale,
                                11 * scale,
                                12 * scale,
                                10 * scale,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    book.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 18 * scale,
                                      height: 1.22,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: 7 * scale),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12 * scale,
                                      vertical: 5 * scale,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE1F3FF),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      book.category,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 13 * scale,
                                        fontWeight: FontWeight.w600,
                                        color: activeBlue,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        book.price,
                                        style: TextStyle(
                                          fontSize: 18 * scale,
                                          fontWeight: FontWeight.w800,
                                          color: activeBlue,
                                        ),
                                      ),
                                      Container(
                                        width: 44 * scale,
                                        height: 44 * scale,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFE0F2FE),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.add_shopping_cart_rounded,
                                          size: 22 * scale,
                                          color: activeBlue,
                                        ),
                                      ),
                                    ],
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
              SizedBox(height: 8 * scale),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStoreZSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF063D79), Color(0xFF0877D1)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'Z',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF07529A),
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                    height: 1.7,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Store Z',
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        height: 1.05,
                      ),
                    ),
                    Text(
                      'CAMBODIAN STREETWEAR FOR GEN Z',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Text(
                  'Shop Drop',
                  style: TextStyle(
                    color: Color(0xFF07529A),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 210,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _storeZDrops.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final drop = _storeZDrops[index];
                return Container(
                  width: 160,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.white24),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: drop.colors,
                    ),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        AppPictures.storeZDrops[index],
                        fit: BoxFit.cover,
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black12,
                              Colors.black87,
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(11),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Spacer(),
                            Text(
                              drop.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              drop.subtitle,
                              maxLines: 2,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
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
    final visibleProducts = _selectedExploreFilter == 0
        ? _exploreProducts
        : _exploreProducts
              .where(
                (product) =>
                    product.category ==
                    [
                      'all',
                      'lifestyle',
                      'tech',
                      'fashion',
                    ][_selectedExploreFilter],
              )
              .toList();
    final leftItems = <_ExploreProductItem>[];
    final rightItems = <_ExploreProductItem>[];
    for (int i = 0; i < visibleProducts.length; i++) {
      (i.isEven ? leftItems : rightItems).add(visibleProducts[i]);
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
                  children: leftItems.map(_buildExploreCard).toList(),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  children: rightItems.map(_buildExploreCard).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExploreCard(_ExploreProductItem item) {
    final imageIndex = _exploreProducts.indexOf(item);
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
                AppPictures.shopExplore[imageIndex %
                    AppPictures.shopExplore.length],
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
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  item.meta,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 9.5),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 12),
                    const SizedBox(width: 2),
                    Text(
                      '${item.rating} (${item.reviews})',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(
                      ' | ',
                      style: TextStyle(color: Colors.white54, fontSize: 10),
                    ),
                    const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.white70,
                      size: 11,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      item.sold,
                      style: const TextStyle(color: Colors.white, fontSize: 10),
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

class _BrandCircleItem {
  final String label;
  final IconData icon;
  final Color iconColor;
  final String imageAsset;
  const _BrandCircleItem(
    this.label,
    this.icon,
    this.iconColor,
    this.imageAsset,
  );
}

class _DealProductItem {
  final String name;
  final String price;
  final IconData icon;
  final Color color;
  const _DealProductItem(this.name, this.price, this.icon, this.color);
}

class _AccessoryCategoryItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String imageAsset;
  const _AccessoryCategoryItem(
    this.title,
    this.subtitle,
    this.icon,
    this.color,
    this.imageAsset,
  );
}

class _BookItem {
  final String title;
  final String category;
  final String price;
  final List<Color> colors;
  bool isFav = false;

  _BookItem({
    required this.title,
    required this.category,
    required this.price,
    required this.colors,
  });
}

class _StoreZDropItem {
  final String title;
  final String subtitle;
  final List<Color> colors;
  const _StoreZDropItem({
    required this.title,
    required this.subtitle,
    required this.colors,
  });
}

class _ExploreProductItem {
  final String title;
  final String meta;
  final double rating;
  final int reviews;
  final String sold;
  final double height;
  final List<Color> colors;
  final IconData icon;
  final String category;
  bool isFav = false;

  _ExploreProductItem({
    required this.title,
    required this.meta,
    required this.rating,
    required this.reviews,
    required this.sold,
    required this.height,
    required this.colors,
    required this.icon,
    required this.category,
  });
}
