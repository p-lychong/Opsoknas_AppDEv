import 'package:flutter/material.dart';
import 'edit_profile_screen.dart';

class SettingTabScreen extends StatefulWidget {
  const SettingTabScreen({super.key, this.onBack});

  final VoidCallback? onBack;

  @override
  State<SettingTabScreen> createState() => _SettingTabScreenState();
}

class _SettingTabScreenState extends State<SettingTabScreen> {
  static const _blue = Color(0xFF0867B2);
  static const _ink = Color(0xFF202632);
  static const _muted = Color(0xFF697386);

  bool _foodDeals = true;
  bool _weekendPicks = true;
  bool _locationServices = true;
  bool _khmerLanguage = false;
  String _distanceUnit = 'km';

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);
    return Theme(
      data: baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(fontFamily: 'KhmerOSBattambang'),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F7FC),
        body: ListView(
          padding: EdgeInsets.zero,
          children: [
            _profileHeader(context),
            _sectionLabel('Preferences · Personalize your experience'),
            _card([
              _detailRow(
                icon: Icons.translate_rounded,
                color: const Color(0xFF0C83C7),
                tint: const Color(0xFFE1F4FF),
                title: 'Language · ភាសា',
                subtitle: 'Interface and feed copy',
                trailing: _languagePill(),
                onTap: () => setState(() => _khmerLanguage = !_khmerLanguage),
              ),
              _divider(),
              _detailRow(
                icon: Icons.location_on_outlined,
                color: const Color(0xFF168C58),
                tint: const Color(0xFFE1F8EC),
                title: 'City & Area · ទីតាំង',
                subtitle: 'Phnom Penh (BKK1)',
                onTap: () {},
              ),
              _divider(),
              _detailRow(
                icon: Icons.straighten_rounded,
                color: const Color(0xFFB87500),
                tint: const Color(0xFFFFF2C9),
                title: 'Distance Unit',
                subtitle: 'Shown on nearby cards',
                trailing: _unitSelector(),
              ),
            ]),
            _sectionLabel('Notifications & Privacy · ការជូនដំណឹង'),
            _card([
              _switchRow(
                icon: Icons.sell_outlined,
                tint: const Color(0xFFFFE8F1),
                color: const Color(0xFFC62863),
                title: 'Food & Tenh Deals',
                subtitle: 'Daily discounts & new spots',
                value: _foodDeals,
                onChanged: (value) => setState(() => _foodDeals = value),
              ),
              _divider(),
              _switchRow(
                icon: Icons.weekend_outlined,
                tint: const Color(0xFFE0F8EB),
                color: const Color(0xFF168C58),
                title: 'Weekend Getaway Picks',
                subtitle: 'Friday travel ideas in Cambodia',
                value: _weekendPicks,
                onChanged: (value) => setState(() => _weekendPicks = value),
              ),
              _divider(),
              _switchRow(
                icon: Icons.my_location_rounded,
                tint: const Color(0xFFE3F3FF),
                color: const Color(0xFF087DB7),
                title: 'Location Services',
                subtitle: 'Find cafés & food near you',
                value: _locationServices,
                onChanged: (value) => setState(() => _locationServices = value),
              ),
              _divider(),
              _detailRow(
                icon: Icons.bookmark_border_rounded,
                color: const Color(0xFFB87500),
                tint: const Color(0xFFFFF2C9),
                title: 'Saved Places & Items',
                subtitle: 'Cafés, trips & products',
                trailing: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('24', style: TextStyle(fontSize: 11, color: _ink)),
                    SizedBox(width: 4),
                    Icon(Icons.chevron_right, color: _ink),
                  ],
                ),
                onTap: () {},
              ),
            ]),
            _sectionLabel('Support · ជំនួយ'),
            _card([
              _plainRow(
                Icons.help_outline_rounded,
                'Help Center · មជ្ឈមណ្ឌលជំនួយ',
                onTap: () {},
              ),
              _divider(),
              _plainRow(
                Icons.policy_outlined,
                'Terms & Privacy Policy',
                onTap: () {},
              ),
              _divider(),
              _plainRow(
                Icons.info_outline_rounded,
                'App Version',
                trailing: const Text(
                  'v2.4.0',
                  style: TextStyle(fontSize: 11, color: _muted),
                ),
              ),
            ]),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: const Text('Log Out · ចាកចេញ'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _ink,
                  backgroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(44),
                  side: const BorderSide(color: Color(0xFFD8DFEB)),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 9),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 22),
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: const Text('Delete Account'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFB42318),
                  backgroundColor: const Color(0xFFFFEEEE),
                  minimumSize: const Size.fromHeight(42),
                  side: const BorderSide(color: Color(0xFFF2B6B6)),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileHeader(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: top + 142,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: top + 110,
            decoration: const BoxDecoration(
              color: _blue,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.elliptical(220, 34),
              ),
            ),
          ),
          Positioned(
            top: top + 4,
            left: 12,
            right: 12,
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    final navigator = Navigator.of(context);
                    if (navigator.canPop()) {
                      navigator.pop();
                    } else {
                      widget.onBack?.call();
                    }
                  },
                  tooltip: 'Back',
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                  ),
                ),
                const Expanded(
                  child: Column(
                    children: [
                      Text(
                        'Settings',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Manage your account & preferences',
                        style: TextStyle(color: Colors.white70, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .10),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFCCE0F2),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_outline_rounded,
                      color: _blue,
                      size: 29,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sophea Dara',
                          style: TextStyle(
                            color: _ink,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          '@sophea.phn · Phnom Penh',
                          style: TextStyle(color: _muted, fontSize: 10.5),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const EditProfileScreen(),
                      ),
                    ),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFE3F4FF),
                      foregroundColor: _blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 16, 7),
    child: Text(
      text,
      style: const TextStyle(
        color: Color(0xFF4B5565),
        fontSize: 11,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _card(List<Widget> children) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFD9E0EC)),
    ),
    child: Column(mainAxisSize: MainAxisSize.min, children: children),
  );

  Widget _divider() => const Divider(
    height: 1,
    thickness: 1,
    indent: 60,
    endIndent: 0,
    color: Color(0xFFE5E9F0),
  );

  Widget _iconBadge(IconData icon, Color color, Color tint) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
    child: Icon(icon, color: color, size: 18),
  );

  Widget _detailRow({
    required IconData icon,
    required Color color,
    required Color tint,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(18),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(
        children: [
          _iconBadge(icon, color, tint),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: _muted, fontSize: 10.5),
                ),
              ],
            ),
          ),
          trailing ??
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF485466),
                size: 22,
              ),
        ],
      ),
    ),
  );

  Widget _switchRow({
    required IconData icon,
    required Color tint,
    required Color color,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    child: Row(
      children: [
        _iconBadge(icon, color, tint),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: _muted, fontSize: 10.5),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.white,
          activeTrackColor: _blue,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: const Color(0xFFD4DBE7),
        ),
      ],
    ),
  );

  Widget _plainRow(
    IconData icon,
    String title, {
    Widget? trailing,
    VoidCallback? onTap,
  }) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF4B5565), size: 19),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: _ink,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          trailing ??
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFF485466),
                size: 22,
              ),
        ],
      ),
    ),
  );

  Widget _languagePill() => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFFE8F5FC),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      _khmerLanguage ? 'ខ្មែរ & EN' : 'EN & ខ្មែរ',
      style: const TextStyle(
        color: _blue,
        fontSize: 9,
        fontWeight: FontWeight.w800,
      ),
    ),
  );

  Widget _unitSelector() => Container(
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: const Color(0xFFF0F2F8),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFD7DDED)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final unit in ['km', 'mi'])
          GestureDetector(
            onTap: () => setState(() => _distanceUnit = unit),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: _distanceUnit == unit ? _blue : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                unit,
                style: TextStyle(
                  color: _distanceUnit == unit ? Colors.white : _ink,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
