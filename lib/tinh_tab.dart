import 'package:flutter/material.dart';
import 'main.dart';

class TinhTabScreen extends StatefulWidget {
  const TinhTabScreen({super.key});

  @override
  State<TinhTabScreen> createState() => _TinhTabScreenState();
}

class _TinhTabScreenState extends State<TinhTabScreen> {
  static const Color activeBlue = Color(0xFF1E88E5);
  int _selectedExploreFilter = 0;

  final List<_BrandCircleItem> _topBrands = const [
    _BrandCircleItem('Kpik Kpok', Icons.toys, Color(0xFF29B6F6), Colors.white),
    _BrandCircleItem(
      'Brightsun Solar',
      Icons.wb_sunny,
      Color(0xFFFFD54F),
      Color(0xFF1A237E),
    ),
    _BrandCircleItem(
      'ReaderBloc',
      Icons.menu_book,
      Color(0xFFE0E0E0),
      Color(0xFF37474F),
    ),
    _BrandCircleItem(
      'Store Z',
      Icons.checkroom,
      Color(0xFF111111),
      Colors.white,
    ),
  ];

  final List<_DealProductItem> _tenhDeals = const [
    _DealProductItem(
      'Kiwi Hair Dryer',
      '\$ 18.5',
      Icons.air,
      Color(0xFFF48FB1),
    ),
    _DealProductItem(
      'Fruit Mixer',
      '\$ 24.5',
      Icons.blender,
      Color(0xFF66BB6A),
    ),
    _DealProductItem(
      'Jiya Rice Cooker',
      '\$ 68.5',
      Icons.rice_bowl,
      Color(0xFFFF7043),
    ),
    _DealProductItem(
      'Washing Machine',
      '\$ 218.5',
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
      Icons.phone_iphone,
    ),
    _AccessoryCategoryItem(
      'Chargers & Cables',
      'Fast · GaN · Durable',
      Icons.bolt,
    ),
    _AccessoryCategoryItem('Audio', 'Headphones · Earbuds', Icons.headphones),
    _AccessoryCategoryItem(
      'Other Accessories',
      'Stand · Mount · Hub',
      Icons.devices_other,
    ),
  ];

  final List<_BookItem> _books = [
    _BookItem(
      title: 'The 7 Habits of Highly...',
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
      title: 'The Psychology of...',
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

  final List<String> _exploreFilters = [
    'ទំនិញ',
    'សម្ភារៈប្រើប្រាស់',
    'បច្ចេកវិទ្យា',
    'សម្ភារៈកម្សាន្ត',
  ];

  final List<_ExploreProductItem> _exploreProducts = [
    _ExploreProductItem(
      title: 'Store Z Oversized Tee',
      meta: 'Streetwear · Local Brand · Unisex',
      rating: 4.8,
      reviews: 520,
      sold: '1.2K sold',
      height: 185,
      colors: [Color(0xFF37474F), Color(0xFF1C252A)],
      icon: Icons.checkroom,
    ),
    _ExploreProductItem(
      title: 'Amaya Wireless Headphone',
      meta: 'Hi-Fi Sound · Noise Canceling',
      rating: 4.7,
      reviews: 386,
      sold: '980 sold',
      height: 185,
      colors: [Color(0xFF263238), Color(0xFF111827)],
      icon: Icons.headphones,
    ),
    _ExploreProductItem(
      title: 'Travel Backpack 30L',
      meta: 'Water Resistant · Lightweight',
      rating: 4.6,
      reviews: 410,
      sold: '1.6K sold',
      height: 195,
      colors: [Color(0xFF455A64), Color(0xFF212121)],
      icon: Icons.backpack,
    ),
    _ExploreProductItem(
      title: 'Z Thermal Bottle 750ml',
      meta: 'Keep Cold & Hot · BPA Free',
      rating: 4.8,
      reviews: 340,
      sold: '2.1K sold',
      height: 195,
      colors: [Color(0xFF546E7A), Color(0xFF263238)],
      icon: Icons.local_drink,
    ),
    _ExploreProductItem(
      title: 'Smart Watch Pro',
      meta: 'Health Tracking · Fitness · Daily',
      rating: 4.7,
      reviews: 298,
      sold: '860 sold',
      height: 185,
      colors: [Color(0xFF37474F), Color(0xFF111827)],
      icon: Icons.watch,
    ),
    _ExploreProductItem(
      title: 'Z Classic Sneakers',
      meta: 'Casual · Everyday Wear · Unisex',
      rating: 4.8,
      reviews: 452,
      sold: '1.4K sold',
      height: 185,
      colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
      icon: Icons.directions_walk,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: OpsoknasHeader(
            bottomPadding: 72,
            overlappingCard: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _topBrands.map(_buildBrandCircle).toList(),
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
    );
  }

  Widget _buildBrandCircle(_BrandCircleItem item) {
    return SizedBox(
      width: 72,
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: item.circleBg,
              border: Border.all(color: Colors.grey.shade200, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(item.icon, color: item.iconColor, size: 24),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.shopping_cart,
                      color: Color(0xFFE65100),
                      size: 18,
                    ),
                    SizedBox(width: 5),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tenh Online',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFE65100),
                          ),
                        ),
                        Text(
                          'EASY BUY, EASY SELL',
                          style: TextStyle(
                            fontSize: 7.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD32F2F),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Today's Best Deals",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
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
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _tenhDeals.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 10,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final deal = _tenhDeals[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: deal.color.withOpacity(0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(deal.icon, color: deal.color, size: 34),
                          ),
                          Positioned(
                            bottom: 4,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 2,
                              ),
                              decoration: const BoxDecoration(
                                color: Color(0xFFD32F2F),
                                borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(6),
                                ),
                              ),
                              child: const Text(
                                'Discount',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 7.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      deal.price,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFD32F2F),
                      ),
                    ),
                    Text(
                      deal.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF37474F),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmayaSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFBBDEFB)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              gradient: LinearGradient(
                colors: [Color(0xFFE3F2FD), Color(0xFFF3E5F5)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111827),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'A Amaya',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'Premium Accessories',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ),
                    const Text(
                      'See all >',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: activeBlue,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  '✓ High Quality    ✓ Genuine & Reliable    ✓ Fast Delivery',
                  style: TextStyle(fontSize: 9.5, color: Color(0xFF475569)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: _amayaCategories.map((cat) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: 46,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: activeBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(cat.icon, color: activeBlue, size: 24),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          cat.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          cat.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 7.5,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              4,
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
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildBookShopSection() {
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
              Icon(Icons.menu_book, color: activeBlue, size: 20),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Book Shop',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Leadership, mindset & personal growth',
                      style: TextStyle(fontSize: 10.5, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Text(
                'See all >',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: activeBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _books.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final book = _books[index];
                return Container(
                  width: 128,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                gradient: LinearGradient(colors: book.colors),
                              ),
                              child: const Icon(
                                Icons.auto_stories,
                                color: Colors.white54,
                                size: 38,
                              ),
                            ),
                            Positioned(
                              top: 6,
                              right: 6,
                              child: GestureDetector(
                                onTap: () =>
                                    setState(() => book.isFav = !book.isFav),
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.black38,
                                  child: Icon(
                                    book.isFav
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    size: 13,
                                    color: book.isFav
                                        ? Colors.redAccent
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        book.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        book.category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 9, color: activeBlue),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            book.price,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: activeBlue,
                            ),
                          ),
                          const Icon(
                            Icons.add_shopping_cart,
                            size: 15,
                            color: activeBlue,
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

  Widget _buildStoreZSection() {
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
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFF111827),
                child: Text(
                  'Z',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Store Z  |  CAMBODIAN STREETWEAR FOR GEN Z',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'Local Brand · Khmer Identity · Premium Tee',
                      style: TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 155,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _storeZDrops.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final drop = _storeZDrops[index];
                return Container(
                  width: 132,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: drop.colors,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        drop.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        drop.subtitle,
                        maxLines: 2,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 9.5,
                        ),
                      ),
                      const Spacer(),
                      const Align(
                        alignment: Alignment.bottomRight,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.white24,
                          child: Icon(
                            Icons.chevron_right,
                            color: Colors.white,
                            size: 16,
                          ),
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
    final leftItems = <_ExploreProductItem>[];
    final rightItems = <_ExploreProductItem>[];
    for (int i = 0; i < _exploreProducts.length; i++) {
      (i.isEven ? leftItems : rightItems).add(_exploreProducts[i]);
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
          Center(
            child: Icon(
              item.icon,
              color: Colors.white.withOpacity(0.25),
              size: 54,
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
  final Color circleBg;
  final Color iconColor;
  const _BrandCircleItem(this.label, this.icon, this.circleBg, this.iconColor);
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
  const _AccessoryCategoryItem(this.title, this.subtitle, this.icon);
}

class _BookItem {
  final String title;
  final String category;
  final String price;
  final List<Color> colors;
  bool isFav;

  _BookItem({
    required this.title,
    required this.category,
    required this.price,
    required this.colors,
    this.isFav = false,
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
  bool isFav;

  _ExploreProductItem({
    required this.title,
    required this.meta,
    required this.rating,
    required this.reviews,
    required this.sold,
    required this.height,
    required this.colors,
    required this.icon,
    this.isFav = false,
  });
}
