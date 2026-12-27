import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/site_footer.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  static const _services = [
    _Service(
      title: 'Architectural Design',
      icon: Icons.architecture_outlined,
      offerings: [
        '2D residential and commercial plans',
        '3D residential and commercial plans',
        '3D elevation design',
      ],
    ),
    _Service(
      title: 'Land & Engineering Survey',
      icon: Icons.map_outlined,
      description: 'Precise surveying for residential, commercial, and infrastructure projects.',
      offerings: [
        'Boundary surveying',
        'Contour surveying and volume calculation',
        'Road and surface-area surveying',
        'Land partitions',
        'Building structural marking',
        'Deflection observation for load tests',
        'Engineering surveys for construction projects',
        'Topographic and site surveys',
      ],
    ),
    _Service(
      title: 'Structural Engineering',
      icon: Icons.account_balance_outlined,
      offerings: [
        'Structural analysis and design',
        'Foundation design',
        'Seismic design',
      ],
    ),
    _Service(
      title: 'Construction Services',
      icon: Icons.construction_outlined,
      offerings: ['Coming soon'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Our Services',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 24),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 20,
          runSpacing: 20,
          children: [
            for (final service in _services)
              SizedBox(width: 350, child: _ServiceCard(service: service)),
          ],
        ),
        const SizedBox(height: 28),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Additional Services Outsourcing',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                const _AdditionalService(
                  title: 'Planning & Permits',
                  description: 'Assistance with building permits, zoning regulations, and legal documentation.',
                ),
                const SizedBox(height: 12),
                const _AdditionalService(
                  title: 'Consultation',
                  description: 'Expert advice on construction, renovation, and development projects.',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: FilledButton.icon(
            onPressed: () => context.go('/contact'),
            icon: const Icon(Icons.mail_outline),
            label: const Text('Contact us for a consultation'),
          ),
        ),
        const SiteFooter(),
      ],
    );
  }
}

class _Service {
  const _Service({
    required this.title,
    required this.icon,
    required this.offerings,
    this.description,
  });

  final String title;
  final IconData icon;
  final List<String> offerings;
  final String? description;
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final _Service service;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(service.icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 12),
            Text(service.title, style: Theme.of(context).textTheme.titleLarge),
            if (service.description case final description?) ...[
              const SizedBox(height: 8),
              Text(description),
            ],
            const SizedBox(height: 12),
            for (final offering in service.offerings)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle_outline, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(offering)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AdditionalService extends StatelessWidget {
  const _AdditionalService({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.arrow_outward),
      title: Text(title),
      subtitle: Text(description),
    );
  }
}
