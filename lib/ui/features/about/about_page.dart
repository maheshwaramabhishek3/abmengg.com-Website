import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/site_footer.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static final _socialLinks = [
    _SocialLink(
      label: 'LinkedIn',
      icon: Icons.work_outline,
      color: const Color(0xFF0A66C2),
      uri: Uri.parse(
        'https://in.linkedin.com/in/abhishek-maheshwaram-1b8a31121',
      ),
    ),
    _SocialLink(
      label: 'Instagram',
      icon: Icons.camera_alt_outlined,
      color: const Color(0xFFE4405F),
      uri: Uri.parse(
        'https://www.instagram.com/abhishek_maheshwaram/profilecard/?igsh=MXBhOG4wdm41N2p6NA==',
      ),
    ),
    _SocialLink(
      label: 'Email',
      icon: Icons.email_outlined,
      color: const Color(0xFFEA4335),
      uri: Uri(scheme: 'mailto', path: 'maheshwaram.abhishek3@gmail.com'),
    ),
    _SocialLink(
      label: 'WhatsApp',
      icon: Icons.chat_outlined,
      color: const Color(0xFF25D366),
      uri: Uri.parse('https://wa.me/qr/CNO2ROTFGXEPM1'),
    ),
  ];

  static const _differentiators = [
    _Differentiator(
      title: 'Experience & expertise',
      description: 'Industry experience and a team of skilled professionals.',
      icon: Icons.engineering_outlined,
    ),
    _Differentiator(
      title: 'Quality assurance',
      description: 'Strict quality control and attention to detail.',
      icon: Icons.verified_outlined,
    ),
    _Differentiator(
      title: 'Innovation',
      description: 'Modern technology and practical, innovative solutions.',
      icon: Icons.lightbulb_outline,
    ),
    _Differentiator(
      title: 'Customer focus',
      description: 'Dedicated to understanding and exceeding client needs.',
      icon: Icons.handshake_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 56),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'About Vishwakarma ABM Engineering Group',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 28),
                _buildFounderSection(context),
                const SizedBox(height: 24),
                _buildStory(context),
                const SizedBox(height: 24),
                _buildMissionAndVision(context),
                const SizedBox(height: 24),
                _buildDifferentiators(context),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFounderSection(BuildContext context) {
    return _AboutCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final founderNote = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildFounderNote(context),
              const SizedBox(height: 20),
              _buildFounderLinks(context),
            ],
          );
          if (constraints.maxWidth >= 720) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 190, child: _founderImage()),
                const SizedBox(width: 28),
                Expanded(child: founderNote),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.center,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 220),
                  child: _founderImage(),
                ),
              ),
              const SizedBox(height: 22),
              founderNote,
            ],
          );
        },
      ),
    );
  }

  Widget _founderImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Semantics(
          image: true,
          label: 'Abhishek Maheshwaram, founder',
          child: Image.asset(
            'assets/about/founder.jpg',
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.12),
          ),
        ),
      ),
    );
  }

  Widget _buildFounderNote(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(255, 255, 255, 0.03),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Founder’s Note',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontFamily: 'Arial', fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: 'Dear Visitors,\nI’m '),
                TextSpan(
                  text: 'Abhishek Maheshwaram',
                  style: const TextStyle(
                    color: Color(0xFF90CAF9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const TextSpan(
                  text:
                      ', a structural engineering graduate with hands-on '
                      'experience in civil design, land surveying, and legal '
                      'compliance. Vishwakarma ABM Engineering Group was born '
                      'from my passion for merging technical precision with '
                      'practical, on-ground solutions.',
                ),
              ],
            ),
            style: const TextStyle(
              fontFamily: 'Caveat',
              fontSize: 22,
              height: 1.4,
              color: Color(0xFFE0E0E0),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'My goal is to provide reliable, transparent, and '
            'technology-driven services that meet the real needs of clients.',
            style: TextStyle(
              fontFamily: 'Caveat',
              fontSize: 22,
              height: 1.4,
              color: Color(0xFFE0E0E0),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              '— Abhishek Maheshwaram',
              style: TextStyle(
                fontFamily: 'Dancing Script',
                fontSize: 24,
                color: Color(0xFF90CAF9),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFounderLinks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Connect with Abhishek',
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final link in _socialLinks) _SocialLinkButton(link: link),
          ],
        ),
        const SiteFooter(),
      ],
    );
  }

  Widget _buildStory(BuildContext context) {
    return _AboutCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Our Story',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          const _BodyParagraph(
            text:
                'Vishwakarma ABM Engineering Group began its journey in 2021, '
                'driven by a passion for transforming ideas into reality. From '
                'our first residential and commercial projects to advanced 3D '
                'design services, we have grown through innovation and dedication.',
          ),
          const SizedBox(height: 12),
          const _BodyParagraph(
            text:
                'Over the years, we have expanded our expertise in architectural '
                'design, structural engineering, and land surveying, completing '
                '250+ projects. Our milestones reflect our commitment to quality, '
                'technology, and client satisfaction.',
          ),
        ],
      ),
    );
  }

  Widget _buildMissionAndVision(BuildContext context) {
    return Column(
      children: [
        _AboutCard(
          child: _Statement(
            icon: Icons.flag_outlined,
            title: 'Our Mission',
            text:
                'To deliver innovative, sustainable, and high-quality '
                'engineering and construction solutions, leveraging advanced '
                'technology and a skilled team. We strive to exceed client '
                'expectations and set new standards in every project we undertake.',
          ),
        ),
        const SizedBox(height: 16),
        _AboutCard(
          child: _Statement(
            icon: Icons.visibility_outlined,
            title: 'Our Vision',
            text:
                'To be a leader in the engineering and construction industry, '
                'known for our integrity, innovation, and excellence. We aim to '
                'shape the future of construction by continuously evolving and '
                'delivering outstanding results for our clients and communities.',
          ),
        ),
      ],
    );
  }

  Widget _buildDifferentiators(BuildContext context) {
    return _AboutCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Why Choose Us',
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 18),
          for (var index = 0; index < _differentiators.length; index++) ...[
            if (index > 0) const SizedBox(height: 14),
            _DifferentiatorTile(item: _differentiators[index]),
          ],
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2A45),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: child,
    );
  }
}

class _BodyParagraph extends StatelessWidget {
  const _BodyParagraph({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodyLarge
          ?.copyWith(color: Colors.white70, height: 1.6),
    );
  }
}

class _Statement extends StatelessWidget {
  const _Statement({
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFF72C9F8)),
            const SizedBox(width: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _BodyParagraph(text: text),
      ],
    );
  }
}

class _DifferentiatorTile extends StatelessWidget {
  const _DifferentiatorTile({required this.item});

  final _Differentiator item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF123858),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(item.icon, color: const Color(0xFF72C9F8)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(item.description, style: const TextStyle(height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialLinkButton extends StatelessWidget {
  const _SocialLinkButton({required this.link});

  final _SocialLink link;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => _openLink(context),
      icon: Icon(link.icon, color: link.color),
      label: Text(link.label),
    );
  }

  Future<void> _openLink(BuildContext context) async {
    final launched = await launchUrl(
      link.uri,
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not open ${link.label}.')));
    }
  }
}

class _SocialLink {
  const _SocialLink({
    required this.label,
    required this.icon,
    required this.color,
    required this.uri,
  });

  final String label;
  final IconData icon;
  final Color color;
  final Uri uri;
}

class _Differentiator {
  const _Differentiator({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
