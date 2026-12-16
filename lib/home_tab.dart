import 'package:flutter/material.dart';
import 'main.dart';
import 'app_pictures.dart';
import 'widgets/category_icon.dart';

class HomeTabScreen extends StatefulWidget {
  const HomeTabScreen({super.key});

  @override
  State<HomeTabScreen> createState() => _HomeTabScreenState();
}

class _HomeTabScreenState extends State<HomeTabScreen> {
  static const Color activeBlue = Color(0xFF1E88E5);

  int _selectedFilterIndex = 0;
  int? _selectedMoodIndex;

  final List<String> _filters = [
    'All',
    'Trending',
    'Newest',
    'Popular',
    'Nearby',
  ];

  final List<_CategoryItem> _topRowCategories = const [
    _CategoryItem(
      'On Sale',
      Icons.shopping_bag_rounded,
      Color(0xFFF48FB1),
      'assets/picture_for_app/Icon/shopping-bag.png',
    ),
    _CategoryItem(
      '\u1791\u179f\u17d2\u179f\u1793\u17cd\u1791\u17b6\u1799',
      Icons.auto_awesome_rounded,
      Color(0xFF37474F),
      'assets/picture_for_app/Icon/prediction.png',
    ),
    _CategoryItem(
      '\u1794\u1789\u17d2\u1789\u17b6',
      Icons.lightbulb_rounded,
      Color(0xFF4FC3F7),
      'assets/picture_for_app/Icon/willpower.png',
    ),
    _CategoryItem(
      '\u1794\u17d2\u179a\u178f\u17b7\u1791\u17b7\u1793\u1781\u17d2\u1798\u17c2\u179a',
      Icons.calendar_month_rounded,
      Color(0xFFE57373),
      'assets/picture_for_app/Icon/calendar.png',
    ),
  ];

  final List<_CategoryItem> _bottomRowCategories = const [
    _CategoryItem(
      'Weekends',
      Icons.beach_access_rounded,
      Color(0xFF26A69A),
      'assets/picture_for_app/Icon/weekend-trip.png',
    ),
    _CategoryItem(
      'goCafe',
      Icons.local_cafe_rounded,
      Color(0xFF7E57C2),
      'assets/picture_for_app/Icon/expresso.png',
    ),
    _CategoryItem(
      'Dr. Love',
      Icons.favorite_rounded,
      Color(0xFFEF5350),
      'assets/picture_for_app/Icon/party.png',
    ),
    _CategoryItem(
      'QuizMe',
      Icons.quiz_rounded,
      Color(0xFF42A5F5),
      'assets/picture_for_app/Icon/quiz.png',
    ),
    _CategoryItem(
      'Ai Movie',
      Icons.movie_creation_rounded,
      Color(0xFF8E24AA),
      'assets/picture_for_app/Icon/movice.png',
    ),
  ];

  final List<_MoodItem> _moods = const [
    _MoodItem(
      'Make me\nlaugh',
      'assets/picture_for_app/Icon/party.png',
      '😂',
      Color(0xFFFFF8E1),
    ),
    _MoodItem(
      "I'm\nhungry",
      'assets/picture_for_app/Icon/pizza.png',
      '🍜',
      Color(0xFFFFF3E0),
    ),
    _MoodItem(
      "Let's go\nout",
      'assets/picture_for_app/Icon/weekend-trip.png',
      '🚗',
      Color(0xFFE8F5E9),
    ),
    _MoodItem(
      'Feeling\nlonely',
      'assets/picture_for_app/Icon/cafe.png',
      '💖',
      Color(0xFFFCE4EC),
    ),
    _MoodItem(
      "I'm\nbored",
      'assets/picture_for_app/Icon/movice.png',
      '🥱',
      Color(0xFFF3E5F5),
    ),
  ];

  final List<_FeedPost> _posts = [
    _FeedPost(
      title:
          '\u{178F}\u{17BE}\u{17A2}\u{17D2}\u{179C}\u{17B8}\u{1791}\u{17C5}\u{1787}\u{17B6}\u{17A2}\u{178F}\u{17D2}\u{1790}\u{1793}\u{17D0}\u{1799}\u{1793}\u{17C3}\u{1787}\u{17B8}\u{179C}\u{17B7}\u{178F}\u{1796}\u{17B7}\u{178F}\u{1794}\u{17D2}\u{179A}\u{17B6}\u{1780}\u{178A}? \u{17A0}\u{17C1}\u{178F}\u{17BB}\u{17A2}\u{17D2}\u{179C}\u{17B8}\u{1794}\u{17B6}\u{1793}\u{1787}\u{17B6}\u{1799}\u{17BE}\u{1784}\u{1785}\u{17C1}\u{17C7}\u{178F}\u{17C2}\u{1785}\u{1784}\u{17CB}\u{179F}\u{17BD}\u{179A}\u{1781}\u{17D2}\u{179B}\u{17BD}\u{1793}\u{17AF}\u{1784}\u{1793}\u{17BC}\u{179C}\u{179F}\u{17C6}\u{178E}\u{17BD}\u{179A}\u{1793}\u{17C1}\u{17C7}?',
      author: 'Bong Chlat',
      subtitle:
          '\u{1785}\u{17C6}\u{178E}\u{17C1}\u{17C7}\u{178A}\u{17B9}\u{1784}',
      likes: 64,
      comments: 18,
    ),
    _FeedPost(
      title:
          '\u{1785}\u{17BB}\u{1784}\u{179F}\u{1794}\u{17D2}\u{178F}\u{17B6}\u{17A0}\u{17CD}\u{1793}\u{17C1}\u{17C7}\u{1791}\u{17C5}\u{17A2}\u{1784}\u{17D2}\u{1782}\u{17BB}\u{1799}\u{179B}\u{17C1}\u{1784}\u{1793}\u{17C5}\u{17A0}\u{17B6}\u{1784}\u{1780}\u{17B6}\u{17A0}\u{17D2}\u{179C}\u{17C1}\u{1798}\u{17B6}\u{178F}\u{17CB}\u{1791}\u{1793}\u{17D2}\u{179B}\u{17C1}\u{178E}\u{17B6}\u{178A}\u{17C2}\u{179A}? \u{179F}\u{17B6}\u{1780}\u{179B}\u{17D2}\u{1794}\u{1784}\u{1780}\u{1793}\u{17D2}\u{179B}\u{17C2}\u{1784}\u{1790}\u{17D2}\u{1798}\u{17B8}\u{17D7}\u{1791}\u{17B6}\u{17C6}\u{1784}\u{1793}\u{17C1}\u{17C7}!',
      author: 'goCafe PHN',
      subtitle:
          '\u{179F}\u{1798}\u{17D2}\u{179A}\u{17B6}\u{1780}\u{1785}\u{17BB}\u{1784}\u{179F}\u{1794}\u{17D2}\u{178F}\u{17B6}\u{17A0}\u{17CD}',
      likes: 92,
      comments: 24,
    ),
    _FeedPost(
      title:
          '\u{178F}\u{17BE}\u{17A2}\u{17D2}\u{1793}\u{1780}\u{178A}\u{17B9}\u{1784}\u{1791}\u{17C1}\u{1790}\u{17B6}\u{1794}\u{17BB}\u{1782}\u{17D2}\u{1782}\u{179B}\u{17B7}\u{1780}\u{179B}\u{1780}\u{17D2}\u{1781}\u{178E}\u{17C8}\u{179A}\u{1794}\u{179F}\u{17CB}\u{17A2}\u{17D2}\u{1793}\u{1780}\u{178F}\u{17D2}\u{179A}\u{17BC}\u{179C}\u{1793}\u{17B9}\u{1784}\u{1798}\u{17D2}\u{17A0}\u{17BC}\u{1794}\u{1781}\u{17D2}\u{1798}\u{17C2}\u{179A}\u{1794}\u{17D2}\u{179A}\u{1797}\u{17C1}\u{1791}\u{178E}\u{17B6}? \u{1798}\u{1780}\u{179F}\u{17B6}\u{1780} QuizMe \u{1790}\u{17D2}\u{1784}\u{17C3}\u{1793}\u{17C1}\u{17C7}!',
      author: 'QuizMe Daily',
      subtitle:
          '\u{1780}\u{1798}\u{17D2}\u{179F}\u{17B6}\u{1793}\u{17D2}\u{178F}\u{1794}\u{17D2}\u{179A}\u{1785}\u{17B6}\u{17C6}\u{1790}\u{17D2}\u{1784}\u{17C3}',
      likes: 128,
      comments: 41,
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
                    children: _topRowCategories
                        .map(
                          (item) =>
                              Expanded(child: _categoryTile(item, size: 56)),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: _bottomRowCategories
                        .map(
                          (item) =>
                              Expanded(child: _categoryTile(item, size: 44)),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: _buildPromoBanner()),
          SliverToBoxAdapter(child: _buildMoodSection()),
          SliverToBoxAdapter(child: _buildFilterChips()),
          SliverList.builder(
            itemCount: _posts.length,
            itemBuilder: (context, index) => _buildFeedCard(index),
          ),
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
            cornerRadius: size / 2,
          ),
          const SizedBox(height: 6),
          Text(
            item.label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFC7F0F8), Color(0xFFE2F2FF)],
        ),
        border: Border.all(color: const Color(0xFFBBDEFB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: Color(0xFFFFB300),
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Fix My Day',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1A237E),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  'Need ideas today?',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF455A64)),
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.diamond, size: 15),
                  label: const Text(
                    'Surprise Me',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: activeBlue,
                    elevation: 1,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              color: const Color(0xFF83D4E8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.cruelty_free, color: Color(0xFF65BFD8), size: 62),
                Positioned(
                  right: 3,
                  bottom: 5,
                  child: Icon(
                    Icons.card_giftcard,
                    color: Color(0xFFFFB74D),
                    size: 30,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How are you feeling today? 🙂',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(_moods.length, (index) {
              final mood = _moods[index];
              final isSelected = _selectedMoodIndex == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(
                    () => _selectedMoodIndex = isSelected ? null : index,
                  ),
                  child: Container(
                    margin: EdgeInsets.only(
                      right: index == _moods.length - 1 ? 0 : 6,
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? activeBlue.withValues(alpha: 0.14)
                          : mood.bgColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? activeBlue : Colors.black12,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.82),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: activeBlue.withValues(alpha: 0.12),
                            ),
                          ),
                          child: Image.asset(
                            mood.imageAsset,
                            width: 22,
                            height: 22,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) => Text(
                              mood.fallbackEmoji,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          mood.label,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 10.5,
                            height: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = _selectedFilterIndex == index;
          return ChoiceChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (index > 0) ...[
                  Icon(
                    [
                      Icons.local_fire_department_rounded,
                      Icons.schedule_rounded,
                      Icons.star_rounded,
                      Icons.location_on_rounded,
                    ][index - 1],
                    size: 14,
                    color: isSelected ? Colors.white : Colors.grey[800],
                  ),
                  const SizedBox(width: 4),
                ],
                Text(
                  _filters[index],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.grey[800],
                  ),
                ),
              ],
            ),
            selected: isSelected,
            selectedColor: activeBlue,
            backgroundColor: Colors.white,
            onSelected: (_) => setState(() => _selectedFilterIndex = index),
          );
        },
      ),
    );
  }

  Widget _buildFeedCard(int index) {
    final post = _posts[index];
    final title = Text(
      post.title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        height: 1.4,
      ),
    );
    Widget photo(int imageIndex, {double? width, double? height}) => ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        AppPictures.kleanExplore[imageIndex % AppPictures.kleanExplore.length],
        width: width,
        height: height,
        fit: BoxFit.cover,
      ),
    );

    Widget content;
    if (index == 0) {
      content = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: title),
          const SizedBox(width: 12),
          photo(0, width: 96, height: 128),
        ],
      );
    } else if (index == 1) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title,
          const SizedBox(height: 10),
          AspectRatio(aspectRatio: 16 / 9, child: photo(1)),
        ],
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          title,
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: AspectRatio(aspectRatio: 1, child: photo(2))),
              const SizedBox(width: 8),
              Expanded(child: AspectRatio(aspectRatio: 1, child: photo(3))),
            ],
          ),
        ],
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDCE2F3)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF172B2B).withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          content,
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 8),
          Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFE1F3FF),
                child: Icon(
                  Icons.lightbulb_outline,
                  color: activeBlue,
                  size: 19,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.author,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      post.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10.5, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 24, minHeight: 28),
                icon: const Icon(Icons.favorite_border, size: 17),
                tooltip: 'Like',
              ),
              Text('${post.likes}', style: const TextStyle(fontSize: 10.5)),
              const SizedBox(width: 4),
              IconButton(
                onPressed: () {},
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 24, minHeight: 28),
                icon: const Icon(Icons.chat_bubble_outline, size: 17),
                tooltip: 'Comment',
              ),
              Text('${post.comments}', style: const TextStyle(fontSize: 10.5)),
              const SizedBox(width: 4),
              IconButton(
                onPressed: () {},
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 24, minHeight: 28),
                icon: const Icon(Icons.share_outlined, size: 16),
                tooltip: 'Share',
              ),
            ],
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

class _MoodItem {
  final String label;
  final String imageAsset;
  final String fallbackEmoji;
  final Color bgColor;

  const _MoodItem(
    this.label,
    this.imageAsset,
    this.fallbackEmoji,
    this.bgColor,
  );
}

class _FeedPost {
  final String title;
  final String author;
  final String subtitle;
  final int likes;
  final int comments;

  const _FeedPost({
    required this.title,
    required this.author,
    required this.subtitle,
    required this.likes,
    required this.comments,
  });
}
