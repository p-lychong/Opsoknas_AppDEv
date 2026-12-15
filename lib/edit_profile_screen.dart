import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const _blue = Color(0xFF005BAF);
  static const _ink = Color(0xFF181C23);
  static const _muted = Color(0xFF596579);
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController(text: 'Sophea Dara');
  final _birthdate = TextEditingController(text: '14 May 1998');
  final _email = TextEditingController(text: 'sophea.dara@klean.kh');
  final _phone = TextEditingController(text: '+855 12 345 678');
  String? _gender = 'Female';

  @override
  void dispose() {
    _name.dispose();
    _birthdate.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);
    return Theme(
      data: baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(fontFamily: 'KhmerOSBattambang'),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F8FC),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              _header(context),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                  children: [
                    Transform.translate(
                      offset: const Offset(0, -28),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFE8EEF7),
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 4,
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x1A182A45),
                                      blurRadius: 12,
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.person_rounded,
                                  color: _blue,
                                  size: 52,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Material(
                                  color: _blue,
                                  shape: const CircleBorder(),
                                  child: IconButton(
                                    onPressed: () =>
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Photo selection is not available yet.',
                                            ),
                                          ),
                                        ),
                                    tooltip: 'Change profile photo',
                                    icon: const Icon(
                                      Icons.camera_alt_rounded,
                                      color: Colors.white,
                                      size: 17,
                                    ),
                                    constraints: const BoxConstraints.tightFor(
                                      width: 34,
                                      height: 34,
                                    ),
                                    padding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Change Photo · ប្តូររូបភាព',
                            style: TextStyle(color: _muted, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -18),
                      child: Form(
                        key: _formKey,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0x80C0C6D6)),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x0C182A45),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _label('Name · ឈ្មោះ'),
                              _input(
                                _name,
                                hint: 'Enter your full name',
                                validator: (value) =>
                                    value == null || value.trim().isEmpty
                                    ? 'Please enter your name'
                                    : null,
                              ),
                              const SizedBox(height: 14),
                              _label('Gender · ភេទ'),
                              DropdownButtonFormField<String>(
                                initialValue: _gender,
                                decoration: _decoration(),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'Female',
                                    child: Text('Female · ស្រី'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Male',
                                    child: Text('Male · ប្រុស'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Prefer not to say',
                                    child: Text('Prefer not to say'),
                                  ),
                                ],
                                onChanged: (value) =>
                                    setState(() => _gender = value),
                              ),
                              const SizedBox(height: 14),
                              _label('Birthdate · ថ្ងៃខែឆ្នាំកំណើត'),
                              TextFormField(
                                controller: _birthdate,
                                readOnly: true,
                                onTap: _selectBirthdate,
                                decoration: _decoration().copyWith(
                                  suffixIcon: const Icon(
                                    Icons.calendar_today_rounded,
                                    size: 18,
                                    color: _muted,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              _label('Email · អ៊ីមែល'),
                              _input(
                                _email,
                                hint: 'Enter your email',
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) =>
                                    value == null || !value.contains('@')
                                    ? 'Enter a valid email address'
                                    : null,
                              ),
                              const SizedBox(height: 14),
                              _label('Phone · លេខទូរស័ព្ទ'),
                              _input(
                                _phone,
                                hint: 'Enter your phone number',
                                keyboardType: TextInputType.phone,
                              ),
                              const SizedBox(height: 20),
                              FilledButton(
                                onPressed: _save,
                                style: FilledButton.styleFrom(
                                  backgroundColor: _blue,
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size.fromHeight(48),
                                  shape: const StadiumBorder(),
                                  textStyle: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                                child: const Text('Save · រក្សាទុក'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      padding: EdgeInsets.fromLTRB(12, top + 4, 12, 42),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_blue, Color(0xFF0074DB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            tooltip: 'Back to Profile',
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          const Expanded(
            child: Column(
              children: [
                Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'កែប្រែព័ត៌មានគណនី',
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _label(String value) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      value,
      style: const TextStyle(
        color: _ink,
        fontSize: 13,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  InputDecoration _decoration() => InputDecoration(
    filled: true,
    fillColor: Colors.white,
    hintStyle: const TextStyle(color: _muted),
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFC0C6D6)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xFFC0C6D6)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: _blue, width: 1.5),
    ),
  );

  Widget _input(
    TextEditingController controller, {
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) => TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    validator: validator,
    decoration: _decoration().copyWith(hintText: hint),
  );

  Future<void> _selectBirthdate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(1998, 5, 14),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      _birthdate.text = '${date.day} ${_month(date.month)} ${date.year}';
    }
  }

  String _month(int month) => const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ][month - 1];

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated · បានរក្សាទុកព័ត៌មាន')),
    );
  }
}
