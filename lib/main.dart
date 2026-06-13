import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;
  bool _expandFollowers = false;
  bool _isDarkMode = false;

  static const accent = Color(0xFFE91E63);

  void _toggleFollow() {
    setState(() {
      _isFollowing = !_isFollowing;
    });
  }

  void _toggleFollowers() {
    setState(() {
      _expandFollowers = !_expandFollowers;
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _isDarkMode ? const Color(0xFF1B1F23) : Colors.white;
    final textColor = _isDarkMode ? Colors.white : Colors.black87;
    final subTextColor = _isDarkMode ? Colors.grey[400]! : Colors.grey[700]!;
    final dividerColor = _isDarkMode ? Colors.grey[800]! : Colors.grey[300]!;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 1,
        title: Text(
          'Profile',
          style: TextStyle(color: textColor, fontWeight: FontWeight.w600, fontSize: 20),
        ),
        iconTheme: IconThemeData(color: textColor),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _toggleTheme,
              child: Icon(
                _isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  color: accent.withOpacity(0.15),
                ),
                Positioned(
                  bottom: -50,
                  left: 24,
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: bgColor, width: 4),
                      color: accent,
                    ),
                    child: Center(
                      child: Icon(Icons.person, size: 58, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 60),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ishfak Akbar Nahian',
                    style: TextStyle(color: textColor, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Software Engineering Student | Full-Stack & Flutter Developer',
                    style: TextStyle(color: subTextColor, fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 16, color: subTextColor),
                      const SizedBox(width: 4),
                      Text('Sylhet, Bangladesh', style: TextStyle(color: accent, fontSize: 14, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _toggleFollow,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: _isFollowing ? Colors.transparent : accent,
                          border: Border.all(color: accent),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            _isFollowing ? 'Following' : 'Connect',
                            style: TextStyle(
                              color: _isFollowing ? accent : Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: dividerColor),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text('Message', style: TextStyle(color: textColor, fontSize: 15, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: dividerColor),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(Icons.more_horiz, color: textColor, size: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(height: 8, color: dividerColor.withOpacity(0.4)),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('37', style: TextStyle(color: accent, fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Projects', style: TextStyle(color: subTextColor, fontSize: 13)),
                      ],
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: _toggleFollowers,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _expandFollowers ? '8,420' : '8.4K',
                            style: TextStyle(color: accent, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text('Followers', style: TextStyle(color: subTextColor, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('3 Yrs', style: TextStyle(color: accent, fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Experience', style: TextStyle(color: subTextColor, fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(height: 8, color: dividerColor.withOpacity(0.4)),
            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    'Final-year Software Engineering student passionate about '
                        'full-stack development, mobile apps, and crafting clean, '
                        'intuitive interfaces. Always exploring new frameworks and '
                        'turning ideas into polished products.',
                    style: TextStyle(color: subTextColor, fontSize: 14, height: 1.6),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(height: 8, color: dividerColor.withOpacity(0.4)),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Contact Info', style: TextStyle(color: textColor, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 14),
                  _infoRow(Icons.email_outlined, 'Email', 'ishfakakbar@gmail.com', textColor, subTextColor, dividerColor),
                  _infoRow(Icons.badge_outlined, 'Student ID', '232-134-028', textColor, subTextColor, dividerColor),
                  _infoRow(Icons.apartment_outlined, 'Department', 'Software Engineering', textColor, subTextColor, dividerColor),
                  _infoRow(Icons.school_outlined, 'Batch', 'SWE 5th', textColor, subTextColor, dividerColor, showDivider: false),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value, Color textColor, Color subTextColor, Color dividerColor, {bool showDivider = true}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: accent, size: 22),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(color: subTextColor, fontSize: 13)),
                  const SizedBox(height: 2),
                  Text(value, style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.w500)),
                ],
              ),
            ],
          ),
        ),
        if (showDivider) Container(height: 1, color: dividerColor),
      ],
    );
  }
}