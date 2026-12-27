import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/site_footer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _slides = [
    _PortfolioSlide(
      image: 'assets/home/abmc.jpg',
      category: 'Architecture',
      title: 'Thoughtful plans for everyday living',
      description: 'Residential and commercial building design.',
    ),
    _PortfolioSlide(
      image: 'assets/home/abms.jpg',
      category: 'Surveying',
      title: 'Accurate work, from ground up',
      description: 'Surveying and site-marking services.',
    ),
    _PortfolioSlide(
      image: 'assets/home/elevation.jpg',
      category: '3D Elevation',
      title: 'See the possibilities take shape',
      description: 'Exterior concepts for homes and businesses.',
    ),
    _PortfolioSlide(
      image: 'assets/home/structural.jpg',
      category: 'Structural Design',
      title: 'Engineering designed around confidence',
      description: 'Structural solutions for residential and commercial work.',
    ),
  ];

  static const _services = [
    _Service(
      icon: Icons.architecture_outlined,
      title: 'Architectural plans',
      description: '2D and 3D residential and commercial plans, interior design, and 3D elevations.',
    ),
    _Service(
      icon: Icons.apartment_outlined,
      title: 'Structural designing',
      description: 'Residential and commercial structural design to support each project from the ground up.',
    ),
    _Service(
      icon: Icons.landscape_outlined,
      title: 'Surveying works',
      description: 'Boundary, contour, road, and surface-area surveys, building marking, and land demarcation.',
    ),
  ];

  static const _strengths = [
    'Experienced professionals',
    'Innovative designs',
    'Timely project delivery',
    'Transparent communication',
    'Client-centric approach',
  ];

  final _pageController = PageController();
  int _currentSlide = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 56),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1160),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHero(context),
                const SizedBox(height: 64),
                _buildServices(context),
                const SizedBox(height: 64),
                _buildStrengths(context),
                const SizedBox(height: 64),
                _buildPortfolio(context),
                const SizedBox(height: 64),
                _buildClosingCallToAction(context),
              ],
            ),
          ),
        ),
        const SiteFooter(),
      ],
    );
  }

  Widget _buildHero(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 760;
        final introduction = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'VISHWAKARMA ABM ENGINEERING GROUP',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: const Color(0xFF72C9F8),
                letterSpacing: 1.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Building dreams.\nEngineering excellence.',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.08,
                letterSpacing: -1.1,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'We deliver architectural, structural, and surveying solutions '
              'with a focus on quality, innovation, and client satisfaction.',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: Colors.white70, height: 1.6),
            ),
            const SizedBox(height: 28),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                FilledButton.icon(
                  onPressed: () => context.go('/contact'),
                  icon: const Icon(Icons.mail_outline),
                  label: const Text('Get in touch'),
                ),
                OutlinedButton.icon(
                  onPressed: () => context.go('/services'),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Explore services'),
                ),
              ],
            ),
          ],
        );
        final projectImage = _buildHeroImage(context);

        if (!isWide) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [introduction, const SizedBox(height: 32), projectImage],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(flex: 6, child: introduction),
            const SizedBox(width: 52),
            Expanded(flex: 5, child: projectImage),
          ],
        );
      },
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: AspectRatio(
        aspectRatio: 1.35,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Semantics(
              image: true,
              label: 'Architectural 3D elevation of a modern building',
              child: Image.asset(
                'assets/home/elevation.jpg',
                fit: BoxFit.cover,
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xCC001C38)],
                  stops: [0.35, 1],
                ),
              ),
            ),
            Positioned(
              left: 22,
              right: 22,
              bottom: 22,
              child: Row(
                children: [
                  const Icon(Icons.domain_outlined, color: Color(0xFF72C9F8)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Design, engineering, and surveying—together.',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServices(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeading(
          eyebrow: 'WHAT WE DO',
          title: 'Services built around your project',
          description:
              'From the first drawing to on-site measurements, our team brings '
              'the essential disciplines together.',
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final cards = [
              for (final service in _services) _ServiceCard(service: service),
            ];
            if (constraints.maxWidth < 720) {
              return Column(
                children: [
                  for (var index = 0; index < cards.length; index++) ...[
                    if (index > 0) const SizedBox(height: 16),
                    cards[index],
                  ],
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var index = 0; index < cards.length; index++) ...[
                  if (index > 0) const SizedBox(width: 16),
                  Expanded(child: cards[index]),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildStrengths(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2A45),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;
          final summary = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '250+',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  color: const Color(0xFF72C9F8),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'projects successfully completed',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              const Text(
                'A client-first approach, backed by practical experience.',
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => context.go('/milestones'),
                icon: const Icon(Icons.timeline),
                label: const Text('See our track record'),
              ),
            ],
          );
          final strengths = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'A team you can count on',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              for (final strength in _strengths)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle_outline,
                        size: 20,
                        color: Color(0xFF72C9F8),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(strength)),
                    ],
                  ),
                ),
            ],
          );

          if (!isWide) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [summary, const SizedBox(height: 32), strengths],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: summary),
              const SizedBox(width: 48),
              Expanded(child: strengths),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPortfolio(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeading(
          eyebrow: 'SELECTED WORK',
          title: 'A glimpse into our projects',
          description:
              'Explore work across architectural design, surveying, elevations, '
              'and structural engineering.',
        ),
        const SizedBox(height: 24),
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final height = constraints.maxWidth < 600 ? 260.0 : 420.0;
              return SizedBox(
                height: height,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: _slides.length,
                      onPageChanged: (index) {
                        setState(() => _currentSlide = index);
                      },
                      itemBuilder: (context, index) {
                        final slide = _slides[index];
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            Semantics(
                              image: true,
                              label: slide.description,
                              child: Image.asset(
                                slide.image,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Color(0xE6001C38),
                                  ],
                                  stops: [0.2, 1],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 28,
                              right: 28,
                              bottom: 28,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    slide.category.toUpperCase(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          color: const Color(0xFF9CDBFF),
                                          letterSpacing: 1.4,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    slide.title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    slide.description,
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: 12,
                      child: Center(
                        child: _CarouselButton(
                          tooltip: 'Previous project',
                          icon: Icons.chevron_left,
                          onPressed: () => _moveToSlide(_currentSlide - 1),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      bottom: 0,
                      right: 12,
                      child: Center(
                        child: _CarouselButton(
                          tooltip: 'Next project',
                          icon: Icons.chevron_right,
                          onPressed: () => _moveToSlide(_currentSlide + 1),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var index = 0; index < _slides.length; index++)
              IconButton(
                tooltip: 'Show ${_slides[index].category} project',
                onPressed: () => _moveToSlide(index),
                icon: Icon(
                  index == _currentSlide ? Icons.circle : Icons.circle_outlined,
                  size: 14,
                  color: index == _currentSlide
                      ? const Color(0xFF72C9F8)
                      : Colors.white54,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Center(
          child: OutlinedButton.icon(
            onPressed: () => context.go('/gallery'),
            icon: const Icon(Icons.photo_library_outlined),
            label: const Text('View the full gallery'),
          ),
        ),
      ],
    );
  }

  Widget _buildClosingCallToAction(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2A45),
        borderRadius: BorderRadius.circular(24),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final action = FilledButton.icon(
            onPressed: () => context.go('/contact'),
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Talk to our team'),
          );
          if (constraints.maxWidth < 640) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _closingCopy(context),
                const SizedBox(height: 20),
                action,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: _closingCopy(context)),
              const SizedBox(width: 24),
              action,
            ],
          );
        },
      ),
    );
  }

  Widget _closingCopy(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Planning your next project?',
          style: Theme.of(context).textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Let’s discuss how we can help bring it to life.'),
      ],
    );
  }

  void _moveToSlide(int index) {
    final target = (index + _slides.length) % _slides.length;
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.eyebrow,
    required this.title,
    required this.description,
  });

  final String eyebrow;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: const Color(0xFF72C9F8),
            letterSpacing: 1.5,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            description,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: Colors.white70, height: 1.5),
          ),
        ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final _Service service;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2A45),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(service.icon, size: 32, color: const Color(0xFF72C9F8)),
          const SizedBox(height: 20),
          Text(
            service.title,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            service.description,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: Colors.white70, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _CarouselButton extends StatelessWidget {
  const _CarouselButton({
    required this.tooltip,
    required this.icon,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: const Color(0xAA001C38),
        foregroundColor: Colors.white,
      ),
      icon: Icon(icon),
    );
  }
}

class _PortfolioSlide {
  const _PortfolioSlide({
    required this.image,
    required this.category,
    required this.title,
    required this.description,
  });

  final String image;
  final String category;
  final String title;
  final String description;
}

class _Service {
  const _Service({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}
