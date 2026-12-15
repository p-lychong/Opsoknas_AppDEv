import 'package:flutter/material.dart';
import 'setting_tab.dart';
import 'edit_profile_screen.dart';

class ProfileTabScreen extends StatelessWidget {
  const ProfileTabScreen({super.key});

  static const _blue = Color(0xFF0867B2);
  static const _ink = Color(0xFF202632);
  static const _muted = Color(0xFF697386);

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
            _header(context),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 18, 16, 8),
              child: Text(
                'Your account',
                style: TextStyle(
                  color: Color(0xFF4B5565),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            _card([
              _item(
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
                    Icon(Icons.chevron_right_rounded, color: _ink),
                  ],
                ),
                onTap: () {},
              ),
              _divider(),
              _item(
                icon: Icons.person_outline_rounded,
                color: const Color(0xFF087DB7),
                tint: const Color(0xFFE3F3FF),
                title: 'Personal Information',
                subtitle: 'Manage your profile details',
                onTap: () => _openEditProfile(context),
              ),
            ]),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 18, 16, 8),
              child: Text(
                'Preferences & support',
                style: TextStyle(
                  color: Color(0xFF4B5565),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            _card([
              _item(
                icon: Icons.tune_rounded,
                color: const Color(0xFF0C83C7),
                tint: const Color(0xFFE1F4FF),
                title: 'Settings',
                subtitle: 'Language, notifications & privacy',
                onTap: () => _openSettings(context),
              ),
              _divider(),
              _item(
                icon: Icons.help_outline_rounded,
                color: const Color(0xFF586273),
                tint: const Color(0xFFF0F2F8),
                title: 'Help Center',
                subtitle: 'Get help with your account',
                onTap: () {},
              ),
            ]),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton.icon(
                onPressed: () => _openSettings(context),
                icon: const Icon(Icons.settings_outlined, size: 18),
                label: const Text('Open Settings'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _blue,
                  backgroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(46),
                  side: const BorderSide(color: Color(0xFFD8DFEB)),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: top + 148,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: top + 112,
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
                  onPressed: () => Navigator.of(context).maybePop(),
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
                        'Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Your Opsoknas account',
                        style: TextStyle(color: Colors.white70, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _openSettings(context),
                  tooltip: 'Settings',
                  icon: const Icon(
                    Icons.settings_outlined,
                    color: Colors.white,
                  ),
                ),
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
                    color: Colors.black.withValues(alpha: 0.10),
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
                    onPressed: () => _openEditProfile(context),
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
    color: Color(0xFFE5E9F0),
  );

  Widget _item({
    required IconData icon,
    required Color color,
    required Color tint,
    required String title,
    required String subtitle,
    Widget? trailing,
    required VoidCallback onTap,
  }) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(18),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 18),
          ),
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

  void _openSettings(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const SettingTabScreen()));
  }

  void _openEditProfile(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const EditProfileScreen()));
  }
}
