import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class KleanPlaceDetailScreen extends StatefulWidget {
  const KleanPlaceDetailScreen({
    required this.name,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.distance,
    required this.image,
    super.key,
  });

  final String name;
  final String category;
  final double rating;
  final int reviews;
  final String distance;
  final String image;

  @override
  State<KleanPlaceDetailScreen> createState() => _KleanPlaceDetailScreenState();
}

class _KleanPlaceDetailScreenState extends State<KleanPlaceDetailScreen> {
  static const _blue = Color(0xFF005BAF);
  static const _ink = Color(0xFF181C23);
  static const _muted = Color(0xFF596579);
  int _photo = 0;
  int _checkIns = 2;
  bool _isFavorite = false;
  bool _isCheckedIn = false;
  bool _showFullAbout = false;
  bool _reviewAdded = false;

  void _message(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);
    final photos = [widget.image, widget.image, widget.image];
    return Theme(
      data: baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(fontFamily: 'KhmerOSBattambang'),
      ),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: Color(0xFFF5F8FC),
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        child: Scaffold(
          backgroundColor: const Color(0xFFF5F8FC),
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _hero(photos)),
              SliverToBoxAdapter(
                child: Transform.translate(
                  offset: const Offset(0, -14),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFFF5F8FC),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _quickActions(),
                          _offers(),
                          _location(),
                          _menu(),
                          _gallery(photos),
                          _about(),
                          _features(),
                          _contact(),
                          _reviews(),
                          _similarPlaces(),
                          _businessActions(),
                          const SizedBox(height: 88),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            minimum: const EdgeInsets.fromLTRB(16, 4, 16, 10),
            child: FilledButton.icon(
              onPressed: () => _message('Opening directions…'),
              icon: const Icon(Icons.near_me_rounded),
              label: const Text('Navigate'),
              style: FilledButton.styleFrom(
                backgroundColor: _blue,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(50),
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _hero(List<String> photos) => SizedBox(
    height: 330,
    child: Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(photos[_photo], fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0x990D1724),
                Colors.transparent,
                Color(0xF20D1724),
              ],
              stops: [0, .35, 1],
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.paddingOf(context).top + 8,
          left: 16,
          right: 16,
          child: Column(
            children: [
              Row(
                children: [
                  _heroButton(
                    Icons.arrow_back_rounded,
                    'Back',
                    () => Navigator.of(context).maybePop(),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () =>
                        setState(() => _photo = (_photo + 1) % photos.length),
                    icon: const Icon(Icons.photo_library_outlined, size: 17),
                    label: Text('${_photo + 1}/${photos.length}'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black54,
                    ),
                  ),
                  const SizedBox(width: 6),
                  _heroButton(
                    Icons.share_outlined,
                    'Share',
                    () => _message('Share ${widget.name}'),
                  ),
                  const SizedBox(width: 6),
                  _heroButton(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    'Save place',
                    () => setState(() => _isFavorite = !_isFavorite),
                    color: _isFavorite ? Colors.pinkAccent : Colors.white,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(
                  3,
                  (i) => Expanded(
                    child: Container(
                      height: 3,
                      margin: const EdgeInsets.only(right: 4),
                      decoration: BoxDecoration(
                        color: i == _photo ? Colors.white : Colors.white54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 20,
          right: 18,
          bottom: 30,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 7,
                children: [
                  _badge(
                    widget.category,
                    const Color(0xFFE0F2FE),
                    const Color(0xFF0369A1),
                  ),
                  _badge('Popular spot', const Color(0xB3000000), Colors.white),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                widget.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    '● Open Now',
                    style: TextStyle(
                      color: Color(0xFF86EFAC),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Text('·', style: TextStyle(color: Colors.white70)),
                  const Icon(
                    Icons.star_rounded,
                    color: Color(0xFFF59E0B),
                    size: 16,
                  ),
                  Text(
                    '${widget.rating.toStringAsFixed(1)} (${widget.reviews})',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Text('·', style: TextStyle(color: Colors.white70)),
                  Text(
                    '${widget.distance} away · Phnom Penh',
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                'Phnom Penh · $_checkIns check-ins',
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _heroButton(
    IconData icon,
    String label,
    VoidCallback onTap, {
    Color color = Colors.white,
  }) => Material(
    color: Colors.black54,
    shape: const CircleBorder(),
    child: IconButton(
      onPressed: onTap,
      tooltip: label,
      icon: Icon(icon, color: color, size: 19),
      constraints: const BoxConstraints.tightFor(width: 38, height: 38),
      padding: EdgeInsets.zero,
    ),
  );

  Widget _quickActions() => _sectionPadding(
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3FE),
        border: Border.all(color: const Color(0x80C0C6D6)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            children: const [
              Icon(Icons.stars_rounded, color: _blue, size: 17),
              SizedBox(width: 5),
              Expanded(
                child: Text(
                  'Earn up to +25 Klean Points here',
                  style: TextStyle(
                    color: _blue,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                'Tap to collect',
                style: TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _action(
                Icons.location_on_rounded,
                _isCheckedIn ? 'Checked in' : 'Check in',
                () => setState(() {
                  _isCheckedIn = !_isCheckedIn;
                  _checkIns += _isCheckedIn ? 1 : -1;
                }),
              ),
              _action(
                Icons.directions_rounded,
                'Directions',
                () => _message('Opening directions…'),
              ),
              _action(
                Icons.local_offer_rounded,
                'Offers',
                () => _message('Showing current offers'),
              ),
              _action(
                Icons.share_rounded,
                'Share',
                () => _message('Share ${widget.name}'),
              ),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _action(IconData icon, String label, VoidCallback onTap) => Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Column(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: _blue, size: 21),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _muted,
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _offers() => _section(
    'Offers & Highlights',
    child: Column(
      children: [
        Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [_blue, Color(0xFF0074DB)]),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.white24,
                child: Icon(Icons.stars_rounded, color: Colors.white),
              ),
              SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Klean Check-in Reward',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      'Check in and earn 5 points today',
                      style: TextStyle(color: Colors.white70, fontSize: 10),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.white),
            ],
          ),
        ),
        const SizedBox(height: 9),
        _infoTile(
          Icons.local_offer_outlined,
          'Today’s special',
          'Enjoy a special offer when you visit',
          const Color(0xFFFFF3D6),
          const Color(0xFFB45309),
        ),
      ],
    ),
  );

  Widget _location() => _section(
    'Location & Hours',
    child: Column(
      children: [
        Container(
          height: 132,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: const LinearGradient(
              colors: [Color(0xFFE1F2FE), Color(0xFFE7F5EC)],
            ),
          ),
          child: Stack(
            children: [
              const Center(
                child: Icon(Icons.map_outlined, color: _blue, size: 42),
              ),
              Positioned(
                right: 10,
                bottom: 10,
                child: FilledButton.tonalIcon(
                  onPressed: () => _message('Opening directions…'),
                  icon: const Icon(Icons.near_me_rounded, size: 16),
                  label: const Text('Directions'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 9),
        _infoTile(
          Icons.location_on_outlined,
          'Phnom Penh, Cambodia',
          'Daun Penh · ${widget.distance} away',
          const Color(0xFFE0F2FE),
          _blue,
        ),
        const SizedBox(height: 8),
        _infoTile(
          Icons.schedule_rounded,
          'Open now · Closes at 11:00 PM',
          'Today · Hours may vary',
          const Color(0xFFDCFCE7),
          const Color(0xFF15803D),
        ),
      ],
    ),
  );

  Widget _menu() => _section(
    'Menu',
    trailing: TextButton(
      onPressed: () => _message('Full menu is coming soon'),
      child: const Text('See all'),
    ),
    child: SizedBox(
      height: 94,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _menuCard(
            'Popular picks',
            Icons.restaurant_menu_rounded,
            const Color(0xFFFFE5D5),
          ),
          _menuCard(
            'Food & snacks',
            Icons.lunch_dining_rounded,
            const Color(0xFFFFF0C2),
          ),
          _menuCard(
            'Drinks',
            Icons.local_cafe_rounded,
            const Color(0xFFDDF4E5),
          ),
        ],
      ),
    ),
  );

  Widget _menuCard(String label, IconData icon, Color tint) => Container(
    width: 132,
    margin: const EdgeInsets.only(right: 9),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFDCE2F3)),
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: _blue, size: 24),
        const Spacer(),
        Text(
          label,
          style: const TextStyle(
            color: _ink,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        Container(
          width: 28,
          height: 3,
          margin: const EdgeInsets.only(top: 5),
          decoration: BoxDecoration(
            color: tint,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ],
    ),
  );

  Widget _gallery(List<String> photos) => _section(
    'Gallery',
    trailing: TextButton(
      onPressed: () => setState(() => _photo = (_photo + 1) % photos.length),
      child: const Text('See all'),
    ),
    child: Row(
      children: [
        for (var i = 0; i < photos.length; i++)
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _photo = i),
              child: Container(
                height: 104,
                margin: EdgeInsets.only(right: i == photos.length - 1 ? 0 : 8),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(photos[i], fit: BoxFit.cover),
              ),
            ),
          ),
      ],
    ),
  );

  Widget _about() => _section(
    'About',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${widget.name} is a welcoming local spot in Phnom Penh for great food, relaxed moments, and time with friends. Explore the menu, check current hours, and plan your next visit.',
          maxLines: _showFullAbout ? null : 3,
          overflow: _showFullAbout
              ? TextOverflow.visible
              : TextOverflow.ellipsis,
          style: const TextStyle(color: _muted, fontSize: 12, height: 1.5),
        ),
        TextButton(
          onPressed: () => setState(() => _showFullAbout = !_showFullAbout),
          child: Text(_showFullAbout ? 'Read less' : 'Read more'),
        ),
      ],
    ),
  );

  Widget _features() => _section(
    'Features',
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      children:
          [
                'Dine-in',
                'Takeout',
                'Outdoor seating',
                'Good for groups',
                'Parking',
              ]
              .map(
                (label) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFDCE2F3)),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        color: _blue,
                        size: 15,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        label,
                        style: const TextStyle(fontSize: 10, color: _ink),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
    ),
  );

  Widget _contact() => _section(
    'Contact',
    child: Column(
      children: [
        _contactRow(
          Icons.call_outlined,
          '+855 12 345 678',
          () => _message('Calling this place'),
        ),
        const SizedBox(height: 8),
        _contactRow(
          Icons.language_rounded,
          'More information',
          () => _message('Website information is not available'),
        ),
      ],
    ),
  );

  Widget _contactRow(IconData icon, String text, VoidCallback onTap) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(13),
    child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0x80C0C6D6)),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFE0F2FE),
            child: Icon(icon, size: 17, color: _blue),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: _ink, fontSize: 12),
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: _muted),
        ],
      ),
    ),
  );

  Widget _reviews() => _section(
    'Reviews',
    child: Column(
      children: [
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 28),
            const SizedBox(width: 7),
            Text(
              widget.rating.toStringAsFixed(1),
              style: const TextStyle(
                color: _ink,
                fontSize: 23,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 7),
            Text(
              '(${widget.reviews} reviews)',
              style: const TextStyle(color: _muted, fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => setState(() => _reviewAdded = !_reviewAdded),
          icon: Icon(
            _reviewAdded ? Icons.check_rounded : Icons.star_outline_rounded,
          ),
          label: Text(_reviewAdded ? 'Review added' : 'Add your review'),
          style: OutlinedButton.styleFrom(
            foregroundColor: _blue,
            minimumSize: const Size.fromHeight(44),
            side: const BorderSide(color: Color(0xFFB8CBE0)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _similarPlaces() => _section(
    'Similar places you may like',
    child: SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _similarCard('Upper Eatery', 'Pub · Daun Penh', 4.7),
          _similarCard('Riverside Lounge', 'Riverside · Daun Penh', 4.6),
        ],
      ),
    ),
  );

  Widget _similarCard(String title, String subtitle, double rating) =>
      Container(
        width: 205,
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0x80C0C6D6)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(13),
              ),
              child: Image.asset(
                widget.image,
                height: 105,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: _muted, fontSize: 10),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFFF59E0B),
                        size: 14,
                      ),
                      Text(
                        ' $rating',
                        style: const TextStyle(color: _ink, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _businessActions() => _sectionPadding(
    child: Center(
      child: Column(
        children: [
          TextButton.icon(
            onPressed: () =>
                _message('Business claims are handled by Opsoknas support'),
            icon: const Icon(Icons.storefront_outlined),
            label: const Text('Is this your business? Claim it'),
          ),
          TextButton.icon(
            onPressed: () =>
                _message('Thanks for helping us improve this listing'),
            icon: const Icon(Icons.info_outline_rounded, size: 17),
            label: const Text('Report incorrect info'),
            style: TextButton.styleFrom(foregroundColor: _muted),
          ),
        ],
      ),
    ),
  );

  Widget _section(String title, {Widget? trailing, required Widget child}) =>
      _sectionPadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      );

  Widget _sectionPadding({required Widget child}) =>
      Padding(padding: const EdgeInsets.fromLTRB(16, 10, 16, 4), child: child);

  Widget _infoTile(
    IconData icon,
    String title,
    String subtitle,
    Color tint,
    Color foreground,
  ) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0x80C0C6D6)),
      borderRadius: BorderRadius.circular(13),
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: tint,
          child: Icon(icon, color: foreground, size: 17),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right_rounded, color: _muted),
      ],
    ),
  );

  Widget _badge(String text, Color background, Color foreground) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: foreground,
        fontSize: 9,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}
