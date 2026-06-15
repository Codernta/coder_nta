import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

// New Gen Dark Theme Colors
const Color kBackgroundColor = Color(0xFF0A0A0A);
const Color kAccentColor = Color(0xFF00FF88);
const Color kSurfaceColor = Color(0xFF161616);
const Color kSecondaryTextColor = Color(0xFFA0A0A0);

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _fadeController.forward();

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    )..repeat(reverse: true);
    _bounceAnimation = Tween<double>(begin: 0, end: 12).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = size.width > 900;

    return Container(
      height: size.height,
      width: double.infinity,
      color: kBackgroundColor,
      child: Stack(
        children: [
          // Background Image with Gradient Overlay
          Positioned.fill(
            child: Opacity(
              opacity: 0.4,
              child: Image.asset('assets/images/nithin.png', fit: BoxFit.cover),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    kBackgroundColor,
                    kBackgroundColor.withOpacity(0.8),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Content
          FadeTransition(
            opacity: _fadeAnimation,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isDesktop ? 100 : 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isDesktop) const SizedBox(height: 80),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: kAccentColor.withOpacity(0.5),
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Available for New Projects',
                          style: TextStyle(
                            color: kAccentColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  _buildMainHeadline(isDesktop),
                  const SizedBox(height: 40),
                  Row(
                    children: [
                      _buildPrimaryButton('Start Project', () {}),
                      const SizedBox(width: 20),
                      _buildSecondaryButton('Our Services', () {}),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),

          // Side Navigation (Desktop only)
          if (isDesktop)
            Positioned(
              right: 40,
              top: 0,
              bottom: 0,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialIcon(
                      'assets/icons/github.png',
                      'https://github.com/codernta',
                      Icons.code,
                    ),
                    const SizedBox(height: 20),
                    _socialIcon(
                      'assets/icons/linkedin.png',
                      'https://linkedin.com/in/codernta',
                      Icons.business,
                    ),
                  ],
                ),
              ),
            ),

          // Scroll Down Arrow
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _bounceAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _bounceAnimation.value),
                    child: child,
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'scroll down',
                      style: TextStyle(
                        color: kAccentColor.withOpacity(0.7),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: kAccentColor,
                      size: 32,
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: kAccentColor.withOpacity(0.4),
                      size: 24,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainHeadline(bool isDesktop) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Build',
          style: GoogleFonts.outfit(
            fontSize: isDesktop ? 100 : 60,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            height: 0.9,
          ),
        ),
        Stack(
          children: [
            Text(
              'Mobile',
              style: GoogleFonts.outfit(
                fontSize: isDesktop ? 100 : 60,
                fontWeight: FontWeight.w900,
                foreground: Paint()
                  ..style = PaintingStyle.stroke
                  ..strokeWidth = 2
                  ..color = kAccentColor,
                height: 0.9,
              ),
            ),
          ],
        ),
        Text(
          'Applications',
          style: GoogleFonts.outfit(
            fontSize: isDesktop ? 100 : 60,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            height: 0.9,
          ),
        ),
      ],
    );
  }

  Widget _buildPrimaryButton(String text, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: kAccentColor,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: kAccentColor.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String text, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialIcon(String asset, String url, IconData fallback) {
    return IconButton(
      onPressed: () => launchUrl(Uri.parse(url)),
      icon: Icon(fallback, color: Colors.white.withOpacity(0.6), size: 28),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _ExperienceItem(
        'SDE-2 Flutter (Contract)',
        'Innobayt Innovative Solutions',
        '2024 - 2025',
      ),
      _ExperienceItem('Software Engineer Flutter', 'UL Technologies', '2024'),
      _ExperienceItem(
        'Flutter Developer',
        'Limenzy Technologies',
        '2022 - 2024',
      ),
      _ExperienceItem(
        'Junior Flutter Developer',
        'IIC Websolutions Pvt Ltd',
        '2021 - 2022',
      ),
    ];

    return _buildSection(
      context,
      'Experience',
      items.map((e) => buildExperienceCard(e)).toList(),
    );
  }
}

Widget buildExperienceCard(_ExperienceItem item) {
  return Container(
    margin: const EdgeInsets.only(bottom: 24),
    padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(
      color: kSurfaceColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withOpacity(0.05)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item.role,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              item.period,
              style: const TextStyle(
                color: kAccentColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          item.company,
          style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.6)),
        ),
      ],
    ),
  );
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      'Flutter',
      'Dart',
      'Firebase',
      'Clean Architecture',
      'Riverpod',
      'BLoC',
      'CI/CD',
      'Git',
    ];

    return _buildSection(context, 'Expertise', [
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: skills.map((s) => _buildSkillChip(s)).toList(),
      ),
    ]);
  }

  Widget _buildSkillChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: kSurfaceColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: kAccentColor.withOpacity(0.2)),
      ),
      child: Text(
        skill,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildSection(context, 'Education', [
      buildExperienceCard(
        _ExperienceItem('B.E Computer Science', 'Anna University', 'Graduated'),
      ),
    ]);
  }
}

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60),
      width: double.infinity,
      color: kBackgroundColor,
      child: Column(
        children: [
          const Divider(color: Colors.white10),
          const SizedBox(height: 40),
          Text(
            '© 2025 Nithin TA. All Rights Reserved.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.4),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildSection(
  BuildContext context,
  String title,
  List<Widget> children,
) {
  final isDesktop = MediaQuery.of(context).size.width > 900;
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: isDesktop ? 100 : 30,
      vertical: 100,
    ),
    color: kBackgroundColor,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 40, height: 2, color: kAccentColor),
            const SizedBox(width: 12),
            Text(
              title.toUpperCase(),
              style: const TextStyle(
                color: kAccentColor,
                letterSpacing: 4,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 60),
        ...children,
      ],
    ),
  );
}

class _ExperienceItem {
  final String role;
  final String company;
  final String period;

  _ExperienceItem(this.role, this.company, this.period);
}
