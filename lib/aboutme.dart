import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutMeScreen extends StatelessWidget {
  const AboutMeScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF1565C0);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // HEADER
              _CardShell(
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: Image.asset(
                        'assets/Kayla.jpg',
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Kayla Putri Maharani',
                      style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'NRP 5026231158',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Undergraduate Information Systems Student @ITS\nFocused on UI/UX, ERP, and Data Visualization.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14.5, height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const FaIcon(FontAwesomeIcons.github,
                              size: 20, color: Colors.black87),
                          onPressed: () =>
                              _launchUrl('https://github.com/kaylapm'),
                        ),
                        IconButton(
                          icon: const FaIcon(FontAwesomeIcons.instagram,
                              size: 20, color: Colors.black87),
                          onPressed: () =>
                              _launchUrl('https://instagram.com/kaaylapm'),
                        ),
                        IconButton(
                          icon: const FaIcon(FontAwesomeIcons.linkedin,
                              size: 20, color: Colors.black87),
                          onPressed: () =>
                              _launchUrl('https://linkedin.com/in/kaylapm'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              //EDUCATION
              _SectionTitle('Education'),
              _CardShell(
                child: _LeadingInfo(
                  leading: 'assets/itslogo.png',
                  title: 'Institut Teknologi Sepuluh Nopember (ITS)',
                  subtitle:
                      'Bachelor of Information Systems\n2023 - 2027 (Expected)\nCGPA 3.78/4.00\nFocus: Database Systems, App Dev, ERP, UI/UX, ML',
                  icon: Icons.school,
                ),
              ),

              const SizedBox(height: 20),

              //PROJECTS
              _SectionTitle('Project Experience'),
              _SwipeRow(cards: const [
                _MiniCard(
                  icon: Icons.how_to_vote,
                  color: primary,
                  title: 'Pemilu.ID App',
                  lines: [
                    'Prototype for voter relocation & QR verification',
                    'Front-end + DB design (Laravel & MySQL)',
                    '2025'
                  ],
                ),
                _MiniCard(
                  icon: Icons.bar_chart,
                  color: primary,
                  title: 'United Tractors Dashboard',
                  lines: [
                    'Power BI KPIs + data visualization',
                    'Analytical storytelling and performance metrics',
                    '2025'
                  ],
                ),
                _MiniCard(
                  icon: Icons.web,
                  color: primary,
                  title: 'PhotoKart Marketplace',
                  lines: [
                    'UI/UX design and app prototype using Figma',
                    'Marketplace for custom photocard exchange',
                    '2025'
                  ],
                ),
              ]),

              const SizedBox(height: 20),

              //ORGANIZATIONS
              _SectionTitle('Organizational & Committee'),
              _SwipeRow(cards: const [
                _MiniCard(
                  icon: Icons.people,
                  color: primary,
                  title: 'HMSI ITS - HRD Staff',
                  lines: [
                    'Responsible for member development and HR data',
                    '2025 - present'
                  ],
                ),
                _MiniCard(
                  icon: Icons.school_outlined,
                  color: primary,
                  title: 'Teaching Assistant - BPM',
                  lines: [
                    'Assisted business process automation labs using ProcessMaker',
                    '2025'
                  ],
                ),
                _MiniCard(
                  icon: Icons.campaign,
                  color: primary,
                  title: 'ISE 2025 - Vice PR',
                  lines: [
                    'Designed promotional decks, posters & media',
                    '2024 - 2025'
                  ],
                ),
              ]),

              const SizedBox(height: 20),

              //CERTIFICATIONS
              _SectionTitle('Certifications'),
              _SwipeRow(cards: const [
                _MiniCard(
                  icon: Icons.factory,
                  color: primary,
                  title: 'SAP University Alliance',
                  lines: [
                    'Modules: SD, PP, MM',
                    'Issued Jan 2025'
                  ],
                ),
                _MiniCard(
                  icon: Icons.laptop_chromebook,
                  color: primary,
                  title: 'Cisco IT Essentials',
                  lines: [
                    'Operating Systems and Hardware Basics',
                    'Issued Oct 2023'
                  ],
                ),
              ]),

              const SizedBox(height: 20),

              //PORTFOLIO LINKS
              _SectionTitle('Portfolio Links'),
              _CardShell(
                child: Column(
                  children: [
                    _LinkTile(
                      label:
                          'https://sites.google.com/view/journitsm/home',
                      onTap: () => _launchUrl(
                          'https://sites.google.com/view/journitsm/home'),
                    ),
                    const SizedBox(height: 10),
                    _LinkTile(
                      label: 'https://kaylamaharani.wordpress.com',
                      onTap: () => _launchUrl(
                          'https://kaylamaharani.wordpress.com'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              //SKILLS 
              _SectionTitle('Skills'),
              _CardShell(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: const [
                    _SkillChip('UI/UX Design'),
                    _SkillChip('App Development'),
                    _SkillChip('Graphic Design'),
                    _SkillChip('Data Visualization'),
                    _SkillChip('Business Process Mgmt'),
                    _SkillChip('ERP (SAP)'),
                    _SkillChip('Power BI'),
                    _SkillChip('MySQL'),
                    _SkillChip('Figma'),
                    _SkillChip('ProcessMaker'),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

//styling components
class _CardShell extends StatelessWidget {
  final Widget child;
  const _CardShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
      ),
    );
  }
}

class _LeadingInfo extends StatelessWidget {
  final String leading;
  final String title;
  final String subtitle;
  final IconData icon;
  const _LeadingInfo(
      {required this.leading,
      required this.title,
      required this.subtitle,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 60,
          width: 60,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(leading, fit: BoxFit.contain),
              ),
              Positioned(
                right: -2,
                bottom: -2,
                child: Icon(icon, color: const Color(0xFF1565C0), size: 18),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87)),
              const SizedBox(height: 6),
              Text(subtitle,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.black87, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}

class _SwipeRow extends StatelessWidget {
  final List<_MiniCard> cards;
  const _SwipeRow({required this.cards});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            for (final card in cards)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: card,
              ),
          ],
        ),
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final List<String> lines;
  const _MiniCard(
      {required this.icon,
      required this.color,
      required this.title,
      required this.lines});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFE3F2FD),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 6),
                for (final l in lines)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(
                      '• $l',
                      style: const TextStyle(
                          fontSize: 12.5, color: Colors.black87, height: 1.25),
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _LinkTile extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _LinkTile({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F6FA),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(Icons.open_in_new, size: 18, color: Colors.black54),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    decoration: TextDecoration.underline),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  final String text;
  const _SkillChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1976D2), Color(0xFF42A5F5)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child:
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
    );
  }
}
