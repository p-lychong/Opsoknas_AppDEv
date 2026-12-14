import 'package:flutter/material.dart';
import 'main.dart';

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
    _CategoryItem('On Sale', Icons.shopping_bag, Color(0xFFF48FB1)),
    _CategoryItem('ទស្សន៍ទាយ', Icons.auto_awesome, Color(0xFF37474F)),
    _CategoryItem('បង្អួត', Icons.lightbulb, Color(0xFF4FC3F7)),
    _CategoryItem('ប្រតិទិនខ្មែរ', Icons.calendar_month, Color(0xFFE57373)),
  ];

  final List<_CategoryItem> _bottomRowCategories = const [
    _CategoryItem('Weekends', Icons.beach_access, Color(0xFF26A69A)),
    _CategoryItem('goCafe', Icons.coffee, Color(0xFF7E57C2)),
    _CategoryItem('Dr. Love', Icons.favorite, Color(0xFFEF5350)),
    _CategoryItem('QuizMe', Icons.help, Color(0xFF42A5F5)),
    _CategoryItem('Ai Movie', Icons.movie_creation, Color(0xFF8E24AA)),
  ];

  final List<_MoodItem> _moods = const [
    _MoodItem(
      'Make me\nlaugh',
      'assets/images/moods/laugh.png',
      '😂',
      Color(0xFFFFF8E1),
    ),
    _MoodItem(
      "I'm\nhungry",
      'assets/images/moods/hungry.png',
      '🍜',
      Color(0xFFFFF3E0),
    ),
    _MoodItem(
      "Let's go\nout",
      'assets/images/moods/go_out.png',
      '🚗',
      Color(0xFFE8F5E9),
    ),
    _MoodItem(
      'Feeling\nlonely',
      'assets/images/moods/lonely.png',
      '💖',
      Color(0xFFFCE4EC),
    ),
    _MoodItem(
      "I'm\nbored",
      'assets/images/moods/bored.png',
      '🥱',
      Color(0xFFF3E5F5),
    ),
  ];

  final List<_FeedPost> _posts = [
    _FeedPost(
      title:
          'តើអ្វីទៅជាអត្ថន័យនៃជីវិតពិតប្រាកដ? ហេតុអ្វីបានជាយើងចេះតែចង់សួរខ្លួនឯងនូវសំណួរនេះ?',
      author: 'Bong Chlat',
      subtitle: 'ចំណេះដឹង',
      likes: 64,
      comments: 18,
    ),
    _FeedPost(
      title:
          'តើអ្វីទៅជាអត្ថន័យនៃជីវិតពិតប្រាកដ? ហេតុអ្វីបានជាយើងចេះតែចង់សួរខ្លួនឯងនូវសំណួរនេះ?',
      author: 'Bong Chlat',
      subtitle: 'ចំណេះដឹង',
      likes: 64,
      comments: 18,
    ),
    _FeedPost(
      title:
          'តើអ្វីទៅជាអត្ថន័យនៃជីវិតពិតប្រាកដ? ហេតុអ្វីបានជាយើងចេះតែចង់សួរខ្លួនឯងនូវសំណួរនេះ?',
      author: 'Bong Chlat',
      subtitle: 'ចំណេះដឹង',
      likes: 64,
      comments: 18,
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
                  children: _topRowCategories
                      .map((item) => _categoryTile(item, size: 46))
                      .toList(),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: _bottomRowCategories
                      .map((item) => _categoryTile(item, size: 42))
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
              color: item.color.withOpacity(0.15),
              border: Border.all(
                color: item.color.withOpacity(0.45),
                width: 1.5,
              ),
            ),
            child: Icon(item.icon, color: item.color, size: size * 0.52),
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
      margin: const EdgeInsets.fromLTRB(12, 14, 12, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFFE3F2FD), Color(0xFFF3E5F5)],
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
                      'Fix My Opsok',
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
            width: 80,
            height: 72,
            decoration: BoxDecoration(
              color: activeBlue,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.card_giftcard,
              color: Colors.white,
              size: 42,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How are you feeling today? 🙂',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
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
                          ? activeBlue.withOpacity(0.14)
                          : mood.bgColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected ? activeBlue : Colors.black12,
                        width: isSelected ? 1.5 : 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Image.asset(
                          mood.imageAsset,
                          width: 28,
                          height: 28,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Text(
                            mood.fallbackEmoji,
                            style: const TextStyle(fontSize: 22),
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
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = _selectedFilterIndex == index;
          return ChoiceChip(
            label: Text(
              _filters[index],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.grey[800],
              ),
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
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            post.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFF29B6F6),
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post.author,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      post.subtitle,
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border, size: 20),
                tooltip: 'Like',
              ),
              Text('${post.likes}', style: const TextStyle(fontSize: 11)),
              const SizedBox(width: 6),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chat_bubble_outline, size: 20),
                tooltip: 'Comment',
              ),
              Text('${post.comments}', style: const TextStyle(fontSize: 11)),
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

  const _CategoryItem(this.label, this.icon, this.color);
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
